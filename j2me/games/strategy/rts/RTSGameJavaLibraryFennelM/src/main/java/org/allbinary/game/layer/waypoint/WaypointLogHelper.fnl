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
(var WaypointLogHelper {})
(tset package.loaded "org.allbinary.game.layer.waypoint.WaypointLogHelper" WaypointLogHelper)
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
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var WaypointBehaviorBase (java_lazy "org.allbinary.game.layer.WaypointBehaviorBase"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set WaypointLogHelper.__index WaypointLogHelper)
(set WaypointLogHelper.className "WaypointLogHelper")
(set WaypointLogHelper.javaClassName "org.allbinary.game.layer.waypoint.WaypointLogHelper")
(fn WaypointLogHelper._jinit [self]
  self)
(fn WaypointLogHelper.new []
  (WaypointLogHelper._jinit (setmetatable {} WaypointLogHelper)))
(fn WaypointLogHelper.getInstance []
  WaypointLogHelper.instance_f)
(fn WaypointLogHelper.onWaypointEvent [self associatedAdvancedRTSGameLayer advancedRTSGameLayer] nil)
(fn WaypointLogHelper.addWaypointFromBuilding [self associatedAdvancedRTSGameLayer advancedRTSGameLayer] nil)
(fn WaypointLogHelper.addWaypointFromBuildingList [self associatedAdvancedRTSGameLayer advancedRTSGameLayer list_jf] nil)
(fn WaypointLogHelper.insertWaypoint [self associatedAdvancedRTSGameLayer index rtsLayer waypointName] nil)
(fn WaypointLogHelper.insertWaypointList [self associatedAdvancedRTSGameLayer index rtsLayer waypointName list_jf] nil)
(fn WaypointLogHelper.setRandomGeographicMapCellHistoryList [self associatedAdvancedRTSGameLayer pathsList] nil)
(fn WaypointLogHelper.moveAwayFromBuilding [self associatedAdvancedRTSGameLayer] nil)
(fn WaypointLogHelper.needToMove [self associatedAdvancedRTSGameLayer unitWaypointBehavior] nil)
(fn WaypointLogHelper.setRandomGeographicMapCellHistory [self associatedAdvancedRTSGameLayer] nil)
(fn WaypointLogHelper.setCurrentPathGeographicMapCellPosition [self associatedAdvancedRTSGameLayer existingCurrentPathGeographicMapCellPosition currentPathGeographicMapCellPosition] nil)
(fn WaypointLogHelper.setNextUnvisitedPathGeographicMapCellPosition [self associatedAdvancedRTSGameLayer existingNextUnvisitedPathGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition] nil)
(set WaypointLogHelper.instance_f (WaypointLogHelper.new))
WaypointLogHelper

