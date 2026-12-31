#!/usr/bin/env bash

# Checks the Fennel files the Fennel converter generated (the Lua converter's output translated to Fennel by
# LuaToFennelTranslator: one module per class, loaded with require like Lua).
# planned_language_build/fennel/jcheck.fnl, run by the Fennel compiler (fennel-1.6.1.exe, Fennel on PUC Lua 5.4):
# 1. compiles every .fnl of this project in strict mode (only the standard Lua globals are allowed, like
#    fennel --globals): an unknown name or a syntax error fails the module;
# 2. loads every module of the project (require of the compiled Lua), which runs its top level: the class tables, the
#    base class requires and the static initializers, and then runs the static initializers the Lua output defers for
#    nested classes. Only Java exceptions are reported and reset ("Fennel static initializer <module> left exception
#    <class>: ... (reset)"); a Lua error that is no Java exception, a module that is not found, any output on stderr, a
#    nonzero exit or a timeout (FENNEL_RUN_TIMEOUT, default 600 s) fails the module.
#    Fennel integration s1 (2026-12-25): the last two non-empty output lines must be exactly this run's random key line
#    "Fennel static initializers key: <key>" and "Fennel static initializers run: N (K left an exception)" with K = the
#    reset lines of the output, and every project module must have loaded. Success prints "Fennel run checked: ...".
# The dependencies: each dependency jar has its files under META-INF/fennel/modules/<artifactId> (this script writes
# them), and planned_language_build/fennel/jdeps.fnl chooses one copy of each file (Java class path order of the Java
# module, java-classpath-order.txt next to the pom; language-only duplicates: superset rule; no order file fails).
# Then every require("a.b.C") of the project must be a module of the project, its dependencies or the runtime.
# The sources are copied to the output folder (META-INF/fennel of the jar), keeping the package folders, and again under
# META-INF/fennel/modules/<artifactId>.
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
# Fennel integration s1 (12-30): the pom's fail_on_error is only printed; every failure exits 1 (Terra s1 precedent: a
# check that passes with fail_on_error=false is no check)
echo "fennel fail_on_error argument: ${9:-true} (ignored: failures always fail)"
fail_on_error=true
plb="${FENNEL_PLB:-G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/fennel}"
checker="$plb/jcheck.fnl"
chooser="$plb/jdeps.fnl"
run_timeout="${FENNEL_RUN_TIMEOUT:-600}"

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

failures=()

# The check runs in a short temporary tree (project sources, chosen dependency sources, compiled Lua): Lua's io.open fails
# on Windows paths over 260 characters, and target/fennel-dependencies/META-INF/fennel + a package path can be longer.
temp_root="$(cygpath -u "${TMPDIR:-/tmp}")"
check_root="$(mktemp -d "$temp_root/fnl.XXXXXX")"
trap 'rm -rf "$check_root"' EXIT
mkdir -p "$check_root/s" "$check_root/d" "$check_root/l" "$check_root/m"
cp -R "$source_dir/." "$check_root/s/"
(cd "$source_dir" && find . -type d -print0) | (cd "$check_root/l" && xargs -0 mkdir -p)

# The order file of THIS module: <module folder>/java-classpath-order.txt, module folder = the parent of target
# (object_dir = <module>/target/fennel-objects; sources may live in a sibling folder, Zsh s14 / Jule s9 finding)
module_dir="$(dirname "$(dirname "$object_dir")")"
order_file="$module_dir/java-classpath-order.txt"
echo "fennel java order file: $( [ -f "$order_file" ] && echo own || echo missing ) $order_file"

# Dependency files: only the per-module copies count (a dependency .fnl outside modules/ that no module copy has means a
# jar from before this layout: fails)
if [ -d "$dependency_dir/modules" ]; then
    cp -R "$dependency_dir/modules/." "$check_root/m/"
fi
(cd "$check_root/m" && find . -type f -name '*.fnl' | sed 's#^\./##' | LC_ALL=C sort) > "$check_root/candidates.txt"
if [ -s "$check_root/candidates.txt" ] || [ -f "$order_file" ]; then
    : > "$check_root/chosen.txt"
    if [ -s "$check_root/candidates.txt" ]; then
        (cd "$check_root" && timeout -k 10 "$run_timeout" "$compiler" "$(cygpath -m "$chooser")" candidates.txt "$(cygpath -m "$order_file")" m chosen.txt < /dev/null)
        chooser_status=$?
        [ "$chooser_status" -ne 0 ] && failures+=("dependency copy choice (exit $chooser_status)")
    else
        echo "Fennel duplicates: 0 files with more copies (no dependency files); order file $( [ -f "$order_file" ] && echo present || echo missing )"
    fi
    # Fennel integration s1 (12-30): one tar pipe instead of a mkdir + cp per file (Cygwin process starts made a module with
    # thousands of dependency files take minutes); the artifact folder (first path part) is stripped like ${chosen#*/}
    if [ -s "$check_root/chosen.txt" ]; then
        (cd "$check_root/m" && tar -cf - -T "$check_root/chosen.txt") | (cd "$check_root/d" && tar -xf - --strip-components=1)
    fi
fi
[ -f "$order_file" ] || failures+=("no java-classpath-order.txt")
if [ -d "$dependency_dir" ]; then
    stray=$(cd "$dependency_dir" && find . -path ./modules -prune -o -type f -name '*.fnl' -print | sed 's#^\./##' | while IFS= read -r f; do [ -f "$check_root/d/$f" ] || echo "$f"; done | head -5)
    if [ -n "$stray" ]; then
        echo "Fennel dependency files without a module copy (old jar layout):" $stray
        failures+=("dependency files without a module copy")
    fi
