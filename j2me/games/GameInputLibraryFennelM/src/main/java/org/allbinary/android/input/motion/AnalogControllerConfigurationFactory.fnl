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
;; package org.allbinary.android.input.motion
(var AnalogControllerConfigurationFactory {})
(tset package.loaded "org.allbinary.android.input.motion.AnalogControllerConfigurationFactory" AnalogControllerConfigurationFactory)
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
(var AnalogControllerConfigurationEvent (java_lazy "org.allbinary.android.input.motion.event.AnalogControllerConfigurationEvent"))
(var AnalogControllerConfigurationEventHandler (java_lazy "org.allbinary.android.input.motion.event.AnalogControllerConfigurationEventHandler"))
(var ScaleFactorFactory (java_lazy "org.allbinary.logic.math.ScaleFactorFactory"))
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
(set AnalogControllerConfigurationFactory.__index AnalogControllerConfigurationFactory)
(set AnalogControllerConfigurationFactory.className "AnalogControllerConfigurationFactory")
(set AnalogControllerConfigurationFactory.javaClassName "org.allbinary.android.input.motion.AnalogControllerConfigurationFactory")
(fn AnalogControllerConfigurationFactory._init_fields [self]
  (set self.SCALE_FACTOR (. (ScaleFactorFactory.getInstance) "DEFAULT_SCALE_FACTOR"))
  (set self.SCALE_VALUE (. (ScaleFactorFactory.getInstance) "DEFAULT_SCALE_VALUE"))
  (if (= self.available nil)
    (do
      (set self.available false)))
  (set self.analogControllerConfigurationEvent (AnalogControllerConfigurationEvent.new self)))
(fn AnalogControllerConfigurationFactory.getInstance []
  AnalogControllerConfigurationFactory.instance_f)
(fn AnalogControllerConfigurationFactory._jinit [self]
  (AnalogControllerConfigurationFactory._init_fields self)
  self)
(fn AnalogControllerConfigurationFactory.new [...]
  (var self (setmetatable {} AnalogControllerConfigurationFactory))
  (AnalogControllerConfigurationFactory._jinit self ...)
  self)
(fn AnalogControllerConfigurationFactory.isAvailable [self]
  self.available)
(fn AnalogControllerConfigurationFactory.setAvailable [self available]
  (set self.available available)
  (: (AnalogControllerConfigurationEventHandler.getInstance) "fireEvent" self.analogControllerConfigurationEvent)
  (values))
(set AnalogControllerConfigurationFactory.instance_f (AnalogControllerConfigurationFactory.new))
AnalogControllerConfigurationFactory

