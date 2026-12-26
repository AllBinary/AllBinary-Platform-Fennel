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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set SensorGameUpdateProcessor.__index SensorGameUpdateProcessor)
(set SensorGameUpdateProcessor.className "SensorGameUpdateProcessor")
(set SensorGameUpdateProcessor.javaClassName "org.allbinary.input.gyro.SensorGameUpdateProcessor")
(fn SensorGameUpdateProcessor._init_fields [self]
  (if (= self.inputSensor_pSensorGameUpdateProcessor nil)
    (do
      (set self.inputSensor_pSensorGameUpdateProcessor nil))))
(fn SensorGameUpdateProcessor._jinit [self]
  (SensorGameUpdateProcessor._init_fields self)
  self)
(fn SensorGameUpdateProcessor.new []
  (SensorGameUpdateProcessor._jinit (setmetatable {} SensorGameUpdateProcessor)))
(fn SensorGameUpdateProcessor.setInputSensor [self inputSensor]
  (set self.inputSensor_pSensorGameUpdateProcessor inputSensor))
(fn SensorGameUpdateProcessor.getInputSensor [self]
  self.inputSensor_pSensorGameUpdateProcessor)
(fn SensorGameUpdateProcessor.process [self anyType] nil)
(fn SensorGameUpdateProcessor.sendNotifications [self anyType] nil)
(fn SensorGameUpdateProcessor.isAnySensor [self]
  (if (rawequal self.inputSensor_pSensorGameUpdateProcessor (NoAllBinarySensor.getInstance))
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