fi

key="$(head -c 12 /dev/urandom | od -An -tx1 | tr -d ' \n')"
search_path="$(cygpath -m "$check_root/d");$(cygpath -m "$runtime_dir")"
echo "Fennel check of $artifact: ${#sources[@]} modules"
# stdout goes to the Maven log (every reset line) and check.out; stderr to check.err (and the log): any stderr fails
timeout -k 10 "$run_timeout" "$compiler" "$(cygpath -m "$checker")" "$(cygpath -m "$object_dir/modules.txt")" "$(cygpath -m "$check_root/s")" "$(cygpath -m "$check_root/l")" "$search_path" "$fail_on_error" "$key" < /dev/null 2> "$object_dir/check.err" | tr -d '\r' | tee "$object_dir/check.out"
check_status=${PIPESTATUS[0]}
if [ -s "$object_dir/check.err" ]; then
    sed 's/^/stderr: /' "$object_dir/check.err"
    failures+=("output on stderr ($(wc -l < "$object_dir/check.err") lines)")
fi
[ "$check_status" -eq 124 ] || [ "$check_status" -eq 137 ] && failures+=("timeout after $run_timeout s")
[ "$check_status" -ne 0 ] && failures+=("checker exit $check_status")
mapfile -t last_two < <(grep -v '^[[:space:]]*$' "$object_dir/check.out" | tail -2)
# Fennel integration s1 (12-30): the checker writes the key and count lines once; a module that prints such a line fails
key_lines=$(grep -c '^Fennel static initializers key: ' "$object_dir/check.out")
count_lines=$(grep -c '^Fennel static initializers run: ' "$object_dir/check.out")
[ "$key_lines" -ne 1 ] || [ "$count_lines" -ne 1 ] && failures+=("key/count lines: $key_lines key, $count_lines count (must be 1 each)")
resets=$(grep -c '^Fennel static initializer [^ ]* left exception .* (reset)$' "$object_dir/check.out")
if [ "${#last_two[@]}" -ne 2 ] || [ "${last_two[0]}" != "Fennel static initializers key: $key" ]; then
    failures+=("key line missing or not the last but one line")
elif ! [[ "${last_two[1]}" =~ ^Fennel\ static\ initializers\ run:\ ([0-9]+)\ \(([0-9]+)\ left\ an\ exception\)$ ]]; then
    failures+=("count line missing or not the last line")
else
    initializers="${BASH_REMATCH[1]}"
    left="${BASH_REMATCH[2]}"
    [ "$left" -ne "$resets" ] && failures+=("count line says $left left an exception, $resets reset lines")
    [ "$initializers" -lt "${#sources[@]}" ] && failures+=("count line says $initializers initializers for ${#sources[@]} modules")
    loaded_line="$(grep '^Fennel modules loaded: ' "$object_dir/check.out" | tail -1)"
    [ "$loaded_line" != "Fennel modules loaded: ${#sources[@]} of ${#sources[@]} errors: 0" ] && failures+=("not every module loaded: $loaded_line")
fi

# Fennel integration s1 (12-30): the sources copied with tar (one process each) instead of 2 cp per file
mkdir -p "$output_dir/modules/$artifact"
(cd "$source_dir" && tar -cf - -T "$object_dir/modules.txt") | (cd "$output_dir" && tar -xf -)
(cd "$source_dir" && tar -cf - -T "$object_dir/modules.txt") | (cd "$output_dir/modules/$artifact" && tar -xf -)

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
            if [ -f "$source_dir/$module_path" ] || [ -f "$check_root/d/$module_path" ] || [ -f "$runtime_dir/$module_path" ]; then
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

# Dropped code (marker audit 12-29): the Lua converter's "Otherwise - " comment (LuaToFennelTranslator writes it as a
# ";; Otherwise - " line plus (jf-dropped-code)) and an untranslatable file ((jf-fennel-translation-failed)) fail the module
mapfile -t dropped < <(cd "$source_dir" && find . -type f -name '*.fnl' -print0 | LC_ALL=C sort -z | xargs -0 -r grep -HnE 'Otherwise - |jf-dropped-code|jf-fennel-translation-failed' | sed 's#^\./##' | head -20)
dropped_count=$(cd "$source_dir" && find . -type f -name '*.fnl' -print0 | xargs -0 -r grep -lE 'Otherwise - |jf-dropped-code|jf-fennel-translation-failed' | wc -l)
echo "Fennel dropped-code files: $dropped_count"
if [ "$dropped_count" -gt 0 ]; then
    printf '  %s\n' "${dropped[@]}"
    failures+=("dropped code in $dropped_count files")
fi
if [ "${#missing[@]}" -gt 0 ]; then
    echo "Fennel missing dependencies: ${#missing[@]}"
    printf '  %s\n' "${missing[@]}"
    failures+=("missing dependencies (${#missing[@]})")
fi

if [ "${#failures[@]}" -gt 0 ]; then
    printf 'Fennel build failures: %s\n' "$(IFS=';'; echo "${failures[*]}")"
    echo "Fennel build failures: $artifact" >&2
    exit 1
fi
echo "Fennel run checked: $artifact key line ok, ${initializers} initializers, ${left} left an exception"
exit 0
