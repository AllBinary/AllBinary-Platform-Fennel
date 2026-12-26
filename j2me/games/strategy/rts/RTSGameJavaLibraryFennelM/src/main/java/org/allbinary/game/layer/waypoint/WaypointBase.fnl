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
(var WaypointBase {})
(tset package.loaded "org.allbinary.game.layer.waypoint.WaypointBase" WaypointBase)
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
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventListenerInterface (java_lazy "org.allbinary.logic.util.event.EventListenerInterface"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var NoSound (java_lazy "org.allbinary.media.audio.NoSound"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var MultipassState (java_lazy "org.allbinary.media.graphics.geography.pathfinding.MultipassState"))
(var PathFindingInfo (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set WaypointBase.__index WaypointBase)
(set WaypointBase.className "WaypointBase")
(set WaypointBase.javaClassName "org.allbinary.game.layer.waypoint.WaypointBase")
(set WaypointBase.java_implements " EventListenerInterface ")
(do
  (set WaypointBase.java_interfaces (fn []
      [EventListenerInterface])))
(fn WaypointBase._init_fields [self]
  (set self.connectedWaypointList_pWaypointBase (BasicArrayListD.new))
  (if (= self.sound_pWaypointBase nil)
    (do
      (set self.sound_pWaypointBase nil)))
  (set self.allBinaryGameLayerManagerP (AllBinaryGameLayerManager.getNullInstance)))
(fn WaypointBase._jinit [self sound]
  (WaypointBase._init_fields self)
  (set self.sound_pWaypointBase sound)
  self)
(fn WaypointBase.new [...]
  (var self (setmetatable {} WaypointBase))
  (WaypointBase._jinit self ...)
  self)
(fn WaypointBase.getSound [self]
  self.sound_pWaypointBase)
(fn WaypointBase.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  (set self.allBinaryGameLayerManagerP allBinaryGameLayerManager))
(fn WaypointBase.getConnectedWaypointList [self]
  self.connectedWaypointList_pWaypointBase)
(fn WaypointBase.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(fn WaypointBase.getPathFindingInfo [self geographicMapCellPosition]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBase.getPathsList [self geographicMapCellPosition pathFindingInfo multipassState]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBase.getPathsListRunnable [self geographicMapCellPosition]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBase.getPathsListFromCacheOnly [self geographicMapCellPosition]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn WaypointBase.visit [self unitLayer] nil)
(fn WaypointBase.reset [self] nil)
(fn WaypointBase.getType [self]
  0)
(set WaypointBase.NULL_WAYPOINT_BASE (WaypointBase.new (NoSound.getInstance)))
WaypointBase

