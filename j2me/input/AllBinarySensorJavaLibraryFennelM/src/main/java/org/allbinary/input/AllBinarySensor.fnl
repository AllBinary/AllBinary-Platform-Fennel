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
;; package org.allbinary.input
(var AllBinarySensor {})
(tset package.loaded "org.allbinary.input.AllBinarySensor" AllBinarySensor)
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
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AllBinarySensorListener (require "org.allbinary.input.AllBinarySensorListener"))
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
(set AllBinarySensor.__index AllBinarySensor)
(set AllBinarySensor.className "AllBinarySensor")
(set AllBinarySensor.javaClassName "org.allbinary.input.AllBinarySensor")
(set AllBinarySensor.java_implements " AllBinarySensorListener ")
(do
  (set AllBinarySensor.java_interfaces (fn []
      [AllBinarySensorListener])))
(fn AllBinarySensor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn AllBinarySensor._jinit [self]
  (AllBinarySensor._init_fields self)
  self)
(fn AllBinarySensor.new [...]
  (var self (setmetatable {} AllBinarySensor))
  (AllBinarySensor._jinit self ...)
  self)
(fn AllBinarySensor.init [self] nil)
(fn AllBinarySensor.update [self] nil)
(fn AllBinarySensor.setMax [max]
  (set AllBinarySensor.max max))
(fn AllBinarySensor.getMax []
  AllBinarySensor.max)
(fn AllBinarySensor.getId [self]
  (AllBinarySensor.getMax))
(fn AllBinarySensor.shutdown [self]
  (self.logUtil:putF self.commonStrings.START self "shutdown")
  (values))
(fn AllBinarySensor.onSensorChange [self]
  (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
  (values))
(set AllBinarySensor.NULL_ALLBINARY_SENSOR (AllBinarySensor.new))
(set AllBinarySensor.max 100)
AllBinarySensor

