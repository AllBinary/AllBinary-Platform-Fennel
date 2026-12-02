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
;; package org.allbinary.game.layer
(var VehicleLayerInterface {})
(tset package.loaded "org.allbinary.game.layer.VehicleLayerInterface" VehicleLayerInterface)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var RotationAnimation (java_lazy "org.allbinary.animation.RotationAnimation"))
(var LayerInterface (require "org.allbinary.layer.LayerInterface"))
(var BasicDecimal (java_lazy "org.allbinary.logic.math.BasicDecimal"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPositionTracking (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking"))
(var VehiclePropertiesCompositeInterface (require "org.allbinary.game.layer.VehiclePropertiesCompositeInterface"))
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
(set VehicleLayerInterface.__index VehicleLayerInterface)
(set VehicleLayerInterface.className "VehicleLayerInterface")
(set VehicleLayerInterface.javaClassName "org.allbinary.game.layer.VehicleLayerInterface")
(setmetatable VehicleLayerInterface {"__index" LayerInterface})
(do
  (set VehicleLayerInterface.java_interfaces (fn []
      [LayerInterface VehiclePropertiesCompositeInterface])))
(fn VehicleLayerInterface.getGameKeyEventList [self]
  (error "abstract method getGameKeyEventList")
  (values))
(fn VehicleLayerInterface.getSpeedBasicDecimal [self]
  (error "abstract method getSpeedBasicDecimal")
  (values))
(fn VehicleLayerInterface.isReadyForExplosion [self]
  (error "abstract method isReadyForExplosion")
  (values))
(fn VehicleLayerInterface.getRotationAnimationInterface [self]
  (error "abstract method getRotationAnimationInterface")
  (values))
(fn VehicleLayerInterface.setRotationAnimationInterface [self animationInterface]
  (error "abstract method setRotationAnimationInterface")
  (values))
(fn VehicleLayerInterface.isDestroyed [self]
  (error "abstract method isDestroyed")
  (values))
(fn VehicleLayerInterface.isFinish [self]
  (error "abstract method isFinish")
  (values))
(fn VehicleLayerInterface.getFinalPosition [self]
  (error "abstract method getFinalPosition")
  (values))
(fn VehicleLayerInterface.handleFinish [self]
  (error "abstract method handleFinish")
  (values))
(fn VehicleLayerInterface.getGeographicMapCellPositionTracking [self]
  (error "abstract method getGeographicMapCellPositionTracking")
  (values))
(fn VehicleLayerInterface.getGeographicMapCellHistoryArray [self]
  (error "abstract method getGeographicMapCellHistoryArray")
  (values))
(fn VehicleLayerInterface.setGeographicMapCellHistoryArray [self geographicMapCellHistory]
  (error "abstract method setGeographicMapCellHistoryArray")
  (values))
VehicleLayerInterface

