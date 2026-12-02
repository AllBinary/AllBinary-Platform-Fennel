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
(var Waypoint2SelectedLogHelper {})
(tset package.loaded "org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper" Waypoint2SelectedLogHelper)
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
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Waypoint2LogHelper (require "org.allbinary.game.layer.waypoint.Waypoint2LogHelper"))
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
(set Waypoint2SelectedLogHelper.__index Waypoint2SelectedLogHelper)
(set Waypoint2SelectedLogHelper.className "Waypoint2SelectedLogHelper")
(set Waypoint2SelectedLogHelper.javaClassName "org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper")
(setmetatable Waypoint2SelectedLogHelper {"__index" Waypoint2LogHelper})
(fn Waypoint2SelectedLogHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.positionStrings (PositionStrings.getInstance))
  (set self.stringUtil (StringUtil.getInstance))
  (set self.ENEMY_POSSIBLE_TARGET " Enemy Possible Target: ")
  (set self.CLOSE_RANGE "closeRange: ")
  (set self.SENSOR_RANGE " sensorRange: ")
  (set self.ONLY_TARGETS " Only Targets: ")
  (set self.SHORTER_THAN_CURRENT_TARGET_DISTANCE " isShorterThanCurrentTargetDistance: ")
  (set self.CURRENT_TARGET_DESTROYED " isCurrentTargetDestroyed: ")
  (set self.CURRENT_TARGET_NOT_AVAILABLE " isCurrentTargetNotAvailable: ")
  (set self.PROCESS_POSSIBLE_TARGET "selected: processPossibleTarget1"))
(fn Waypoint2SelectedLogHelper._jinit [self]
  (java_super_init Waypoint2LogHelper self)
  (Waypoint2SelectedLogHelper._init_fields self)
  self)
(fn Waypoint2SelectedLogHelper.new []
  (Waypoint2SelectedLogHelper._jinit (setmetatable {} Waypoint2SelectedLogHelper)))
(fn Waypoint2SelectedLogHelper.getInstance []
  Waypoint2SelectedLogHelper.instanceC)
(fn Waypoint2SelectedLogHelper.initRange [self associatedAdvancedRTSGameLayer closeRange sensorRange]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.CLOSE_RANGE)
  (stringBuffer:appendint closeRange)
  (stringBuffer:append self.SENSOR_RANGE)
  (stringBuffer:appendint sensorRange)
  (self.logUtil:putF (tostring stringBuffer) self "selected: initRange")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "initRange" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn Waypoint2SelectedLogHelper.processPossibleTarget [self associatedAdvancedRTSGameLayer waypointBehaviorBase layerInterface anotherTargetDistance isShorterThanCurrentTargetDistance isCurrentTargetDestroyed]
  (if (and (waypointBehaviorBase:isWaypointListEmptyOrOnlyTargets) (waypointBehaviorBase:isInSensorRange layerInterface anotherTargetDistance))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
      (stringBuffer:append self.ONLY_TARGETS)
      (stringBuffer:appendboolean (waypointBehaviorBase:isWaypointListEmptyOrOnlyTargets))
      (stringBuffer:append self.SHORTER_THAN_CURRENT_TARGET_DISTANCE)
      (stringBuffer:appendboolean isShorterThanCurrentTargetDistance)
      (stringBuffer:append self.CURRENT_TARGET_DESTROYED)
      (stringBuffer:appendboolean isCurrentTargetDestroyed)
      (stringBuffer:append self.CURRENT_TARGET_NOT_AVAILABLE)
      (stringBuffer:appendboolean (pick-values 1 (rawequal (waypointBehaviorBase:getCurrentTargetLayerInterface) nil)))
      (self.logUtil:putF (tostring stringBuffer) self self.PROCESS_POSSIBLE_TARGET))))
(do
  (java_overload Waypoint2SelectedLogHelper "processPossibleTarget" 6 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6]
      (and (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "WaypointBehaviorBase"))) (or (= java_a3 nil) (java_is java_a3 "PathFindingLayerInterface"))) (= (type java_a4) "number")) (= (type java_a5) "boolean")) (= (type java_a6) "boolean")))))
(fn Waypoint2SelectedLogHelper.processSetTarget [self associatedAdvancedRTSGameLayer waypointBehaviorBase layerInterface anotherTargetDistance]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append (waypointBehaviorBase:getCurrentTargetingStateString))
  (stringBuffer:append self.ENEMY_POSSIBLE_TARGET)
  (stringBuffer:append (layerInterface:getName))
  (stringBuffer:append " anotherTargetDistance: ")
  (stringBuffer:appendint anotherTargetDistance)
  (self.logUtil:putF (tostring stringBuffer) self "selected: processPossibleTarget2")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "processSetTarget" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "WaypointBehaviorBase"))) (or (= java_a3 nil) (java_is java_a3 "PathFindingLayerInterface"))) (= (type java_a4) "number")))))
