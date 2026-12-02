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
(var WaypointSelectedLogHelper {})
(tset package.loaded "org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper" WaypointSelectedLogHelper)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var WaypointLogHelper (require "org.allbinary.game.layer.waypoint.WaypointLogHelper"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(set WaypointSelectedLogHelper.__index WaypointSelectedLogHelper)
(set WaypointSelectedLogHelper.className "WaypointSelectedLogHelper")
(set WaypointSelectedLogHelper.javaClassName "org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper")
(setmetatable WaypointSelectedLogHelper {"__index" WaypointLogHelper})
(fn WaypointSelectedLogHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.stringUtil (StringUtil.getInstance)))
(fn WaypointSelectedLogHelper._jinit [self]
  (java_super_init WaypointLogHelper self)
  (WaypointSelectedLogHelper._init_fields self)
  self)
(fn WaypointSelectedLogHelper.new []
  (WaypointSelectedLogHelper._jinit (setmetatable {} WaypointSelectedLogHelper)))
(fn WaypointSelectedLogHelper.getInstance []
  WaypointSelectedLogHelper.instanceC)
(fn WaypointSelectedLogHelper.onWaypointEvent [self associatedAdvancedRTSGameLayer advancedRTSGameLayer]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append " onWaypointEvent: ")
  (stringBuffer:append (advancedRTSGameLayer:getName))
  (if (not (rawequal (advancedRTSGameLayer:getParentLayer) nil))
    (do
      (stringBuffer:append " With Parent: ")
      (stringBuffer:append (: (advancedRTSGameLayer:getParentLayer) "getName"))))
  (self.logUtil:putF (tostring stringBuffer) self "onWaypointEvent")
  (values))
(do
  (java_overload WaypointSelectedLogHelper "onWaypointEvent" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "PathFindingLayerInterface"))))))
(fn WaypointSelectedLogHelper.addWaypointFromBuilding [self associatedAdvancedRTSGameLayer advancedRTSGameLayer]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append " Adding Waypoint: ")
  (stringBuffer:append (advancedRTSGameLayer:getName))
  (if (not (rawequal (advancedRTSGameLayer:getParentLayer) nil))
    (do
      (stringBuffer:append " With Parent: ")
      (stringBuffer:append (: (advancedRTSGameLayer:getParentLayer) "getName"))))
  (self.logUtil:putF (tostring stringBuffer) self "selected: onWaypointEvent")
  (values))
(do
  (java_overload WaypointSelectedLogHelper "addWaypointFromBuilding" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "PathFindingLayerInterface"))))))
(fn WaypointSelectedLogHelper.addWaypointFromBuildingList [self associatedAdvancedRTSGameLayer advancedRTSGameLayer list_jf]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append " Waypoints: ")
  (stringBuffer:append (self.stringUtil:toString list_jf))
  (self.logUtil:putF (tostring stringBuffer) self "selected: onWaypointEvent")
  (values))
(do
  (java_overload WaypointSelectedLogHelper "addWaypointFromBuildingList" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "PathFindingLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "BasicArrayList"))))))
(fn WaypointSelectedLogHelper.insertWaypoint [self associatedAdvancedRTSGameLayer index rtsLayer waypointName]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append waypointName)
  (stringBuffer:append " Insert: ")
  (stringBuffer:append (rtsLayer:getName))
  (stringBuffer:append " for Waypoint: ")
  (self.logUtil:putF (tostring stringBuffer) self "selected: insertWaypoint")
  (values))
(do
  (java_overload WaypointSelectedLogHelper "insertWaypoint" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "CollidableDestroyableDamageableLayer"))) (or (= java_a4 nil) (= (type java_a4) "string"))))))
(fn WaypointSelectedLogHelper.insertWaypointList [self associatedAdvancedRTSGameLayer index rtsLayer waypointName list_jf]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append waypointName)
  (stringBuffer:append " Insert: ")
  (stringBuffer:append (rtsLayer:getName))
  (stringBuffer:append " Waypoints: ")
  (stringBuffer:append (self.stringUtil:toString list_jf))
  (self.logUtil:putF (tostring stringBuffer) self "selected: insertWaypoint")
  (values))
(do
  (java_overload WaypointSelectedLogHelper "insertWaypointList" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "CollidableDestroyableDamageableLayer"))) (or (= java_a4 nil) (= (type java_a4) "string"))) (or (= java_a5 nil) (java_is java_a5 "BasicArrayList"))))))
(fn WaypointSelectedLogHelper.setRandomGeographicMapCellHistoryList [self associatedAdvancedRTSGameLayer pathsList]
  (var size (pathsList:size))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append (. (CommonLabels.getInstance) "START"))
  (stringBuffer:appendint size)
  (stringBuffer:append " -> ")
  (stringBuffer:append (self.stringUtil:toString pathsList))
  (self.logUtil:putF (tostring stringBuffer) self "selected: setRandomGeographicMapCellHistory")
  (values))
(do
  (java_overload WaypointSelectedLogHelper "setRandomGeographicMapCellHistoryList" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))))))
(fn WaypointSelectedLogHelper.moveAwayFromBuilding [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " Trying to move away from building")) self "selected: moveAwayFromBuilding")
  (values))
(do
  (java_overload WaypointSelectedLogHelper "moveAwayFromBuilding" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn WaypointSelectedLogHelper.needToMove [self associatedAdvancedRTSGameLayer unitWaypointBehavior]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" (unitWaypointBehavior:getMovementLogicAsString))) self "needToMove")
  (values))
(do
  (java_overload WaypointSelectedLogHelper "needToMove" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "WaypointBehaviorBase"))))))
(fn WaypointSelectedLogHelper.setRandomGeographicMapCellHistory [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " pathsList is null")) self "setRandomGeographicMapCellHistory")
  (values))
(do
  (java_overload WaypointSelectedLogHelper "setRandomGeographicMapCellHistory" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn WaypointSelectedLogHelper.setCurrentPathGeographicMapCellPosition [self associatedAdvancedRTSGameLayer existingCurrentPathGeographicMapCellPosition currentPathGeographicMapCellPosition]
  (if (rawequal existingCurrentPathGeographicMapCellPosition nil)
    (do
      (self.logUtil:putF (tostring (: (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " currentPathGeographicMapCellPosition: ") "append" (self.stringUtil:toString currentPathGeographicMapCellPosition))) self "setCurrentPathGeographicMapCellPosition"))))
(do
  (java_overload WaypointSelectedLogHelper "setCurrentPathGeographicMapCellPosition" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))) (or (= java_a3 nil) (java_is java_a3 "GeographicMapCellPosition"))))))
(fn WaypointSelectedLogHelper.setNextUnvisitedPathGeographicMapCellPosition [self associatedAdvancedRTSGameLayer existingNextUnvisitedPathGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition]
  (if (not (rawequal existingNextUnvisitedPathGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition))
    (do
      (self.logUtil:putF (tostring (: (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " nextUnvisitedPathGeographicMapCellPosition: ") "append" (self.stringUtil:toString nextUnvisitedPathGeographicMapCellPosition))) self "setNextUnvisitedPathGeographicMapCellPosition"))))
(do
  (java_overload WaypointSelectedLogHelper "setNextUnvisitedPathGeographicMapCellPosition" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))) (or (= java_a3 nil) (java_is java_a3 "GeographicMapCellPosition"))))))
(set WaypointSelectedLogHelper.instanceC (WaypointSelectedLogHelper.new))
WaypointSelectedLogHelper

