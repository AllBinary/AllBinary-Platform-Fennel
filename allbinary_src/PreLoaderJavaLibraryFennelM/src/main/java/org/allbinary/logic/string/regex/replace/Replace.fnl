;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.logic.string.regex.replace
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var Replace {})
(tset package.loaded "org.allbinary.logic.string.regex.replace.Replace" Replace)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var J2SEUtil (java_lazy "org.allbinary.J2SEUtil"))
(var AppUrlGlobals (java_lazy "org.allbinary.globals.AppUrlGlobals"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_12 jf_val_12
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set Replace.__index Replace)
(set Replace.className "Replace")
(set Replace.javaClassName "org.allbinary.logic.string.regex.replace.Replace")
(fn Replace._init_fields [self]
  (set self.logUtil_pReplace (LogUtil.getInstance))
  (set self.j2seUtil_pReplace (J2SEUtil.getInstance))
  (set self.REPLACERS__pReplace "Replacers: ")
  (set self.ALL_pReplace "all")
  (set self.FOUND_KEY_pReplace "found key total: ")
  (if (= self.hashMap_pReplace nil)
    (do
      (set self.hashMap_pReplace nil))))
(fn Replace._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (Replace._new2 self ...)) (= count 1)
    (do
      (Replace._new1 self ...))
    (do
      (error (.. "No constructor of Replace takes " (.. count " arguments")))
      (values))))
(fn Replace.new [...]
  (var self (setmetatable {} Replace))
  (Replace._jinit self ...)
  self)
(fn Replace._new2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string")))
    (do
      (Replace._new2_1 self ...))
    (do
      (Replace._new2_2 self ...))))
(fn Replace._new2_1 [self key value]
  (Replace._init_fields self)
  (set self.hashMap_pReplace (: (StdUtil.getInstance) "createHashMap"))
  (self.hashMap_pReplace:put [key] [value])
  self)
(fn Replace._new2_2 [self keys values_jf]
  (Replace._init_fields self)
  (set self.hashMap_pReplace (: (StdUtil.getInstance) "createHashMap"))
  (self.hashMap_pReplace:put keys values_jf)
  self)
(fn Replace._new1 [self hashMap]
  (Replace._init_fields self)
  (set self.hashMap_pReplace hashMap)
  self)
(fn Replace.all [self replace]
  (self:upTo replace (. (require "java.lang.Integer") "MIN_VALUE")))
