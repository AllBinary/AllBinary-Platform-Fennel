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
(var SmallIntegerSingletonFactory {})
(tset package.loaded "org.allbinary.logic.math.SmallIntegerSingletonFactory" SmallIntegerSingletonFactory)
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
(var AndroidUtil (java_lazy "org.allbinary.AndroidUtil"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set SmallIntegerSingletonFactory.__index SmallIntegerSingletonFactory)
(set SmallIntegerSingletonFactory.className "SmallIntegerSingletonFactory")
(set SmallIntegerSingletonFactory.javaClassName "org.allbinary.logic.math.SmallIntegerSingletonFactory")
(fn SmallIntegerSingletonFactory._init_fields [self]
  (set self.NEGATIVE_MAX 500)
  (set self.POSITIVE_MAX 0x2D1)
  (set self.INTEGER_ARRAY (java_new_array nil (+ self.NEGATIVE_MAX self.POSITIVE_MAX)))
  (set self.STRING_ARRAY (java_new_array nil (+ self.NEGATIVE_MAX self.POSITIVE_MAX)))
  (set self.MIN 0)
  (set self.lastMin 0)
  (set self.lastNegativeMin 0))
(fn SmallIntegerSingletonFactory.getInstance []
  SmallIntegerSingletonFactory.instance_f)
(fn SmallIntegerSingletonFactory.getMin [self]
  (var minAllowed (self:getMinAllowed))
  (if (<= self.MIN minAllowed)
    (do
      (if (J2MEUtil.isJ2ME)
        nil (AndroidUtil.isAndroid)
        (do
          (var logUtil (LogUtil.getInstance))
          (logUtil:putF (tostring (: (: (StringMaker.new) "append" "Android InputFactory was initialized before GameMidlet: ") "appendint" self.MIN)) self "getMin")
          (self:initWithRange 0x291 6))
        (do
          (var logUtil (LogUtil.getInstance))
          (logUtil:putF (tostring (: (: (StringMaker.new) "append" "InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ") "appendint" self.MIN)) self "getMin")
          (self:initWithRange 0x2D0 6)))))
  (if (<= self.MIN minAllowed)
    (do
      (var logUtil (LogUtil.getInstance))
      (logUtil:put "This means you loaded the InputFactory before determining the platform input size requirements." self "getMin" ((. (require "java.lang.Exception") "new")))))
  self.MIN)
(fn SmallIntegerSingletonFactory.getMinAllowed [self]
  (if (J2MEUtil.isJ2ME)
    (do
      0)
    (do
      (if (AndroidUtil.isAndroid)
        (do
          0x101)
        (do
          23)))))
(fn SmallIntegerSingletonFactory.initWithRange [self value negativeValue]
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
(fn SmallIntegerSingletonFactory.init [self]
  (if (or (< self.lastMin self.POSITIVE_MAX) (< self.lastNegativeMin self.NEGATIVE_MAX))
    (do
      (for [index (- self.POSITIVE_MAX 1) self.lastMin (- 1)]
        (tset self.INTEGER_ARRAY (+ (+ index self.NEGATIVE_MAX) 1) index))
      (for [index (- self.NEGATIVE_MAX 1) self.lastNegativeMin (- 1)]
        (tset self.INTEGER_ARRAY (+ index 1) (- index)))
      (set self.lastMin self.POSITIVE_MAX)
      (set self.MIN self.lastMin)
      (set self.lastNegativeMin self.NEGATIVE_MAX))))
(fn SmallIntegerSingletonFactory._jinit [self]
  (SmallIntegerSingletonFactory._init_fields self)
  (self:initWithRange 23 0)
  self)
(fn SmallIntegerSingletonFactory.new [...]
  (var self (setmetatable {} SmallIntegerSingletonFactory))
  (SmallIntegerSingletonFactory._jinit self ...)
  self)
(fn SmallIntegerSingletonFactory.getAt [self index]
  (. self.INTEGER_ARRAY (+ (+ index self.NEGATIVE_MAX) 1)))
(fn SmallIntegerSingletonFactory.getAtNoThrow [self index]
  (if (> (+ index self.NEGATIVE_MAX) (- (or self.INTEGER_ARRAY.n (length self.INTEGER_ARRAY)) 1))
    (do
      (. self.INTEGER_ARRAY (+ (+ (- 1) self.NEGATIVE_MAX) 1)))
    (do
      (. self.INTEGER_ARRAY (+ (+ index self.NEGATIVE_MAX) 1)))))
(fn SmallIntegerSingletonFactory.createInstance [self index]
  (var integer (self:getAt index))
  (if (rawequal integer nil)
    (do
      (set integer index)))
  integer)
(fn SmallIntegerSingletonFactory.getString [self index]
  (var i (+ index self.NEGATIVE_MAX))
  (if (rawequal (. self.STRING_ARRAY (+ i 1)) nil)
    (do
      (tset self.STRING_ARRAY (+ i 1) (tostring (. self.INTEGER_ARRAY (+ i 1))))))
  (. self.STRING_ARRAY (+ i 1)))
(set SmallIntegerSingletonFactory.instance_f (SmallIntegerSingletonFactory.new))
SmallIntegerSingletonFactory

