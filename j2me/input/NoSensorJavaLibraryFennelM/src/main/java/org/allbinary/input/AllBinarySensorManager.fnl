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
(var AllBinarySensorManager {})
(tset package.loaded "org.allbinary.input.AllBinarySensorManager" AllBinarySensorManager)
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
(var AccelerometerSensorFactory (java_lazy "org.allbinary.input.accelerometer.AccelerometerSensorFactory"))
(var GyroSensorFactory (java_lazy "org.allbinary.input.gyro.GyroSensorFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set AllBinarySensorManager.__index AllBinarySensorManager)
(set AllBinarySensorManager.className "AllBinarySensorManager")
(set AllBinarySensorManager.javaClassName "org.allbinary.input.AllBinarySensorManager")
(fn AllBinarySensorManager._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.ORIENTATION_SENSOR_INPUT "Orientation Sensor Input")
  (set self.ORIENTATION_TYPE "Orientation Type")
  (tset self "list" (BasicArrayListD.new)))
(fn AllBinarySensorManager.getInstance []
  (if (rawequal AllBinarySensorManager.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set AllBinarySensorManager.instance_f (AllBinarySensorManager.new))))
  AllBinarySensorManager.instance_f)
(fn AllBinarySensorManager._jinit [self]
  (AllBinarySensorManager._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (GyroSensorFactory.init)
      (AccelerometerSensorFactory.init)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
  self)
(fn AllBinarySensorManager.new [...]
  (var self (setmetatable {} AllBinarySensorManager))
  (AllBinarySensorManager._jinit self ...)
  self)
(fn AllBinarySensorManager.init [self] nil)
(fn AllBinarySensorManager.getSensorNamesList [self]
  (. self "list"))
(fn AllBinarySensorManager.shutdown [self] nil)
(set AllBinarySensorManager.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
AllBinarySensorManager