(fn Waypoint2SelectedLogHelper.processPossibleTargetCloser [self associatedAdvancedRTSGameLayer waypointBehaviorBase layerInterface anotherTargetDistance]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append (waypointBehaviorBase:getCurrentTargetingStateString))
  (stringBuffer:append self.ENEMY_POSSIBLE_TARGET)
  (stringBuffer:append (layerInterface:getName))
  (stringBuffer:append " anotherTargetDistance: ")
  (stringBuffer:appendint anotherTargetDistance)
  (self.logUtil:putF (tostring stringBuffer) self "selected: processPossibleTarget3")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "processPossibleTargetCloser" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "WaypointBehaviorBase"))) (or (= java_a3 nil) (java_is java_a3 "PathFindingLayerInterface"))) (= (type java_a4) "number")))))
(fn Waypoint2SelectedLogHelper.setTarget [self associatedAdvancedRTSGameLayer waypointBehaviorBase layerInterface anotherTargetDistance]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append (waypointBehaviorBase:getName))
  (stringBuffer:append " targeting: ")
  (stringBuffer:append (layerInterface:getName))
  (stringBuffer:append " at: ")
  (stringBuffer:appendint anotherTargetDistance)
  (stringBuffer:append " instead of: ")
  (stringBuffer:append (waypointBehaviorBase:getCurrentTargetingStateString))
  (self.logUtil:putF (tostring stringBuffer) self "selected: setTarget")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "setTarget" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "WaypointBehaviorBase"))) (or (= java_a3 nil) (java_is java_a3 "PathFindingLayerInterface"))) (= (type java_a4) "number")))))
(fn Waypoint2SelectedLogHelper.setTargetPath [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF "Target Destroyed" self "selected: setTargetPath")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "setTargetPath" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn Waypoint2SelectedLogHelper.setTargetPathIgnoreNewPath [self associatedAdvancedRTSGameLayer waypointBehaviorBase]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append " Set Path To Target: ")
  (stringBuffer:append (: (waypointBehaviorBase:getCurrentTargetLayerInterface) "getName"))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append (self.stringUtil:toString (waypointBehaviorBase:getCurrentTargetLayerInterface)))
  (self.logUtil:putF (tostring stringBuffer) self "selected: setTargetPath")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "setTargetPathIgnoreNewPath" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "WaypointBehaviorBase"))))))
(fn Waypoint2SelectedLogHelper.processWaypoint [self associatedAdvancedRTSGameLayer waypointBehaviorBase targetLayer size]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append " Size: ")
  (stringBuffer:appendint size)
  (stringBuffer:append " Waypoint: ")
  (stringBuffer:append (targetLayer:getName))
  (stringBuffer:append " Target: ")
  (stringBuffer:append (self.stringUtil:toString (waypointBehaviorBase:getCurrentTargetLayerInterface)))
  (stringBuffer:append " isTrackingWaypoint: ")
  (stringBuffer:appendboolean (waypointBehaviorBase:isTrackingWaypoint))
  (stringBuffer:append " WaypointOverridesAttacking: ")
  (stringBuffer:appendboolean (waypointBehaviorBase:isWaypointOverridesAttacking))
  (self.logUtil:putF (tostring stringBuffer) self "selected: processWaypoint")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "processWaypoint" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "WaypointBehaviorBase"))) (or (= java_a3 nil) (java_is java_a3 "PathFindingLayerInterface"))) (= (type java_a4) "number")))))
(fn Waypoint2SelectedLogHelper.processWaypointTracked [self associatedAdvancedRTSGameLayer waypointBehaviorBase]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append " currentPathGeographicMapCellPosition: ")
  (stringBuffer:append (self.stringUtil:toString (waypointBehaviorBase:getCurrentPathGeographicMapCellPosition)))
  (stringBuffer:append " nextUnvisitedPathGeographicMapCellPosition: ")
  (stringBuffer:append (self.stringUtil:toString (waypointBehaviorBase:getNextUnvisitedPathGeographicMapCellPosition)))
  (stringBuffer:append " Tracked: ")
  (stringBuffer:append (self.stringUtil:toString (: (waypointBehaviorBase:getCurrentGeographicMapCellHistory) "getTracked")))
  (self.logUtil:putF (tostring stringBuffer) self "selected: processWaypoint")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "processWaypointTracked" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "WaypointBehaviorBase"))))))
