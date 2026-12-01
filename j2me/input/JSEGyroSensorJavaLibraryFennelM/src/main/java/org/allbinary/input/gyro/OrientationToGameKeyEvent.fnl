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
(var OrientationToGameKeyEvent {})
(tset package.loaded "org.allbinary.input.gyro.OrientationToGameKeyEvent" OrientationToGameKeyEvent)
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
(var Orientation (java_lazy "org.allbinary.logic.math.Orientation"))
(var AllBinaryOrientationSensor (java_lazy "org.allbinary.input.gyro.AllBinaryOrientationSensor"))
(var NoGyroSensor (java_lazy "org.allbinary.input.gyro.NoGyroSensor"))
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
(set OrientationToGameKeyEvent.__index OrientationToGameKeyEvent)
(set OrientationToGameKeyEvent.className "OrientationToGameKeyEvent")
(set OrientationToGameKeyEvent.javaClassName "org.allbinary.input.gyro.OrientationToGameKeyEvent")
(fn OrientationToGameKeyEvent._init_fields [self]
  (if (= self.allBinaryGyroSensor nil)
    (do
      (set self.allBinaryGyroSensor nil)))
  (set self.MIN 15))
(fn OrientationToGameKeyEvent._jinit [self]
  (OrientationToGameKeyEvent._init_fields self)
  (if (: (Features.getInstance) "isFeature" (. (SensorFeatureFactory.getInstance) "NO_ORIENTATION"))
    (do
      (set self.allBinaryGyroSensor (NoGyroSensor.new)))
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Such Feature") 0)))
  self)
(fn OrientationToGameKeyEvent.new [...]
  (var self (setmetatable {} OrientationToGameKeyEvent))
  (OrientationToGameKeyEvent._jinit self ...)
  self)
(fn OrientationToGameKeyEvent.setAllBinaryGyroSensor [self allBinaryGyroSensor]
  (set self.allBinaryGyroSensor allBinaryGyroSensor))
(fn OrientationToGameKeyEvent.getAllBinaryGyroSensor [self]
  self.allBinaryGyroSensor)
(fn OrientationToGameKeyEvent.process [self] nil)
(fn OrientationToGameKeyEvent.updateGameKeyEvents [self orientation yaw pitch roll] nil)
OrientationToGameKeyEvent

