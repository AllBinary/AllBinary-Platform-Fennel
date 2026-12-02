;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MultipassNoCacheWaypoint {})
(tset package.loaded "org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint" MultipassNoCacheWaypoint)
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
(var RTSLayerEvent (java_lazy "org.allbinary.game.layer.RTSLayerEvent"))
(var BuildingEventListenerInterface (java_lazy "org.allbinary.game.layer.building.event.BuildingEventListenerInterface"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var UnitWaypointBehavior (java_lazy "org.allbinary.game.layer.unit.UnitWaypointBehavior"))
(var PathFindingInfoFactory (java_lazy "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var CustomMapGenerator (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator"))
(var RaceTrackGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap"))
(var MultipassState (java_lazy "org.allbinary.media.graphics.geography.pathfinding.MultipassState"))
(var PathFindingInfo (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo"))
(var PathGenerator (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathGenerator"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var WaypointBase (require "org.allbinary.game.layer.waypoint.WaypointBase"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
    (do
    (. class name))))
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
(set MultipassNoCacheWaypoint.__index MultipassNoCacheWaypoint)
(set MultipassNoCacheWaypoint.className "MultipassNoCacheWaypoint")
(set MultipassNoCacheWaypoint.javaClassName "org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint")
(setmetatable MultipassNoCacheWaypoint {"__index" WaypointBase})
(set MultipassNoCacheWaypoint.java_implements " BuildingEventListenerInterface ")
(do
  (set MultipassNoCacheWaypoint.java_interfaces (fn []
      [BuildingEventListenerInterface])))
(fn MultipassNoCacheWaypoint._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.ownerLayer nil)
    (do
      (set self.ownerLayer nil))))
(fn MultipassNoCacheWaypoint._jinit [self ownerLayer sound]
  (java_super_init WaypointBase self sound)
  (MultipassNoCacheWaypoint._init_fields self)
  (set self.ownerLayer ownerLayer)
  self)
(fn MultipassNoCacheWaypoint.new [...]
  (var self (setmetatable {} MultipassNoCacheWaypoint))
  (MultipassNoCacheWaypoint._jinit self ...)
  self)
(fn MultipassNoCacheWaypoint.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  ((java_super WaypointBase "setAllBinaryGameLayerManager" 1) self allBinaryGameLayerManager)
  (values))
(do
  (java_overload MultipassNoCacheWaypoint "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))))))
(fn MultipassNoCacheWaypoint.releaseCachedPaths [self] nil)
(java_overload MultipassNoCacheWaypoint "releaseCachedPaths" 0)
(fn MultipassNoCacheWaypoint.getPathFindingInfo [self geographicMapCellPosition]
  (var jf_ret_35 false)
  (var jf_val_35 nil)
  (var startGeographicMapCellPosition geographicMapCellPosition)
  (var endGeographicMapCellPosition (self:getEndGeographicMapCellPosition startGeographicMapCellPosition))
  (if (rawequal endGeographicMapCellPosition nil)
    (do
      PathFindingInfo.NULL_PATH_FINDING_INFO)
    (do
      (if (rawequal startGeographicMapCellPosition endGeographicMapCellPosition)
        (do
          (if (self.ownerLayer:shouldHandleStartSameAsEnd)
            (do
              (set jf_ret_35 true) (set jf_val_35 PathFindingInfo.NULL_PATH_FINDING_INFO))
            (do
              (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Start should not be End: ") ((. (require "allbinary_java") "to_string") endGeographicMapCellPosition))) 0)))))
      (if jf_ret_35 jf_val_35
        (do
        (var geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
        (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
        (var raceTrackGeographicMap geographicMapInterface)
        (var raceTrackGeographicMapCellTypeFactory (raceTrackGeographicMap:getGeographicMapCellTypeFactory))
        (var customMapGenerator (raceTrackGeographicMap:getCustomMapGenerator))
        (customMapGenerator:copyMapIntoCustomMap)
        (var customMapArray (customMapGenerator:getCustomMapArray))
        (tset (. customMapArray (+ (startGeographicMapCellPosition:getRow) 1)) (+ (startGeographicMapCellPosition:getColumn) 1) (raceTrackGeographicMapCellTypeFactory:getStartType))
        (tset (. customMapArray (+ (endGeographicMapCellPosition:getRow) 1)) (+ (endGeographicMapCellPosition:getColumn) 1) (raceTrackGeographicMapCellTypeFactory:getEndType))
        (var pathFindingInfo (: (PathFindingInfoFactory.getInstance) "getInstancePathFindingInfo" raceTrackGeographicMap customMapArray))
        pathFindingInfo)))))
(do
  (java_overload MultipassNoCacheWaypoint "getPathFindingInfo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))))))
(fn MultipassNoCacheWaypoint.getPathsList [self geographicMapCellPosition pathFindingInfo multipassState]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal pathFindingInfo nil)
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "pathFindingInfo: ") ((. (require "allbinary_java") "to_string") pathFindingInfo)) self "getPathsList")
          (do
            (values "__jreturn" (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))))
        (do
          (var geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
          (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
          (var list_jf (: (PathGenerator.getInstance) "createN" geographicMapInterface pathFindingInfo 2 multipassState))
          (if (and (not (rawequal list_jf nil)) (not (rawequal list_jf (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))))
            (do
              (if (< (list_jf:size) 1)
                (do
                  (error ((. (require "java.lang.Exception") "new") "Path may have been cleared by clearing caching") 0)))
              (do
                (values "__jreturn" list_jf)))
            (do
              (do
                (values "__jreturn" (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self "getPathsList" e)
      (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload MultipassNoCacheWaypoint "getPathsList" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))) (or (= java_a2 nil) (java_is java_a2 "PathFindingInfo"))) (or (= java_a3 nil) (java_is java_a3 "MultipassState"))))))
(fn MultipassNoCacheWaypoint.getEndGeographicMapCellPosition [self startGeographicMapCellPosition]
  (var endList (self.ownerLayer:getEndGeographicMapCellPositionList))
  (var endGeographicMapCellPosition (: (BasicArrayListUtil.getInstance) "getRandom" endList))
  (if (rawequal startGeographicMapCellPosition endGeographicMapCellPosition)
    (do
      (var jf_brk_43 false)
      (for [index (- (endList:size) 1) 0 (- 1) &until jf_brk_43]
        (set endGeographicMapCellPosition (endList:get index))
        (if (not (rawequal startGeographicMapCellPosition endGeographicMapCellPosition))
          (do
            (set jf_brk_43 true))))))
  endGeographicMapCellPosition)
(do
  (java_overload MultipassNoCacheWaypoint "getEndGeographicMapCellPosition" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))))))
(fn MultipassNoCacheWaypoint.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload MultipassNoCacheWaypoint "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn MultipassNoCacheWaypoint.onBuildingEvent [self event] nil)
(do
  (java_overload MultipassNoCacheWaypoint "onBuildingEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayerEvent"))))))
(fn MultipassNoCacheWaypoint.reset [self]
  (: (self:getConnectedWaypointList) "clear")
  (values))
(java_overload MultipassNoCacheWaypoint "reset" 0)
(fn MultipassNoCacheWaypoint.visit [self unitLayer]
  (if (not (rawequal (. (unitLayer:getGroupInterface) 1) (. (self.ownerLayer:getGroupInterface) 1)))
    (do
      (values))
    (do
      (var size (: (self:getConnectedWaypointList) "size"))
      (if (> size 0)
        (do
          (var unitWaypointBehavior (unitLayer:getWaypointBehavior))
          (var jf_brk_54 false)
          (while (and (not jf_brk_54) (> (: (self:getConnectedWaypointList) "size") 0))
            (var rtsLayer (: (self:getConnectedWaypointList) "get" 0))
            (if (rtsLayer:isDestroyed)
              (do
                (: (self:getConnectedWaypointList) "remove" rtsLayer))
              (do
                (unitLayer:handleCost self.ownerLayer)
                (unitWaypointBehavior:insertWaypoint 0 rtsLayer)
                (set jf_brk_54 true)))))))))
(do
  (java_overload MultipassNoCacheWaypoint "visit" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
MultipassNoCacheWaypoint

