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

