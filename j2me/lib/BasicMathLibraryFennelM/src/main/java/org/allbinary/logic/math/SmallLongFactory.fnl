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
(var SmallLongFactory {})
(tset package.loaded "org.allbinary.logic.math.SmallLongFactory" SmallLongFactory)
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
(set SmallLongFactory.__index SmallLongFactory)
(set SmallLongFactory.className "SmallLongFactory")
(set SmallLongFactory.javaClassName "org.allbinary.logic.math.SmallLongFactory")
(fn SmallLongFactory._init_fields [self]
  (set self.NEGATIVE_MAX 500)
  (set self.POSITIVE_MAX 0x2D1)
  (set self.INTEGER_ARRAY (java_new_array nil (+ self.NEGATIVE_MAX self.POSITIVE_MAX)))
  (set self.STRING_ARRAY (java_new_array nil (+ self.NEGATIVE_MAX self.POSITIVE_MAX)))
  (set self.MIN 0)
  (set self.lastMin 0)
  (set self.lastNegativeMin 0))
(fn SmallLongFactory.getInstance []
  SmallLongFactory.instance_f)
(fn SmallLongFactory.initWithRange [self value negativeValue]
  (for [index (- value 1) self.lastMin (- 1)]
    (tset self.INTEGER_ARRAY (+ (+ index self.NEGATIVE_MAX) 1) index))
  (for [index (- negativeValue 1) self.lastNegativeMin (- 1)]
    (tset self.INTEGER_ARRAY (+ index 1) (- index)))
  (if (< self.lastMin value)
    (do
      (set self.lastMin value)
      (set self.MIN value)))
  (if (< self.lastNegativeMin negativeValue)
    (do
      (set self.lastNegativeMin negativeValue))))
(fn SmallLongFactory.init [self]
  (if (rawequal (. self.INTEGER_ARRAY 1) nil)
    (do
      (if (or (< self.lastMin self.POSITIVE_MAX) (< self.lastNegativeMin self.NEGATIVE_MAX))
        (do
          (for [index (- self.POSITIVE_MAX 1) self.lastMin (- 1)]
            (tset self.INTEGER_ARRAY (+ (+ index self.NEGATIVE_MAX) 1) index))
          (for [index (- self.NEGATIVE_MAX 1) self.lastNegativeMin (- 1)]
            (tset self.INTEGER_ARRAY (+ index 1) (- index)))
          (set self.lastMin self.POSITIVE_MAX)
          (set self.lastNegativeMin self.NEGATIVE_MAX))))))
(fn SmallLongFactory._jinit [self]
  (SmallLongFactory._init_fields self)
  self)
(fn SmallLongFactory.new [...]
  (var self (setmetatable {} SmallLongFactory))
  (SmallLongFactory._jinit self ...)
  self)
(fn SmallLongFactory.getInstanceNoThrow [self index]
  (if (> (+ index self.NEGATIVE_MAX) (- (or self.INTEGER_ARRAY.n (length self.INTEGER_ARRAY)) 1))
    (do
      (. self.INTEGER_ARRAY (+ (+ (- 1) self.NEGATIVE_MAX) 1)))
    (do
      (. self.INTEGER_ARRAY (+ (+ index self.NEGATIVE_MAX) 1)))))
(fn SmallLongFactory.getString [self index]
  (var i (+ index self.NEGATIVE_MAX))
  (if (rawequal (. self.STRING_ARRAY (+ i 1)) nil)
    (do
      (tset self.STRING_ARRAY (+ i 1) (tostring (. self.INTEGER_ARRAY (+ i 1))))))
  (. self.STRING_ARRAY (+ i 1)))
(set SmallLongFactory.instance_f (SmallLongFactory.new))
SmallLongFactory

