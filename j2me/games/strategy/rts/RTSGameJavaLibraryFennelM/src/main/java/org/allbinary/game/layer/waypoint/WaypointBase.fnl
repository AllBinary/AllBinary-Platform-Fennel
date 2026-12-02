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
(set WaypointBase.__index WaypointBase)
(set WaypointBase.className "WaypointBase")
(set WaypointBase.javaClassName "org.allbinary.game.layer.waypoint.WaypointBase")
(set WaypointBase.java_implements " EventListenerInterface ")
(do
  (set WaypointBase.java_interfaces (fn []
      [EventListenerInterface])))
(fn WaypointBase._init_fields [self]
  (set self.connectedWaypointList (BasicArrayListD.new))
  (if (= self.sound nil)
    (do
      (set self.sound nil)))
  (set self.allBinaryGameLayerManagerP (AllBinaryGameLayerManager.getNullInstance)))
(fn WaypointBase._jinit [self sound]
  (WaypointBase._init_fields self)
  (set self.sound sound)
  self)
(fn WaypointBase.new [...]
  (var self (setmetatable {} WaypointBase))
  (WaypointBase._jinit self ...)
  self)
(fn WaypointBase.getSound [self]
  self.sound)
(fn WaypointBase.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  (set self.allBinaryGameLayerManagerP allBinaryGameLayerManager))
(fn WaypointBase.getConnectedWaypointList [self]
  self.connectedWaypointList)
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

