;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
(var WaypointBehaviorBase {})
(tset package.loaded "org.allbinary.game.layer.WaypointBehaviorBase" WaypointBehaviorBase)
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
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var WaypointBase (java_lazy "org.allbinary.game.layer.waypoint.WaypointBase"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TickableInterface (java_lazy "org.allbinary.game.tick.TickableInterface"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var BasicArrayListS (java_lazy "org.allbinary.util.BasicArrayListS"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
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
(set WaypointBehaviorBase.__index WaypointBehaviorBase)
(set WaypointBehaviorBase.className "WaypointBehaviorBase")
(set WaypointBehaviorBase.javaClassName "org.allbinary.game.layer.WaypointBehaviorBase")
(set WaypointBehaviorBase.java_implements " TickableInterface ")
(do
  (set WaypointBehaviorBase.java_interfaces (fn []
      [TickableInterface])))
(fn WaypointBehaviorBase._init_fields [self]
  (if (= self.ownedWaypointList_pWaypointBehaviorBase nil)
    (do
      (set self.ownedWaypointList_pWaypointBehaviorBase nil)))
  (set self.waypointOverridesAttacking true)
  (set self.waypoint_pWaypointBehaviorBase WaypointBase.NULL_WAYPOINT_BASE)
  (set self.steeringVisitorList_pWaypointBehaviorBase (BasicArrayListD.new)))
(fn WaypointBehaviorBase._jinit [self]
  (WaypointBehaviorBase._init_fields self)
  (set self.ownedWaypointList_pWaypointBehaviorBase (BasicArrayListS.new 1))
  self)
(fn WaypointBehaviorBase.new [...]
  (var self (setmetatable {} WaypointBehaviorBase))
  (WaypointBehaviorBase._jinit self ...)
  self)
(fn WaypointBehaviorBase.getName [self]
  (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
(fn WaypointBehaviorBase.isRunning [self]
  false)
(fn WaypointBehaviorBase.processTick [self allBinaryLayerManager] nil)
(fn WaypointBehaviorBase.getOwnedWaypointList [self]
  self.ownedWaypointList_pWaypointBehaviorBase)
(fn WaypointBehaviorBase.getWaypoint [self]
  self.waypoint_pWaypointBehaviorBase)
(fn WaypointBehaviorBase.setWaypoint [self waypoint]
  (set self.waypoint_pWaypointBehaviorBase waypoint))
(fn WaypointBehaviorBase.getSteeringVisitorList [self]
  self.steeringVisitorList_pWaypointBehaviorBase)
(fn WaypointBehaviorBase.getMovementLogicAsString [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.isWaypointListEmptyOrOnlyTargets [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.isInSensorRange [self layerInterface targetDistance]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.getCurrentTargetLayerInterface [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.getCurrentTargetingStateString [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.isTrackingWaypoint [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.getCurrentPathGeographicMapCellPosition [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.getCurrentGeographicMapCellHistory [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.isWaypointOverridesAttacking [self]
  self.waypointOverridesAttacking)
(fn WaypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.needToMove [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.setWaypointPathsList [self waypointPathsList]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.getWaypointPathsList [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.setTarget [self layerInterface]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.setTargetWithDistance [self layerInterface anotherTargetDistance]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.clearTarget [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBehaviorBase.updatePathOnTargetMove [self reason] nil)
WaypointBehaviorBase

