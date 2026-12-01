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
;; package org.allbinary.input.accelerometer
(var AccelerometerSensorFactory {})
(tset package.loaded "org.allbinary.input.accelerometer.AccelerometerSensorFactory" AccelerometerSensorFactory)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var SensorFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.SensorFeatureFactory"))
(var AllBinaryOrientationSensor (java_lazy "org.allbinary.input.gyro.AllBinaryOrientationSensor"))
(var NoAccelerometerSensor (java_lazy "org.allbinary.input.accelerometer.NoAccelerometerSensor"))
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
(set AccelerometerSensorFactory.__index AccelerometerSensorFactory)
(set AccelerometerSensorFactory.className "AccelerometerSensorFactory")
(set AccelerometerSensorFactory.javaClassName "org.allbinary.input.accelerometer.AccelerometerSensorFactory")
(fn AccelerometerSensorFactory._jinit [self]
  self)
(fn AccelerometerSensorFactory.new []
  (AccelerometerSensorFactory._jinit (setmetatable {} AccelerometerSensorFactory)))
(fn AccelerometerSensorFactory.init []
  (var features (Features.getInstance))
  (var sensorFeatureFactory (SensorFeatureFactory.getInstance))
  (if (features:isFeature sensorFeatureFactory.ORIENTATION_SENSORS)
    (do
      (error ((. (require "java.lang.Exception") "new") "No Orientation Sensors") 0)) (features:isFeature sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)
    (do
      (error ((. (require "java.lang.Exception") "new") "No Simulation Sensors") 0)) (features:isFeature sensorFeatureFactory.NO_ORIENTATION)
    (do
      (set AccelerometerSensorFactory.allBinaryAccelerometerSensor (NoAccelerometerSensor.new)))
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Such SensorFeature") 0))))
(fn AccelerometerSensorFactory.getInstance []
  AccelerometerSensorFactory.allBinaryAccelerometerSensor)
(set AccelerometerSensorFactory.allBinaryAccelerometerSensor AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR)
AccelerometerSensorFactory

