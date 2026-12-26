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
(var NullPathFindingLayer {})
(tset package.loaded "org.allbinary.game.layer.NullPathFindingLayer" NullPathFindingLayer)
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
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var Waypoint2LogHelper (java_lazy "org.allbinary.game.layer.waypoint.Waypoint2LogHelper"))
(var WaypointLogHelper (java_lazy "org.allbinary.game.layer.waypoint.WaypointLogHelper"))
(var WaypointRunnableLogHelper (java_lazy "org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper"))
(var TrackingEvent (java_lazy "org.allbinary.game.tracking.TrackingEvent"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var PathFindingLayerInterface (require "org.allbinary.game.layer.PathFindingLayerInterface"))
(var GeographicMapCellPositionAreaBase (java_lazy "org.allbinary.game.layer.GeographicMapCellPositionAreaBase"))
(var RTSLayer2LogHelper (java_lazy "org.allbinary.game.layer.RTSLayer2LogHelper"))
(var SelectionHudPaintable (java_lazy "org.allbinary.game.layer.SelectionHudPaintable"))
(var WaypointBehaviorBase (java_lazy "org.allbinary.game.layer.WaypointBehaviorBase"))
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
(set NullPathFindingLayer.__index NullPathFindingLayer)
(set NullPathFindingLayer.className "NullPathFindingLayer")
(set NullPathFindingLayer.javaClassName "org.allbinary.game.layer.NullPathFindingLayer")
(set NullPathFindingLayer.java_implements " PathFindingLayerInterface ")
(do
  (set NullPathFindingLayer.java_interfaces (fn []
      [PathFindingLayerInterface])))
(fn NullPathFindingLayer._jinit [self]
  self)
(fn NullPathFindingLayer.new []
  (NullPathFindingLayer._jinit (setmetatable {} NullPathFindingLayer)))
(fn NullPathFindingLayer.getName [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getEndGeographicMapCellPositionList [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.shouldHandleStartSameAsEnd [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getGeographicMapCellPositionArea [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getHudPaintable [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.handleCost [self ownerLayer]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getParentLayer [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getRTSLayer2LogHelper [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.setTarget [self targetGameLayer]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.init [self geographicMapCellHistory geographicMapCellPositionBasicArrayList]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getMoveOutOfBuildAreaPath [self geographicMapCellPosition]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.setClosestGeographicMapCellHistory [self pathsList]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.teleportTo [self geographicMapCellPosition]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.setLoad [self resource]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getSurroundingGeographicMapCellPositionList [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.isSelected [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.shouldAddWaypointFromBuilding [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.isShowMoreCaptionStates [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.trackTo [self reason]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.trackToDXY [self dx dy]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.buildingChase [self allbinaryLayer cellPosition]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getTrackingEvent [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.allStop [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.isWaypointListEmptyOrOnlyTargets [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getCurrentGeographicMapCellPosition [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getTopLeftGeographicMapCellPosition [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getCaptionAnimationHelper [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getWaypointBehavior [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getWaypointLogHelper [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getWaypoint2LogHelper [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getWaypointRunnableLogHelper [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getGroupInterface [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.isDestroyed [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullPathFindingLayer.getSourceId [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set NullPathFindingLayer.NULL_PATH_FINDING_LAYER (NullPathFindingLayer.new))
NullPathFindingLayer

