;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.game.layer
(var NullVehicleLayer {})
(tset package.loaded "org.allbinary.game.layer.NullVehicleLayer" NullVehicleLayer)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var RotationAnimation (java_lazy "org.allbinary.animation.RotationAnimation"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var BasicDecimal (java_lazy "org.allbinary.logic.math.BasicDecimal"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPositionTracking (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var VehicleLayerInterface (require "org.allbinary.game.layer.VehicleLayerInterface"))
(var VehicleProperties (java_lazy "org.allbinary.game.layer.VehicleProperties"))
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
(set NullVehicleLayer.__index NullVehicleLayer)
(set NullVehicleLayer.className "NullVehicleLayer")
(set NullVehicleLayer.javaClassName "org.allbinary.game.layer.NullVehicleLayer")
(set NullVehicleLayer.java_implements " VehicleLayerInterface ")
(do
  (set NullVehicleLayer.java_interfaces (fn []
      [VehicleLayerInterface])))
(fn NullVehicleLayer._jinit [self]
  self)
(fn NullVehicleLayer.new []
  (NullVehicleLayer._jinit (setmetatable {} NullVehicleLayer)))
(fn NullVehicleLayer.getName [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getGroupInterface [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.setPosition [self x y z]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getHeight [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getWidth [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getHalfHeight [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getHalfWidth [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getXP [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getYP [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getZP [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getX2 [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getY2 [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getZ2 [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.isVisible [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.moveDXYZ [self dx dy dz]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.setVisible [self visible]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.implmentsTickableInterface [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.implmentsCollidableInterface [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.implmentsGameInputInterface [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.implmentsArtificialIntelligenceCompositeInterface [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getType [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getVehicleProperties [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getGameKeyEventList [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getSpeedBasicDecimal [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.isReadyForExplosion [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getRotationAnimationInterface [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.setRotationAnimationInterface [self animationInterface]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.isDestroyed [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.isFinish [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getFinalPosition [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.handleFinish [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getGeographicMapCellPositionTracking [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.getGeographicMapCellHistoryArray [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.setGeographicMapCellHistoryArray [self geographicMapCellHistory]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullVehicleLayer.paint [self graphics] nil)
(fn NullVehicleLayer.paintThreed [self graphics] nil)
(set NullVehicleLayer.NULL_VEHICLE_LAYER (NullVehicleLayer.new))
NullVehicleLayer

