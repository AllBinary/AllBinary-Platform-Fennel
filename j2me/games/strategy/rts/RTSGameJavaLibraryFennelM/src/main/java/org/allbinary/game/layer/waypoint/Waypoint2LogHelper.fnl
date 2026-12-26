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
(var Waypoint2LogHelper {})
(tset package.loaded "org.allbinary.game.layer.waypoint.Waypoint2LogHelper" Waypoint2LogHelper)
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
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var WaypointBehaviorBase (java_lazy "org.allbinary.game.layer.WaypointBehaviorBase"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set Waypoint2LogHelper.__index Waypoint2LogHelper)
(set Waypoint2LogHelper.className "Waypoint2LogHelper")
(set Waypoint2LogHelper.javaClassName "org.allbinary.game.layer.waypoint.Waypoint2LogHelper")
(fn Waypoint2LogHelper._jinit [self]
  self)
(fn Waypoint2LogHelper.new []
  (Waypoint2LogHelper._jinit (setmetatable {} Waypoint2LogHelper)))
(fn Waypoint2LogHelper.getInstance []
  Waypoint2LogHelper.instance_f)
(fn Waypoint2LogHelper.initRange [self associatedAdvancedRTSGameLayer closeRange sensorRange] nil)
(fn Waypoint2LogHelper.processPossibleTarget [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance isShorterThanCurrentTargetDistance isCurrentTargetDestroyed] nil)
(fn Waypoint2LogHelper.processSetTarget [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance] nil)
(fn Waypoint2LogHelper.processPossibleTargetCloser [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance] nil)
(fn Waypoint2LogHelper.setTarget [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance] nil)
(fn Waypoint2LogHelper.setTargetPath [self associatedAdvancedRTSGameLayer] nil)
(fn Waypoint2LogHelper.setTargetPathIgnoreNewPath [self associatedAdvancedRTSGameLayer unitWaypointBehavior2] nil)
(fn Waypoint2LogHelper.processWaypoint [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 targetLayer size] nil)
(fn Waypoint2LogHelper.processWaypointTracked [self associatedAdvancedRTSGameLayer unitWaypointBehavior2] nil)
(fn Waypoint2LogHelper.processWaypointTrackedVisit [self associatedAdvancedRTSGameLayer geographicMapCellPosition] nil)
(fn Waypoint2LogHelper.processWaypointTrackedWithoutProgress [self associatedAdvancedRTSGameLayer reason] nil)
(fn Waypoint2LogHelper.wander [self associatedAdvancedRTSGameLayer] nil)
(fn Waypoint2LogHelper.targetDestroyed [self associatedAdvancedRTSGameLayer] nil)
(fn Waypoint2LogHelper.processTargeting [self associatedAdvancedRTSGameLayer dx dy] nil)
(fn Waypoint2LogHelper.processTargetingNonWayPoint [self associatedAdvancedRTSGameLayer dx dy] nil)
(fn Waypoint2LogHelper.removeWaypoint [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 waypointLayer reason] nil)
(fn Waypoint2LogHelper.removeWaypointList [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 list_jf] nil)
(fn Waypoint2LogHelper.removeWaypointClear [self associatedAdvancedRTSGameLayer] nil)
(fn Waypoint2LogHelper.clearTarget [self associatedAdvancedRTSGameLayer] nil)
(fn Waypoint2LogHelper.addWaypointFromUser [self associatedAdvancedRTSGameLayer advancedRTSGameLayer] nil)
(fn Waypoint2LogHelper.targetMovedSoRetarget [self associatedAdvancedRTSGameLayer] nil)
(set Waypoint2LogHelper.instance_f (Waypoint2LogHelper.new))
Waypoint2LogHelper

