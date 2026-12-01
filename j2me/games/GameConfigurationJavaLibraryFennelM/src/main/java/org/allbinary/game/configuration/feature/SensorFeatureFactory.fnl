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
;; package org.allbinary.game.configuration.feature
(var SensorFeatureFactory {})
(tset package.loaded "org.allbinary.game.configuration.feature.SensorFeatureFactory" SensorFeatureFactory)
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
(var SensorFeature (java_lazy "org.allbinary.game.configuration.feature.SensorFeature"))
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
(set SensorFeatureFactory.__index SensorFeatureFactory)
(set SensorFeatureFactory.className "SensorFeatureFactory")
(set SensorFeatureFactory.javaClassName "org.allbinary.game.configuration.feature.SensorFeatureFactory")
(fn SensorFeatureFactory._init_fields [self]
  (set self.NO_ORIENTATION (SensorFeature.new "No Orientation"))
  (set self.ORIENTATION_SENSORS (SensorFeature.new "Orientation Sensors"))
  (set self.SIMULATED_ORIENTATION_SENSORS (SensorFeature.new "Simulated Orientation Sensors"))
  (set self.YAW (SensorFeature.new "Yaw"))
  (set self.YAW_MINUS_RIGHT_PLUS_LEFT (SensorFeature.new "Yaw -Right +Left"))
  (set self.YAW_MINUS_LEFT_PLUS_RIGHT (SensorFeature.new "Yaw -Left +Right "))
  (set self.PITCH (SensorFeature.new "Pitch"))
  (set self.ROLL (SensorFeature.new "Roll")))
(fn SensorFeatureFactory.getInstance []
  SensorFeatureFactory.instance_f)
(fn SensorFeatureFactory._jinit [self]
  (SensorFeatureFactory._init_fields self)
  self)
(fn SensorFeatureFactory.new [...]
  (var self (setmetatable {} SensorFeatureFactory))
  (SensorFeatureFactory._jinit self ...)
  self)
(set SensorFeatureFactory.instance_f (SensorFeatureFactory.new))
SensorFeatureFactory

