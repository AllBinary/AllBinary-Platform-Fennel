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
;; package org.allbinary.logic.math
(var PrimitiveLongSingleton {})
(tset package.loaded "org.allbinary.logic.math.PrimitiveLongSingleton" PrimitiveLongSingleton)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set PrimitiveLongSingleton.__index PrimitiveLongSingleton)
(set PrimitiveLongSingleton.className "PrimitiveLongSingleton")
(set PrimitiveLongSingleton.javaClassName "org.allbinary.logic.math.PrimitiveLongSingleton")
(fn PrimitiveLongSingleton._init_fields [self]
  (set self.UNK ["U" "n" "k"])
  (set self.NUMBER_ARRAY {"jt" "B" 1 0 2 1 3 2 4 3 5 4 6 5 7 6 8 7 9 8 10 9})
  (set self.NUMBER_CHAR_ARRAY ["0" "1" "2" "3" "4" "5" "6" "7" "8" "9"])
  (set self.NUMBER_CHAR_ARRAYS [["0"] ["1"] ["2"] ["3"] ["4"] ["5"] ["6"] ["7"] ["8"] ["9"]])
  (set self.ZERO [(. self.NUMBER_CHAR_ARRAY 1)]))
(fn PrimitiveLongSingleton._jinit [self]
  (PrimitiveLongSingleton._init_fields self)
  self)
(fn PrimitiveLongSingleton.new []
  (PrimitiveLongSingleton._jinit (setmetatable {} PrimitiveLongSingleton)))
(fn PrimitiveLongSingleton.getInstance []
  PrimitiveLongSingleton.instance_f)
(fn PrimitiveLongSingleton.getNumberFromChar [self numberAsChar]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var size (or self.NUMBER_CHAR_ARRAY.n (length self.NUMBER_CHAR_ARRAY)))
  (for [index 0 (- size 1) &until jf_ret_20]
    (if (rawequal (. self.NUMBER_CHAR_ARRAY (+ index 1)) numberAsChar)
      (do
        (set jf_ret_20 true) (set jf_val_20 (. self.NUMBER_ARRAY (+ index 1))))))
  (if jf_ret_20 jf_val_20
    (do
    (error ((. (require "java.lang.Exception") "new") (tostring (: (: (StringMaker.new) "append" "numberAsChar was not in array: ") "appendchar" numberAsChar))) 0)
    (values))))
(set PrimitiveLongSingleton.instance_f (PrimitiveLongSingleton.new))
PrimitiveLongSingleton

