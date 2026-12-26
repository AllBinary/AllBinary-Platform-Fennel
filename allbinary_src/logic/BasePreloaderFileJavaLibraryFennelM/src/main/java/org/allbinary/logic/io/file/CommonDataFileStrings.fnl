;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.logic.io.file
(var CommonDataFileStrings {})
(tset package.loaded "org.allbinary.logic.io.file.CommonDataFileStrings" CommonDataFileStrings)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set CommonDataFileStrings.__index CommonDataFileStrings)
(set CommonDataFileStrings.className "CommonDataFileStrings")
(set CommonDataFileStrings.javaClassName "org.allbinary.logic.io.file.CommonDataFileStrings")
(fn CommonDataFileStrings._init_fields [self]
  (set self.XML "xml")
  (set self._XML ".xml")
  (set self.JSON "json")
  (set self._JSON ".json")
  (set self.XSL "xsl")
  (set self._XSL ".xsl")
  (set self.JAVA "java")
  (set self._JAVA ".java")
  (set self.KT "kt")
  (set self._KT ".kt")
  (set self.TS "ts")
  (set self._TS ".ts")
  (set self.JS "js")
  (set self._JS ".js")
  (set self.CPP "cpp")
  (set self._CPP ".cpp")
  (set self.H "h")
  (set self._H ".h")
  (set self.PY "py")
  (set self._PY ".py")
  (set self.GO "go")
  (set self._GO ".go")
  (set self.CS "cs")
  (set self._CS ".cs")
  (set self.ADB "adb")
  (set self._ADB ".adb")
  (set self.ADS "ads")
  (set self._ADS ".ads")
  (set self.ADA "ada")
  (set self._ADA ".ada")
  (set self.RUST "rs")
  (set self._RUST ".rs")
  (set self.C "c")
  (set self._C ".c")
  (set self.CSHARP "cs")
  (set self._CSHARP ".cs")
  (set self.ERL "erl")
  (set self._ERL ".erl")
  (set self.HS "hs")
  (set self._HS ".hs")
  (set self.HX "hx")
  (set self._HX ".hx")
  (set self.LUA "lua")
  (set self._LUA ".lua")
  (set self.PAS "pas")
  (set self._PAS ".pas")
  (set self.ML "ml")
  (set self._ML ".ml")
  (set self.PL "pl")
  (set self._PL ".pl")
  (set self.RB "rb")
  (set self._RB ".rb")
  (set self.ZIG "zig")
  (set self._ZIG ".zig")
  (set self.PM "pm")
  (set self._PM ".pm")
  (set self.KTS "kts")
  (set self._KTS ".kts")
  (set self.CBL "cbl")
  (set self._CBL ".cbl")
  (set self.COB "cob")
  (set self._COB ".cob")
  (set self.F90 "f90")
  (set self._F90 ".f90")
  (set self.F "f")
  (set self._F ".f")
  (set self.DART "dart")
  (set self._DART ".dart")
  (set self.EX "ex")
  (set self._EX ".ex")
  (set self.EXS "exs")
  (set self._EXS ".exs")
  (set self.M "m")
  (set self._M ".m")
  (set self.SWIFT "swift")
  (set self._SWIFT ".swift")
  (set self.ASM "asm")
  (set self._ASM ".asm")
  (set self.S "s")
  (set self._S ".s")
  (set self.NIM "nim")
  (set self._NIM ".nim")
  (set self.VALA "vala")
  (set self._VALA ".vala")
  (set self.LISP "lisp")
  (set self._LISP ".lisp")
  (set self.RKT "rkt")
  (set self._RKT ".rkt")
  (set self.SCM "scm")
  (set self._SCM ".scm")
  (set self.AS "as")
  (set self._AS ".as")
  (set self.OBX "obx")
  (set self._OBX ".obx")
  (set self.SCALA "scala")
  (set self._SCALA ".scala")
  (set self.GROOVY "groovy")
  (set self._GROOVY ".groovy")
  (set self.JL "jl")
  (set self._JL ".jl")
  (set self.TCL "tcl")
  (set self._TCL ".tcl")
  (set self.WREN "wren")
  (set self._WREN ".wren")
  (set self.JANET "janet")
  (set self._JANET ".janet")
  (set self.GR "gr")
  (set self._GR ".gr")
  (set self.ELM "elm")
  (set self._ELM ".elm")
  (set self.KOTLIN "kotlin")
  (set self.TYPESCRIPT "typescript")
  (set self.JAVASCRIPT "javascript")
  (set self.C_PLUS_PLUS "c++")
  (set self.PYTHON "python")
  (set self.C_SHARP "c#")
  (set self.RUST_NAME "rust")
  (set self.RUBY "ruby")
  (set self.PERL "perl")
  (set self.OBJECT_PASCAL "objectpascal")
  (set self.OCAML "ocaml")
  (set self.HASKELL "haskell")
  (set self.HAXE "haxe")
  (set self.ERLANG "erlang")
  (set self.COBOL "cobol")
  (set self.FORTRAN "fortran")
  (set self.ELIXIR "elixir")
  (set self.OBJECTIVE_C "objective-c")
  (set self.RACKET "racket")
  (set self.SCHEME "scheme")
  (set self.ACTIONSCRIPT "actionscript")
  (set self.OBERON_PLUS "oberon+")
  (set self.JULIA "julia")
  (set self.GRAIN "grain")
  (set self.CPLUSPLUS "cplusplus")
  (set self.GOLANG "golang")
  (set self.CSHARP_ALIAS "csharp")
  (set self.C23 "c23")
  (set self.PASCAL "pascal")
  (set self.OBJECT_PASCAL_ALIAS "object pascal")
  (set self.OBJC "objc")
  (set self.OBJECTIVE_C_ALIAS "objectivec")
  (set self.ASSEMBLY "assembly")
  (set self.COMMON_LISP "common lisp")
  (set self.OBERON "oberon")
  (set self.OBERON_PLUS_ALIAS "oberonplus")
  (set self.KT_SHORT_NAME "Kt")
  (set self.TS_SHORT_NAME "Ts")
  (set self.JS_SHORT_NAME "Js")
  (set self.CPP_SHORT_NAME "Cpp")
  (set self.PY_SHORT_NAME "Py")
  (set self.GO_SHORT_NAME "Go")
  (set self.CS_SHORT_NAME "Cs")
  (set self.ADA_SHORT_NAME "Ada")
  (set self.RUST_SHORT_NAME "Rust")
  (set self.LUA_SHORT_NAME "Lua")
  (set self.C_SHORT_NAME "C")
  (set self.ZIG_SHORT_NAME "Zig")
  (set self.RB_SHORT_NAME "Rb")
  (set self.PL_SHORT_NAME "Pl")
  (set self.PAS_SHORT_NAME "Pas")
  (set self.ML_SHORT_NAME "Ml")
  (set self.HS_SHORT_NAME "Hs")
  (set self.HX_SHORT_NAME "Hx")
  (set self.ERL_SHORT_NAME "Erl")
  (set self.CBL_SHORT_NAME "Cbl")
  (set self.F90_SHORT_NAME "F90")
  (set self.DART_SHORT_NAME "Dart")
  (set self.EX_SHORT_NAME "Ex")
  (set self.OBJC_SHORT_NAME "ObjC")
  (set self.SWIFT_SHORT_NAME "Swift")
  (set self.ASM_SHORT_NAME "Asm")
  (set self.NIM_SHORT_NAME "Nim")
  (set self.VALA_SHORT_NAME "Vala")
  (set self.LISP_SHORT_NAME "Lisp")
  (set self.RKT_SHORT_NAME "Rkt")
  (set self.SCM_SHORT_NAME "Scm")
  (set self.AS_SHORT_NAME "As")
  (set self.OBX_SHORT_NAME "Obx")
  (set self.SCALA_SHORT_NAME "Scala")
  (set self.GROOVY_SHORT_NAME "Groovy")
  (set self.JL_SHORT_NAME "Jl")
  (set self.TCL_SHORT_NAME "Tcl")
  (set self.WREN_SHORT_NAME "Wren")
  (set self.JANET_SHORT_NAME "Janet")
  (set self.GR_SHORT_NAME "Gr")
  (set self.ELM_SHORT_NAME "Elm")
  (set self.UNCRYPTED_EXTENSION self.XML)
  (set self.ENCRYPTED_EXTENSION "abd"))
(fn CommonDataFileStrings._jinit [self]
  (CommonDataFileStrings._init_fields self)
  self)
(fn CommonDataFileStrings.new []
  (CommonDataFileStrings._jinit (setmetatable {} CommonDataFileStrings)))
(fn CommonDataFileStrings.getInstance []
  CommonDataFileStrings.instance_f)
(set CommonDataFileStrings.instance_f (CommonDataFileStrings.new))
CommonDataFileStrings