(fn Waypoint2SelectedLogHelper.processWaypointTrackedVisit [self associatedAdvancedRTSGameLayer geographicMapCellPosition]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append " Visited: ")
  (stringBuffer:append (self.stringUtil:toString geographicMapCellPosition))
  (self.logUtil:putF (tostring stringBuffer) self "selected: processWaypoint")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "processWaypointTrackedVisit" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))))))
(fn Waypoint2SelectedLogHelper.processWaypointTrackedWithoutProgress [self associatedAdvancedRTSGameLayer reason]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" reason)) self "turnTo")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "processWaypointTrackedWithoutProgress" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (= (type java_a2) "string"))))))
(fn Waypoint2SelectedLogHelper.wander [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (associatedAdvancedRTSGameLayer:getName) self "wander")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "wander" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn Waypoint2SelectedLogHelper.targetDestroyed [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " Target Destroyed")) self "selected: processTargeting")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "targetDestroyed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn Waypoint2SelectedLogHelper.processTargeting [self associatedAdvancedRTSGameLayer dx dy]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append self.positionStrings.DX_LABEL)
  (stringBuffer:appendint dx)
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append self.positionStrings.DY_LABEL)
  (stringBuffer:appendint dy)
  (self.logUtil:putF (tostring stringBuffer) self "selected: processTargeting")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "processTargeting" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn Waypoint2SelectedLogHelper.processTargetingNonWayPoint [self associatedAdvancedRTSGameLayer dx dy]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append " Targeting Non Waypoint ")
  (stringBuffer:append self.positionStrings.DX_LABEL)
  (stringBuffer:appendint dx)
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append self.positionStrings.DY_LABEL)
  (stringBuffer:appendint dy)
  (self.logUtil:putF (tostring stringBuffer) self "selected: processTargeting")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "processTargetingNonWayPoint" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn Waypoint2SelectedLogHelper.removeWaypoint [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 waypointLayer reason]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append (unitWaypointBehavior2:getName))
  (stringBuffer:append " remove: ")
  (stringBuffer:append (waypointLayer:getName))
  (stringBuffer:append " because: ")
  (stringBuffer:append reason)
  (self.logUtil:putF (tostring stringBuffer) self "selected: removeWaypoint")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "removeWaypoint" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "WaypointBehaviorBase"))) (or (= java_a3 nil) (java_is java_a3 "PathFindingLayerInterface"))) (or (= java_a4 nil) (= (type java_a4) "string"))))))
(fn Waypoint2SelectedLogHelper.removeWaypointList [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 list_jf]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append (unitWaypointBehavior2:getName))
  (stringBuffer:append " Waypoints: ")
  (stringBuffer:append (self.stringUtil:toString list_jf))
  (self.logUtil:putF (tostring stringBuffer) self "selected: removeWaypoint")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "removeWaypointList" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "WaypointBehaviorBase"))) (or (= java_a3 nil) (java_is java_a3 "BasicArrayList"))))))
(fn Waypoint2SelectedLogHelper.removeWaypointClear [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " Clearing removed waypoint")) self "selected: removeWaypoint")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "removeWaypointClear" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn Waypoint2SelectedLogHelper.clearTarget [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " Cleared Target")) self "selected: clearTarget")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "clearTarget" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(fn Waypoint2SelectedLogHelper.addWaypointFromUser [self associatedAdvancedRTSGameLayer advancedRTSGameLayer]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (associatedAdvancedRTSGameLayer:getName))
  (stringBuffer:append " Adding Waypoint to Selected: ")
  (stringBuffer:append (advancedRTSGameLayer:getName))
  (if (not (rawequal (advancedRTSGameLayer:getParentLayer) nil))
    (do
      (stringBuffer:append " With Parent: ")
      (stringBuffer:append (: (advancedRTSGameLayer:getParentLayer) "getName"))))
  (self.logUtil:putF (tostring stringBuffer) self "selected: onWaypointEvent")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "addWaypointFromUser" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "PathFindingLayerInterface"))))))
(fn Waypoint2SelectedLogHelper.targetMovedSoRetarget [self associatedAdvancedRTSGameLayer]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (associatedAdvancedRTSGameLayer:getName)) "append" " - target moved so retargeting")) self "turnTo")
  (values))
(do
  (java_overload Waypoint2SelectedLogHelper "targetMovedSoRetarget" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(set Waypoint2SelectedLogHelper.instanceC (Waypoint2SelectedLogHelper.new))
Waypoint2SelectedLogHelper

