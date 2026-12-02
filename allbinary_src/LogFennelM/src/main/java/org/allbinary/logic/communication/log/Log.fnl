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
;; package org.allbinary.logic.communication.log
(var Log {})
(tset package.loaded "org.allbinary.logic.communication.log.Log" Log)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogFormatUtil (java_lazy "org.allbinary.logic.communication.log.LogFormatUtil"))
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
(set Log.__index Log)
(set Log.className "Log")
(set Log.javaClassName "org.allbinary.logic.communication.log.Log")
(fn Log._init_fields [self]
  (set self.logFormatUtil (LogFormatUtil.getInstance))
  (if (= self.specialMessage nil)
    (do
      (set self.specialMessage nil)))
  (if (= self.anyType nil)
    (do
      (set self.anyType nil)))
  (if (= self.functionName nil)
    (do
      (set self.functionName nil)))
  (if (= self.exception nil)
    (do
      (set self.exception nil))))
(fn Log._jinit [self specialMessage anyType functionName exception]
  (Log._init_fields self)
  (set self.specialMessage specialMessage)
  (set self.anyType anyType)
  (set self.functionName functionName)
  (set self.exception exception)
  self)
(fn Log.new [...]
  (var self (setmetatable {} Log))
  (Log._jinit self ...)
  self)
(fn Log.getSpecialMessage [self]
  self.specialMessage)
(fn Log.getObject [self]
  self.anyType)
(fn Log.getFunctionName [self]
  self.functionName)
(fn Log.getThrowable [self]
  self.exception)
(fn Log.toString [self]
  (var className (. (CommonStrings.getInstance) "EMPTY"))
  (var clazz (getmetatable self.anyType))
  (if (not (rawequal (or clazz.javaClassName clazz.className) nil))
    (do
      (set className (or clazz.javaClassName clazz.className))))
  (self.logFormatUtil:get className self.functionName self.specialMessage self.exception))
(do
  (set Log.__tostring (fn [self]
      (self:toString))))
Log

