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
(var Waypoint {})
(tset package.loaded "org.allbinary.game.layer.waypoint.Waypoint" Waypoint)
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
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var RTSLayerEvent (java_lazy "org.allbinary.game.layer.RTSLayerEvent"))
(var BuildingEventListenerInterface (java_lazy "org.allbinary.game.layer.building.event.BuildingEventListenerInterface"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var UnitWaypointBehavior (java_lazy "org.allbinary.game.layer.unit.UnitWaypointBehavior"))
(var PathFindingInfoFactory (java_lazy "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var CustomMapGenerator (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator"))
(var RaceTrackGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap"))
(var BasicGeographicMapExtractedPathsCacheFactory (java_lazy "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory"))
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_25) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_25 true) (set jf_val_25 method)))
    (when (not jf_ret_25)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_25 true) (set jf_val_25 method)))
      (when (not jf_ret_25)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_25 jf_val_25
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
(set Waypoint.__index Waypoint)
(set Waypoint.className "Waypoint")
(set Waypoint.javaClassName "org.allbinary.game.layer.waypoint.Waypoint")
(setmetatable Waypoint {"__index" WaypointBase})
(set Waypoint.java_implements " BuildingEventListenerInterface ")
(do
  (set Waypoint.java_interfaces (fn []
      [BuildingEventListenerInterface])))
(fn Waypoint._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicArrayListUtil (BasicArrayListUtil.getInstance))
  (if (= self.ownerLayer nil)
    (do
      (set self.ownerLayer nil)))
  (set self.endList (self.basicArrayListUtil:getImmutableInstance))
  (set self.paths self.basicArrayListUtil.NULL_ARRAY_OF_ARRAY))
(fn Waypoint._jinit [self ownerLayer sound]
  (java_super_init WaypointBase self sound)
  (Waypoint._init_fields self)
  (set self.ownerLayer ownerLayer)
  self)
(fn Waypoint.new [...]
  (var self (setmetatable {} Waypoint))
  (Waypoint._jinit self ...)
  self)
(fn Waypoint.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  ((java_super WaypointBase "setAllBinaryGameLayerManager" 1) self allBinaryGameLayerManager)
  (var geographicMapCompositeInterface allBinaryGameLayerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (var tiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (if (not (rawequal self.paths self.basicArrayListUtil.NULL_ARRAY_OF_ARRAY))
    (do
      (error ((. (require "java.lang.RuntimeException") "new")) 0)))
  (set self.endList (self.ownerLayer:getEndGeographicMapCellPositionList))
  (set self.paths (java_new_array nil (tiledLayer:getColumns) (tiledLayer:getRows)))
  (self:clearPaths)
  (values))
(do
  (java_overload Waypoint "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))))))
(fn Waypoint.releaseCachedPaths [self]
  (do
    (var columnIndex (or self.paths.n (length self.paths)))
    (while (>= ((fn []
      (set columnIndex (- columnIndex 1))
      columnIndex)) 0)
      (do
        (var rowIndex (or self.paths.n (length self.paths)))
        (while (>= ((fn []
      (set rowIndex (- rowIndex 1))
      rowIndex)) 0)
          (var pathsList (. (. self.paths (+ columnIndex 1)) (+ rowIndex 1)))
          (if (not (rawequal pathsList (self.basicArrayListUtil:getImmutableInstance)))
            (do
              (: (BasicGeographicMapExtractedPathsCacheFactory.getInstance) "release" pathsList))))))))
(java_overload Waypoint "releaseCachedPaths" 0)
(fn Waypoint.getPathsListFromCacheOnly [self geographicMapCellPosition]
  (. (. self.paths (+ (geographicMapCellPosition:getColumn) 1)) (+ (geographicMapCellPosition:getRow) 1)))
(do
  (java_overload Waypoint "getPathsListFromCacheOnly" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))))))
(fn Waypoint.getPathsListRunnable [self geographicMapCellPosition]
  (var pathsList (. (. self.paths (+ (geographicMapCellPosition:getColumn) 1)) (+ (geographicMapCellPosition:getRow) 1)))
  (if (rawequal pathsList (self.basicArrayListUtil:getImmutableInstance))
    (do
      (set pathsList (self:createPaths geographicMapCellPosition))
      (tset (. self.paths (+ (geographicMapCellPosition:getColumn) 1)) (+ (geographicMapCellPosition:getRow) 1) pathsList)))
  pathsList)
