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
;; package org.allbinary.game.layer.waypoint
(var WaypointLayerInterface {})
(tset package.loaded "org.allbinary.game.layer.waypoint.WaypointLayerInterface" WaypointLayerInterface)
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
(var CaptionAnimationHelperBase (java_lazy "org.allbinary.animation.caption.CaptionAnimationHelperBase"))
(var WaypointBehaviorBase (java_lazy "org.allbinary.game.layer.WaypointBehaviorBase"))
(var TrackingEvent (java_lazy "org.allbinary.game.tracking.TrackingEvent"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Waypoint2LogHelper (java_lazy "org.allbinary.game.layer.waypoint.Waypoint2LogHelper"))
(var WaypointLogHelper (java_lazy "org.allbinary.game.layer.waypoint.WaypointLogHelper"))
(var WaypointRunnableLogHelper (java_lazy "org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper"))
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
(set WaypointLayerInterface.__index WaypointLayerInterface)
(set WaypointLayerInterface.className "WaypointLayerInterface")
(set WaypointLayerInterface.javaClassName "org.allbinary.game.layer.waypoint.WaypointLayerInterface")
(fn WaypointLayerInterface.init [self geographicMapCellHistory geographicMapCellPositionBasicArrayList]
  (error "abstract method init")
  (values))
(fn WaypointLayerInterface.getMoveOutOfBuildAreaPath [self geographicMapCellPosition]
  (error "abstract method getMoveOutOfBuildAreaPath")
  (values))
(fn WaypointLayerInterface.setClosestGeographicMapCellHistory [self pathsList]
  (error "abstract method setClosestGeographicMapCellHistory")
  (values))
(fn WaypointLayerInterface.teleportTo [self geographicMapCellPosition]
  (error "abstract method teleportTo")
  (values))
(fn WaypointLayerInterface.setLoad [self resource]
  (error "abstract method setLoad")
  (values))
(fn WaypointLayerInterface.getSurroundingGeographicMapCellPositionList [self]
  (error "abstract method getSurroundingGeographicMapCellPositionList")
  (values))
(fn WaypointLayerInterface.isSelected [self]
  (error "abstract method isSelected")
  (values))
(fn WaypointLayerInterface.shouldAddWaypointFromBuilding [self]
  (error "abstract method shouldAddWaypointFromBuilding")
  (values))
(fn WaypointLayerInterface.isShowMoreCaptionStates [self]
  (error "abstract method isShowMoreCaptionStates")
  (values))
(fn WaypointLayerInterface.trackTo [self reason]
  (error "abstract method trackTo")
  (values))
(fn WaypointLayerInterface.trackToDXY [self dx dy]
  (error "abstract method trackToDXY")
  (values))
(fn WaypointLayerInterface.buildingChase [self allbinaryLayer cellPosition]
  (error "abstract method buildingChase")
  (values))
(fn WaypointLayerInterface.getTrackingEvent [self]
  (error "abstract method getTrackingEvent")
  (values))
(fn WaypointLayerInterface.allStop [self]
  (error "abstract method allStop")
  (values))
(fn WaypointLayerInterface.isWaypointListEmptyOrOnlyTargets [self]
  (error "abstract method isWaypointListEmptyOrOnlyTargets")
  (values))
(fn WaypointLayerInterface.getCurrentGeographicMapCellPosition [self]
  (error "abstract method getCurrentGeographicMapCellPosition")
  (values))
(fn WaypointLayerInterface.getTopLeftGeographicMapCellPosition [self]
  (error "abstract method getTopLeftGeographicMapCellPosition")
  (values))
(fn WaypointLayerInterface.getCaptionAnimationHelper [self]
  (error "abstract method getCaptionAnimationHelper")
  (values))
(fn WaypointLayerInterface.getWaypointBehavior [self]
  (error "abstract method getWaypointBehavior")
  (values))
(fn WaypointLayerInterface.getWaypointLogHelper [self]
  (error "abstract method getWaypointLogHelper")
  (values))
(fn WaypointLayerInterface.getWaypoint2LogHelper [self]
  (error "abstract method getWaypoint2LogHelper")
  (values))
(fn WaypointLayerInterface.getWaypointRunnableLogHelper [self]
  (error "abstract method getWaypointRunnableLogHelper")
  (values))
WaypointLayerInterface

