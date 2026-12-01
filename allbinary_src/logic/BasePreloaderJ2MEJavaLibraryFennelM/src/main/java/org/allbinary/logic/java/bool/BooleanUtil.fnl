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
;; package org.allbinary.logic.java.bool
(var BooleanUtil {})
(tset package.loaded "org.allbinary.logic.java.bool.BooleanUtil" BooleanUtil)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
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
(set BooleanUtil.__index BooleanUtil)
(set BooleanUtil.className "BooleanUtil")
(set BooleanUtil.javaClassName "org.allbinary.logic.java.bool.BooleanUtil")
(fn BooleanUtil._init_fields [self]
  (set self.tsUtil (TsUtil.getInstance)))
(fn BooleanUtil.getInstance []
  BooleanUtil.instance_f)
(fn BooleanUtil._jinit [self]
  (BooleanUtil._init_fields self)
  self)
(fn BooleanUtil.new [...]
  (var self (setmetatable {} BooleanUtil))
  (BooleanUtil._jinit self ...)
  self)
(fn BooleanUtil.getFromString [self booleanString]
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (var booleanFactory (BooleanFactory.getInstance))
  (if (stringValidationUtil:isEmpty booleanString)
    (do
      false)
    (do
      (var booleanStringLowerCase (string.lower booleanString))
      (if (rawequal (self.tsUtil:compareTo booleanStringLowerCase booleanFactory.TRUE_STRING) 0)
        (do
          true) (rawequal (self.tsUtil:compareTo booleanStringLowerCase booleanFactory.FALSE_STRING) 0)
        (do
          false)
        (do
          (error ((. (require "java.lang.Exception") "new") "Invalid booleanString - Must be true or false") 0)
          (values))))))
(fn BooleanUtil.isStringBoolean [self booleanString]
  (var booleanFactory (BooleanFactory.getInstance))
  (var booleanStringLowerCase (string.lower booleanString))
  (if (or (rawequal (or (or (and (< booleanStringLowerCase booleanFactory.TRUE_STRING) (- 1)) (and (> booleanStringLowerCase booleanFactory.TRUE_STRING) 1)) 0) 0) (rawequal (or (or (and (< booleanStringLowerCase booleanFactory.FALSE_STRING) (- 1)) (and (> booleanStringLowerCase booleanFactory.FALSE_STRING) 1)) 0) 0))
    (do
      true)
    (do
      false)))
(fn BooleanUtil.toStringFromBooleanArray [self booleanArray]
  (var stringMaker (StringMaker.new))
  (var size (or booleanArray.n (length booleanArray)))
  (for [index 0 (- size 1)]
    (stringMaker:appendboolean (. booleanArray (+ index 1))))
  (tostring stringMaker))
(set BooleanUtil.instance_f (BooleanUtil.new))
BooleanUtil

