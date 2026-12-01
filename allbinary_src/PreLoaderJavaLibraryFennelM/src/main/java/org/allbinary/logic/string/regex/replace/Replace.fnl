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
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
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
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set Replace.__index Replace)
(set Replace.className "Replace")
(set Replace.javaClassName "org.allbinary.logic.string.regex.replace.Replace")
(fn Replace._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.j2seUtil (J2SEUtil.getInstance))
  (set self.REPLACERS_ "Replacers: ")
  (set self.ALL "all")
  (set self.FOUND_KEY "found key total: ")
  (if (= self.hashMap nil)
    (do
      (set self.hashMap nil))))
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
  (set self.hashMap (: (StdUtil.getInstance) "createHashMap"))
  (self.hashMap:put [key] [value])
  self)
(fn Replace._new2_2 [self keys values_jf]
  (Replace._init_fields self)
  (set self.hashMap (: (StdUtil.getInstance) "createHashMap"))
  (self.hashMap:put keys values_jf)
  self)
(fn Replace._new1 [self hashMap]
  (Replace._init_fields self)
  (set self.hashMap hashMap)
  self)
(fn Replace.all [self replace]
  (self:upTo replace (. (require "java.lang.Integer") "MIN_VALUE")))
(fn Replace.upTo [self replace total]
  (var replace replace)
  (var newStringBuffer (StringMaker.new))
  (var totalNumberOfReplaces 0)
  (var keys nil)
  (var values_jf nil)
  (var keyArray (self.j2seUtil:getHashMapAsArray self.hashMap))
  (var size (or keyArray.n (length keyArray)))
  (for [index2 0 (- size 1)]
    (set keys (. keyArray (+ index2 1)))
    (set values_jf (self.hashMap:get keys))
    (var foundTotal 0)
    (var index 0)
    (var nextKey nil)
    (var end_ 0)
    (var nextSecondKey nil)
    (var begin2 0)
    (var jf_brk_27 false)
    (while (and (not jf_brk_27) (< index (length replace)))
      (var begin (- (or (string.find replace (. keys 1) (+ index 1) true) 0) 1))
      (if (not (rawequal begin (- 1)))
        (do
          (set foundTotal (+ foundTotal 1))
          (if (rawequal (math.fmod foundTotal 100) 0)
            (do
              (print (.. ((. (require "allbinary_java") "to_string") self.FOUND_KEY) ((. (require "allbinary_java") "to_string") foundTotal)))))
          (set nextKey (. keys 1))
          (set end_ (+ begin (length nextKey)))
          (newStringBuffer:delete 0 (: newStringBuffer "length"))
          (newStringBuffer:append (string.sub replace (+ 0 1) begin))
          (newStringBuffer:append (. values_jf 1))
          (set index (: newStringBuffer "length"))
          (newStringBuffer:append (string.sub replace (+ end_ 1) (length replace)))
          (set replace (tostring newStringBuffer))
          (if (> (or keys.n (length keys)) 1)
            (do
              (set nextSecondKey (. keys 2))
              (set begin2 (- (or (string.find replace nextSecondKey (+ index 1) true) 0) 1))
              (if (not (rawequal begin2 (- 1)))
                (do
                  (var end2 (+ begin2 (length nextSecondKey)))
                  (newStringBuffer:delete 0 (: newStringBuffer "length"))
                  (newStringBuffer:append (string.sub replace (+ 0 1) begin2))
                  (newStringBuffer:append (. values_jf 2))
                  (set index (: newStringBuffer "length"))
                  (newStringBuffer:append (string.sub replace (+ end2 1) (length replace)))
                  (set replace (tostring newStringBuffer))))))
          (set totalNumberOfReplaces (+ totalNumberOfReplaces 1))
          (if (and (not (rawequal total (. (require "java.lang.Integer") "MIN_VALUE"))) (>= totalNumberOfReplaces total))
            (do
              (set jf_brk_27 true))))
        (do
          (set jf_brk_27 true)))))
  (if (> totalNumberOfReplaces 0)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "REPLACE"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Total Number Of Replaces: ") ((. (require "allbinary_java") "to_string") totalNumberOfReplaces)) self self.ALL)))))
  replace)
(fn Replace.line [self replace]
  (var replace replace)
  (var newStringBuffer (StringMaker.new))
  (var totalNumberOfReplaces 0)
  (var key nil)
  (var value nil)
  (var keyArray (self.j2seUtil:getHashMapAsArray self.hashMap))
  (var size (or keyArray.n (length keyArray)))
  (for [index2 0 (- size 1)]
    (set key (. keyArray (+ index2 1)))
    (set value (self.hashMap:get key))
    (var index 0)
    (var jf_brk_30 false)
    (while (and (not jf_brk_30) (< index (length replace)))
      (newStringBuffer:delete 0 (: newStringBuffer "length"))
      (var begin (- (or (string.find replace key (+ index 1) true) 0) 1))
      (if (not (rawequal begin (- 1)))
        (do
          (print self.FOUND_KEY)
          (var end_ (+ (- (or (string.find replace "\n" (+ (+ begin (length key)) 1) true) 0) 1) 1))
          (if (>= end_ 0)
            (do
              (newStringBuffer:append (string.sub replace (+ 0 1) begin))
              (set index (: newStringBuffer "length"))
              (newStringBuffer:append (string.sub replace (+ end_ 1) (length replace)))
              (set replace (tostring newStringBuffer))
              (set totalNumberOfReplaces (+ totalNumberOfReplaces 1)))))
        (do
          (set jf_brk_30 true)))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "REPLACE"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Total Number Of Replaces: ") ((. (require "allbinary_java") "to_string") totalNumberOfReplaces)) self self.ALL)))
  replace)
(fn Replace.main [args]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringUtil (StringUtil.getInstance))
      (var appUrlGlobals (AppUrlGlobals.new))
      (appUrlGlobals:setWebappPath "G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools")
      (URLGLOBALS.init appUrlGlobals)
      (var testString "\"super gun\" big tank \"goodgunriflegun")
      (var replace (Replace.new "gun" "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz"))
      (print (.. ((. (require "allbinary_java") "to_string") "Old String: ") ((. (require "allbinary_java") "to_string") testString)))
      (set testString (replace:all testString))
      (print (.. ((. (require "allbinary_java") "to_string") "New String: ") ((. (require "allbinary_java") "to_string") testString)))
      (var replaceCat (Replace.new "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz" stringUtil.EMPTY_STRING))
      (set testString (replaceCat:all testString))
      (print (.. ((. (require "allbinary_java") "to_string") "New String: ") ((. (require "allbinary_java") "to_string") testString)))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e))))))))
Replace

