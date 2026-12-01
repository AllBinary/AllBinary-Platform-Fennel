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
;; package org.allbinary.input.gyro
(var SensorGameUpdateProcessor {})
(tset package.loaded "org.allbinary.input.gyro.SensorGameUpdateProcessor" SensorGameUpdateProcessor)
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
(var NoCompleteMotionGestureInputEventListener (java_lazy "org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener"))
(var AllBinarySensor (java_lazy "org.allbinary.input.AllBinarySensor"))
(var NoAllBinarySensor (java_lazy "org.allbinary.input.NoAllBinarySensor"))
(var AccelerometerSensorFactory (java_lazy "org.allbinary.input.accelerometer.AccelerometerSensorFactory"))
(var GyroSensorFactory (java_lazy "org.allbinary.input.gyro.GyroSensorFactory"))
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
(set SensorGameUpdateProcessor.__index SensorGameUpdateProcessor)
(set SensorGameUpdateProcessor.className "SensorGameUpdateProcessor")
(set SensorGameUpdateProcessor.javaClassName "org.allbinary.input.gyro.SensorGameUpdateProcessor")
(fn SensorGameUpdateProcessor._init_fields [self]
  (if (= self.inputSensor nil)
    (do
      (set self.inputSensor nil))))
(fn SensorGameUpdateProcessor._jinit [self]
  (SensorGameUpdateProcessor._init_fields self)
  self)
(fn SensorGameUpdateProcessor.new []
  (SensorGameUpdateProcessor._jinit (setmetatable {} SensorGameUpdateProcessor)))
(fn SensorGameUpdateProcessor.setInputSensor [self inputSensor]
  (set self.inputSensor inputSensor))
(fn SensorGameUpdateProcessor.getInputSensor [self]
  self.inputSensor)
(fn SensorGameUpdateProcessor.process [self anyType] nil)
(fn SensorGameUpdateProcessor.sendNotifications [self anyType] nil)
(fn SensorGameUpdateProcessor.isAnySensor [self]
  (if (rawequal self.inputSensor (NoAllBinarySensor.getInstance))
    (do
      false)
    (do
      true)))
(fn SensorGameUpdateProcessor.setNoSensors [self]
  (: (GyroSensorFactory.getInstance) "setCompleteMotionGestureInputEventListener" (NoCompleteMotionGestureInputEventListener.getInstance))
  (: (AccelerometerSensorFactory.getInstance) "setCompleteMotionGestureInputEventListener" (NoCompleteMotionGestureInputEventListener.getInstance))
  (self:setInputSensor (NoAllBinarySensor.getInstance))
  (values))
SensorGameUpdateProcessor

