;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var PathFindingLayerInterface {})
(tset package.loaded "org.allbinary.game.layer.PathFindingLayerInterface" PathFindingLayerInterface)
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
(var DestroyableInterface (require "org.allbinary.game.combat.destroy.DestroyableInterface"))
(var GroupInterfaceCompositeInterface (require "org.allbinary.game.identification.GroupInterfaceCompositeInterface"))
(var GameKeyEventSourceInterface (require "org.allbinary.game.input.GameKeyEventSourceInterface"))
(var WaypointLayerInterface (require "org.allbinary.game.layer.waypoint.WaypointLayerInterface"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var GeographicMapCellPositionAreaBase (java_lazy "org.allbinary.game.layer.GeographicMapCellPositionAreaBase"))
(var RTSLayer2LogHelper (java_lazy "org.allbinary.game.layer.RTSLayer2LogHelper"))
(var SelectionHudPaintable (java_lazy "org.allbinary.game.layer.SelectionHudPaintable"))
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
(set PathFindingLayerInterface.__index PathFindingLayerInterface)
(set PathFindingLayerInterface.className "PathFindingLayerInterface")
(set PathFindingLayerInterface.javaClassName "org.allbinary.game.layer.PathFindingLayerInterface")
(setmetatable PathFindingLayerInterface {"__index" WaypointLayerInterface})
(do
  (set PathFindingLayerInterface.java_interfaces (fn []
      [WaypointLayerInterface GameKeyEventSourceInterface GroupInterfaceCompositeInterface DestroyableInterface])))
(fn PathFindingLayerInterface.getEndGeographicMapCellPositionList [self]
  (error "abstract method getEndGeographicMapCellPositionList")
  (values))
(fn PathFindingLayerInterface.shouldHandleStartSameAsEnd [self]
  (error "abstract method shouldHandleStartSameAsEnd")
  (values))
(fn PathFindingLayerInterface.getGeographicMapCellPositionArea [self]
  (error "abstract method getGeographicMapCellPositionArea")
  (values))
(fn PathFindingLayerInterface.getHudPaintable [self]
  (error "abstract method getHudPaintable")
  (values))
(fn PathFindingLayerInterface.handleCost [self ownerLayer]
  (error "abstract method handleCost")
  (values))
(fn PathFindingLayerInterface.getParentLayer [self]
  (error "abstract method getParentLayer")
  (values))
(fn PathFindingLayerInterface.getRTSLayer2LogHelper [self]
  (error "abstract method getRTSLayer2LogHelper")
  (values))
(fn PathFindingLayerInterface.setTarget [self targetGameLayer]
  (error "abstract method setTarget")
  (values))
PathFindingLayerInterface