(do
  (java_overload Waypoint "getPathsListRunnable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))))))
(fn Waypoint.getEndGeographicMapCellPosition [self startGeographicMapCellPosition]
  (var endGeographicMapCellPosition (self.basicArrayListUtil:getRandom self.endList))
  (if (rawequal startGeographicMapCellPosition endGeographicMapCellPosition)
    (do
      (var jf_brk_49 false)
      (for [index (- (self.endList:size) 1) 0 (- 1) &until jf_brk_49]
        (set endGeographicMapCellPosition (self.endList:get index))
        (if (not (rawequal startGeographicMapCellPosition endGeographicMapCellPosition))
          (do
            (set jf_brk_49 true))))))
  endGeographicMapCellPosition)
(do
  (java_overload Waypoint "getEndGeographicMapCellPosition" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))))))
(fn Waypoint.createPaths [self startGeographicMapCellPosition]
  (var jf_ret_52 false)
  (var jf_pack_52 nil)
  (if (rawequal (self.endList:size) 0)
    (do
      (self.basicArrayListUtil:getImmutableInstance))
    (do
      (var endGeographicMapCellPosition (self:getEndGeographicMapCellPosition startGeographicMapCellPosition))
      (if (rawequal endGeographicMapCellPosition nil)
        (do
          (self.basicArrayListUtil:getImmutableInstance))
        (do
          (if (rawequal startGeographicMapCellPosition endGeographicMapCellPosition)
            (do
              (if (self.ownerLayer:shouldHandleStartSameAsEnd)
                (do
                  (set jf_ret_52 true) (set jf_pack_52 (table.pack (self.basicArrayListUtil:getImmutableInstance))))
                (do
                  (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Start should not be End: ") ((. (require "allbinary_java") "to_string") (self.endList:size)))) 0)))))
          (if jf_ret_52 (if jf_pack_52 (table.unpack jf_pack_52 1 jf_pack_52.n))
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
            (var list_jf (: (PathGenerator.getInstance) "getInstanceNoCache" geographicMapInterface pathFindingInfo 2))
            (if (< (list_jf:size) 1)
              (do
                (error ((. (require "java.lang.Exception") "new") "Path may have been cleared by clearing caching") 0)))
            list_jf)))))))
(do
  (java_overload Waypoint "createPaths" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))))))
(fn Waypoint.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload Waypoint "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn Waypoint.onBuildingEvent [self event]
  (self:clearPaths)
  (values))
(do
  (java_overload Waypoint "onBuildingEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayerEvent"))))))
(fn Waypoint.clearPaths [self]
  (do
    (var columnIndex (or self.paths.n (length self.paths)))
    (while (>= ((fn []
      (set columnIndex (- columnIndex 1))
      columnIndex)) 0)
      (do
        (var rowIndex (or self.paths.n (length self.paths)))
        (while (>= ((fn []
      (set rowIndex (- rowIndex 1))
      rowIndex)) 0)
          (tset (. self.paths (+ columnIndex 1)) (+ rowIndex 1) (self.basicArrayListUtil:getImmutableInstance)))))))
(java_overload Waypoint "clearPaths" 0)
(fn Waypoint.reset [self]
  (: (self:getConnectedWaypointList) "clear")
  (self:releaseCachedPaths)
  (values))
(java_overload Waypoint "reset" 0)
(fn Waypoint.visit [self unitLayer]
  (if (not (rawequal (. (unitLayer:getGroupInterface) 1) (. (self.ownerLayer:getGroupInterface) 1)))
    (do
      (values))
    (do
      (var size (: (self:getConnectedWaypointList) "size"))
      (if (> size 0)
        (do
          (var unitWaypointBehavior (unitLayer:getWaypointBehavior))
          (var jf_brk_68 false)
          (while (and (not jf_brk_68) (> (: (self:getConnectedWaypointList) "size") 0))
            (var rtsLayer (: (self:getConnectedWaypointList) "get" 0))
            (if (rtsLayer:isDestroyed)
              (do
                (: (self:getConnectedWaypointList) "remove" rtsLayer))
              (do
                (unitLayer:handleCost self.ownerLayer)
                (unitWaypointBehavior:insertWaypoint 0 rtsLayer)
                (set jf_brk_68 true)))))))))
(do
  (java_overload Waypoint "visit" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
Waypoint

