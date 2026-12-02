#!/usr/bin/env bash

# Checks the Fennel files the Fennel converter generated (the Lua converter's output translated to Fennel by
# LuaToFennelTranslator: one module per class, loaded with require like Lua).
# planned_language_build/fennel/jcheck.fnl, run by the Fennel compiler (fennel-1.6.1.exe, Fennel on PUC Lua 5.4):
# 1. compiles every .fnl of this project in strict mode (only the standard Lua globals are allowed, like
#    fennel --globals): an unknown name or a syntax error fails the module;
# 2. loads every module of the project (require of the compiled Lua), which runs its top level: the class tables, the
#    base class requires and the static initializers. The dependencies (the unpacked META-INF/fennel of the dependency
#    jars) and the hand written runtime (J2SEForFennelLibraryFennelM) are required through Fennel's searcher. A module
#    that is not found while loading fails the module. A static initializer that leaves an exception (Java exception
#    or Lua runtime error) is reported ("Fennel static initializer <module> left exception <class>: ... (reset)", every
#    line in the Maven log) and reset (package.loaded cleared), not a failure, like the Goose route languages; the load
#    ends with "Fennel static initializers run: N (K left an exception)" and the module fails when that line is missing.
# Then every require("a.b.C") of the project must be a module of the project, its dependencies or the runtime (the Lua
# check), so a missing Maven dependency fails the build.
# The sources are copied to the output folder (META-INF/fennel of the jar), keeping the package folders.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error
# compiler: fennel-1.6.1.exe; flags: unused (kept for the planned language pom layout)

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"
export LC_ALL=C

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
artifact="${8:-}"
fail_on_error="${9:-true}"
checker="G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/fennel/jcheck.fnl"

if [ ! -d "$source_dir" ]; then
    echo "No Fennel sources: $source_dir"
    exit 0
fi
if [ ! -f "$runtime_dir/allbinary_java.fnl" ]; then
    echo "Fennel runtime not found: $runtime_dir/allbinary_java.fnl" >&2
    exit 1
fi
if [ ! -x "$compiler" ]; then
    echo "Fennel compiler not found: $compiler" >&2
    exit 1
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir" "$object_dir/lua"

mapfile -t sources < <(cd "$source_dir" && find . -type f -name '*.fnl' | sed 's#^\./##' | LC_ALL=C sort)
if [ "${#sources[@]}" -eq 0 ]; then
    echo "No Fennel sources: $source_dir"
    exit 0
fi
printf '%s\n' "${sources[@]}" > "$object_dir/modules.txt"

# The check runs in a short temporary tree (project sources, dependency sources, compiled Lua): Lua's io.open fails on
# Windows paths over 260 characters, and target/fennel-dependencies/META-INF/fennel + a package path can be longer.
temp_root="$(cygpath -u "${TMPDIR:-/tmp}")"
check_root="$(mktemp -d "$temp_root/fnl.XXXXXX")"
trap 'rm -rf "$check_root"' EXIT
mkdir -p "$check_root/s" "$check_root/d" "$check_root/l"
cp -R "$source_dir/." "$check_root/s/"
if [ -d "$dependency_dir" ]; then
    cp -R "$dependency_dir/." "$check_root/d/"
fi
(cd "$source_dir" && find . -type d -print0) | (cd "$check_root/l" && xargs -0 mkdir -p)

status=0
search_path="$(cygpath -m "$check_root/d");$(cygpath -m "$runtime_dir")"
echo "Fennel check of $artifact: ${#sources[@]} modules"
# The whole checker output goes to the Maven log (every static initializer reset line) and to check.out for the count line
"$compiler" "$checker" "$(cygpath -m "$object_dir/modules.txt")" "$(cygpath -m "$check_root/s")" "$(cygpath -m "$check_root/l")" "$search_path" "$fail_on_error" < /dev/null | tee "$object_dir/check.out"
check_status=${PIPESTATUS[0]}
if [ "$check_status" -ne 0 ]; then
    echo "Fennel check failed (exit $check_status)" >&2
    status=1
fi
# A crash or an early exit of the checker leaves no count line: that fails the module
if ! grep -q '^Fennel static initializers run: [0-9]* ([0-9]* left an exception)' "$object_dir/check.out"; then
    echo "Fennel check failed: no \"Fennel static initializers run\" count line" >&2
    status=1
fi

for source in "${sources[@]}"; do
    mkdir -p "$output_dir/$(dirname "$source")"
    cp "$source_dir/$source" "$output_dir/$source"
done

# Every literal require("a.b.C") of the project must be found (Lua's dependency check)
declare -A module_found=()
missing=()
checked=0
require_pattern='\(require "([^"]+)"\)'
while IFS= read -r line; do
    source="${line%%:*}"
    # Fennel comments start with ; so a commented out require is not a dependency
    code="${line#*:}"
    code="${code%%;*}"
    while [[ $code =~ $require_pattern ]]; do
        module="${BASH_REMATCH[1]}"
        code="${code#*"${BASH_REMATCH[0]}"}"
        if [ -z "${module_found[$module]+set}" ]; then
            module_path="${module//.//}.fnl"
            if [ -f "$source_dir/$module_path" ] || [ -f "$dependency_dir/$module_path" ] || [ -f "$runtime_dir/$module_path" ]; then
                module_found[$module]=1
            else
                module_found[$module]=0
            fi
            checked=$((checked + 1))
        fi
        if [ "${module_found[$module]}" = "0" ]; then
            missing+=("${source#"$source_dir"/} requires $module")
        fi
    done
done < <(cd "$source_dir" && find . -type f -name '*.fnl' -print0 | LC_ALL=C sort -z | xargs -0 -r grep -HE '\(require "[^"]+"\)')
echo "Fennel required modules checked: $checked"
if [ "${#missing[@]}" -gt 0 ]; then
    echo "Fennel missing dependencies: ${#missing[@]}" >&2
    printf '  %s\n' "${missing[@]}" >&2
    status=1
fi

if [ "$status" -ne 0 ] && [ "$fail_on_error" != "true" ]; then
    echo "Fennel errors ignored (fail_on_error=$fail_on_error)"
    status=0
fi
exit $status