(fn Replace.upTo [self replace total]
  (var replace replace)
  (var newStringBuffer (StringMaker.new))
  (var totalNumberOfReplaces 0)
  (var keys nil)
  (var values_jf nil)
  (var keyArray (self.j2seUtil_pReplace:getHashMapAsArray self.hashMap_pReplace))
  (var size (or keyArray.n (length keyArray)))
  (for [index2 0 (- size 1)]
    (set keys (. keyArray (+ index2 1)))
    (set values_jf (self.hashMap_pReplace:get keys))
    (var foundTotal 0)
    (var index 0)
    (var nextKey nil)
    (var end_ 0)
    (var nextSecondKey nil)
    (var begin2 0)
    (var jf_brk_35 false)
    (while (and (not jf_brk_35) (< index (length replace)))
      (var begin (- (or (string.find replace (. keys 1) (+ index 1) true) 0) 1))
      (if (not (rawequal begin (- 1)))
        (do
          (set foundTotal (+ foundTotal 1))
          (if (rawequal (java_fmod foundTotal 100) 0)
            (do
              (print (.. ((. (require "allbinary_java") "to_string") self.FOUND_KEY_pReplace) ((. (require "allbinary_java") "to_string") foundTotal)))))
          (set nextKey (. keys 1))
          (set end_ (- (band (+ (+ begin (length nextKey)) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (newStringBuffer:delete 0 (: newStringBuffer "length"))
          (newStringBuffer:append (string.sub replace (+ 0 1) begin))
          (newStringBuffer:append (. values_jf 1))
          (set index (: newStringBuffer "length"))
          (newStringBuffer:append (string.sub replace (+ end_ 1) (length replace)))
          (set replace ((. (require "allbinary_java") "to_string") newStringBuffer))
          (if (> (or keys.n (length keys)) 1)
            (do
              (set nextSecondKey (. keys 2))
              (set begin2 (- (or (string.find replace nextSecondKey (+ index 1) true) 0) 1))
              (if (not (rawequal begin2 (- 1)))
                (do
                  (var end2 (- (band (+ (+ begin2 (length nextSecondKey)) 0x80000000) 0xFFFFFFFF) 0x80000000))
                  (newStringBuffer:delete 0 (: newStringBuffer "length"))
                  (newStringBuffer:append (string.sub replace (+ 0 1) begin2))
                  (newStringBuffer:append (. values_jf 2))
                  (set index (: newStringBuffer "length"))
                  (newStringBuffer:append (string.sub replace (+ end2 1) (length replace)))
                  (set replace ((. (require "allbinary_java") "to_string") newStringBuffer))))))
          (set totalNumberOfReplaces (- (band (+ (+ totalNumberOfReplaces 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (and (not (rawequal total (. (require "java.lang.Integer") "MIN_VALUE"))) (>= totalNumberOfReplaces total))
            (do
              (set jf_brk_35 true))))
        (do
          (set jf_brk_35 true)))))
  (if (> totalNumberOfReplaces 0)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "REPLACE"))
        (do
          (self.logUtil_pReplace:putF (.. "Total Number Of Replaces: " ((. (require "allbinary_java") "to_string") totalNumberOfReplaces)) self self.ALL_pReplace)))))
  replace)
(fn Replace.line [self replace]
  (var replace replace)
  (var newStringBuffer (StringMaker.new))
  (var totalNumberOfReplaces 0)
  (var key nil)
  (var value nil)
  (var keyArray (self.j2seUtil_pReplace:getHashMapAsArray self.hashMap_pReplace))
  (var size (or keyArray.n (length keyArray)))
  (for [index2 0 (- size 1)]
    (set key (. keyArray (+ index2 1)))
    (set value (self.hashMap_pReplace:get key))
    (var index 0)
    (var jf_brk_38 false)
    (while (and (not jf_brk_38) (< index (length replace)))
      (newStringBuffer:delete 0 (: newStringBuffer "length"))
      (var begin (- (or (string.find replace key (+ index 1) true) 0) 1))
      (if (not (rawequal begin (- 1)))
        (do
          (print self.FOUND_KEY_pReplace)
          (var end_ (- (band (+ (+ (- (or (string.find replace "\n" (+ (- (band (+ (+ begin (length key)) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) true) 0) 1) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (>= end_ 0)
            (do
              (newStringBuffer:append (string.sub replace (+ 0 1) begin))
              (set index (: newStringBuffer "length"))
              (newStringBuffer:append (string.sub replace (+ end_ 1) (length replace)))
              (set replace ((. (require "allbinary_java") "to_string") newStringBuffer))
              (set totalNumberOfReplaces (- (band (+ (+ totalNumberOfReplaces 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
        (do
          (set jf_brk_38 true)))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "REPLACE"))
    (do
      (self.logUtil_pReplace:putF (.. "Total Number Of Replaces: " ((. (require "allbinary_java") "to_string") totalNumberOfReplaces)) self self.ALL_pReplace)))
  replace)
(fn Replace.main [args]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringUtil (StringUtil.getInstance))
      (var appUrlGlobals (AppUrlGlobals.new))
      (appUrlGlobals:setWebappPath "G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools")
      (URLGLOBALS.init appUrlGlobals)
      (var testString "\"super gun\" big tank \"goodgunriflegun")
      (var replace (Replace.new "gun" "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz"))
      (print (.. "Old String: " ((. (require "allbinary_java") "to_string") testString)))
      (set testString (replace:all testString))
      (print (.. "New String: " ((. (require "allbinary_java") "to_string") testString)))
      (var replaceCat (Replace.new "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz" stringUtil.EMPTY_STRING))
      (set testString (replaceCat:all testString))
      (print (.. "New String: " ((. (require "allbinary_java") "to_string") testString)))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
Replace

