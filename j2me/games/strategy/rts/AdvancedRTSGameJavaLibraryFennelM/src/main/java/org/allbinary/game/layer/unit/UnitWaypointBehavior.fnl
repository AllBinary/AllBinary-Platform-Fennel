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
;; package org.allbinary.game.layer.unit
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UnitWaypointBehavior {})
(tset package.loaded "org.allbinary.game.layer.unit.UnitWaypointBehavior" UnitWaypointBehavior)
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
(var PrimaryWaypointHelper (java_lazy "org.allbinary.game.input.form.PrimaryWaypointHelper"))
(var AdvancedRTSGameLayer (java_lazy "org.allbinary.game.layer.AdvancedRTSGameLayer"))
(var RTSLayerEvent (java_lazy "org.allbinary.game.layer.RTSLayerEvent"))
(var SensorAction (java_lazy "org.allbinary.game.layer.SensorAction"))
(var SensorActionFactory (java_lazy "org.allbinary.game.layer.SensorActionFactory"))
(var WaypointBehaviorBase (require "org.allbinary.game.layer.WaypointBehaviorBase"))
(var BuildingLayer (java_lazy "org.allbinary.game.layer.building.BuildingLayer"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var WaypointEventListenerInterface (java_lazy "org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var UnitLayer (java_lazy "org.allbinary.game.layer.unit.UnitLayer"))
(var UnitWaypointStrings (java_lazy "org.allbinary.game.layer.unit.UnitWaypointStrings"))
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
(set UnitWaypointBehavior.__index UnitWaypointBehavior)
(set UnitWaypointBehavior.className "UnitWaypointBehavior")
(set UnitWaypointBehavior.javaClassName "org.allbinary.game.layer.unit.UnitWaypointBehavior")
(setmetatable UnitWaypointBehavior {"__index" WaypointBehaviorBase})
(set UnitWaypointBehavior.java_implements " WaypointEventListenerInterface ")
(do
  (set UnitWaypointBehavior.java_interfaces (fn []
      [WaypointEventListenerInterface])))
(fn UnitWaypointBehavior._init_fields [self]
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.unitWaypointStrings (UnitWaypointStrings.getInstance))
  (set self.longWeaponRange 0)
  (set self.sensorAction (. (SensorActionFactory.getInstance) "ATTACK"))
  (if (= self.completeTimeDelayHelper nil)
    (do
      (set self.completeTimeDelayHelper nil)))
  (if (= self.currentGeographicMapCellHistoryP nil)
    (do
      (set self.currentGeographicMapCellHistoryP nil)))
  (set self.lastPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.currentPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (if (= self.FAKE_WAYPOINT_LAYER nil)
    (do
      (set self.FAKE_WAYPOINT_LAYER nil)))
  (if (= self.targetList nil)
    (do
      (set self.targetList nil)))
  (if (= self.possibleTargetList nil)
    (do
      (set self.possibleTargetList nil)))
  (if (= self.associatedAdvancedRTSGameLayer nil)
    (do
      (set self.associatedAdvancedRTSGameLayer nil)))
  (set self.moving false)
  (set self.movingFromStopped false)
  (set self.waypointPathsListP (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (set self.currentTargetDistance (. (require "java.lang.Integer") "MAX_VALUE"))
  (set self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance))
  (if (= self.trackingWaypoint nil)
    (do
      (set self.trackingWaypoint false)))
  (set self.repeatedToLong (TimeDelayHelper.new 22000)))
(fn UnitWaypointBehavior._jinit [self associatedAdvancedRTSGameLayer fakeWaypoint]
  (java_super_init WaypointBehaviorBase self)
  (UnitWaypointBehavior._init_fields self)
  (set self.associatedAdvancedRTSGameLayer associatedAdvancedRTSGameLayer)
  (set self.completeTimeDelayHelper (TimeDelayHelper.new 30000))
  (set self.targetList (BasicArrayListD.new))
  (set self.possibleTargetList (BasicArrayListD.new))
  (self:setWaypointPathsList (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (set self.currentGeographicMapCellHistoryP (GeographicMapCellHistory.new))
  (set self.FAKE_WAYPOINT_LAYER fakeWaypoint)
  self)
(fn UnitWaypointBehavior.new [...]
  (var self (setmetatable {} UnitWaypointBehavior))
  (UnitWaypointBehavior._jinit self ...)
  self)
(fn UnitWaypointBehavior.initRange [self weaponRange]
  (set self.longWeaponRange (java_idiv weaponRange 2)))
(do
  (java_overload UnitWaypointBehavior "initRange" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn UnitWaypointBehavior.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload UnitWaypointBehavior "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn UnitWaypointBehavior.onWaypointEvent [self event]
  (var advancedRTSGameLayer (event:getRtsLayer))
  (self.associatedAdvancedRTSGameLayer.waypointLogHelperP:onWaypointEvent self.associatedAdvancedRTSGameLayer advancedRTSGameLayer)
  (if (self.associatedAdvancedRTSGameLayer:isSelected)
    (do
      (self:addWaypointFromUser advancedRTSGameLayer)) (advancedRTSGameLayer:shouldAddWaypointFromBuilding)
    (do
      (self:addWaypointFromBuilding advancedRTSGameLayer))))
(do
  (java_overload UnitWaypointBehavior "onWaypointEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayerEvent"))))))
(fn UnitWaypointBehavior.addWaypointFromUser [self advancedRTSGameLayer] nil)
(do
  (java_overload UnitWaypointBehavior "addWaypointFromUser" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AdvancedRTSGameLayer"))))))
(fn UnitWaypointBehavior.addWaypointFromBuilding [self advancedRTSGameLayer]
  (if (or (rawequal advancedRTSGameLayer (: (PrimaryWaypointHelper.getInstance) "getWaypointLayer")) (rawequal (advancedRTSGameLayer:getParentLayer) (self.associatedAdvancedRTSGameLayer:getParentLayer)))
    (do
      (if (not (pick-values 1 (self.targetList:contains advancedRTSGameLayer)))
        (do
          (self.associatedAdvancedRTSGameLayer.waypointLogHelperP:addWaypointFromBuilding self.associatedAdvancedRTSGameLayer advancedRTSGameLayer)
          (if (advancedRTSGameLayer:isDestroyed)
            (do
              (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Trying to add a dead: ") ((. (require "allbinary_java") "to_string") advancedRTSGameLayer))) 0)))
          (self.targetList:add advancedRTSGameLayer)
          (self.associatedAdvancedRTSGameLayer.waypointLogHelperP:addWaypointFromBuildingList self.associatedAdvancedRTSGameLayer advancedRTSGameLayer self.targetList))))))
(do
  (java_overload UnitWaypointBehavior "addWaypointFromBuilding" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AdvancedRTSGameLayer"))))))
(fn UnitWaypointBehavior.isWaypointListEmptyOrOnlyTargets [self]
  false)
(java_overload UnitWaypointBehavior "isWaypointListEmptyOrOnlyTargets" 0)
(fn UnitWaypointBehavior.insertWaypoint [self index rtsLayer]
  (if (self:canInsertWaypoint index rtsLayer)
    (do
      (self.associatedAdvancedRTSGameLayer.waypointLogHelperP:insertWaypoint self.associatedAdvancedRTSGameLayer index rtsLayer (self:getName))
      (if (rtsLayer:isDestroyed)
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Trying to add a dead: ") ((. (require "allbinary_java") "to_string") rtsLayer))) 0)))
      (self.targetList:addAt index rtsLayer)
      (self.associatedAdvancedRTSGameLayer.waypointLogHelperP:insertWaypointList self.associatedAdvancedRTSGameLayer index rtsLayer (self:getName) self.targetList)
      true)
    (do
      false)))
(do
  (java_overload UnitWaypointBehavior "insertWaypoint" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "CollidableDestroyableDamageableLayer"))))))
(fn UnitWaypointBehavior.move [self]
  (if (self:isMoving)
    (do
      (self:setMovingFromStopped false))
    (do
      (self:setMovingFromStopped true)))
  (self:setMoving false)
  (values))
(java_overload UnitWaypointBehavior "move" 0)
(fn UnitWaypointBehavior.setRandomGeographicMapCellHistory [self pathsList]
  (var size (pathsList:size))
  (self.associatedAdvancedRTSGameLayer.waypointLogHelperP:setRandomGeographicMapCellHistoryList self.associatedAdvancedRTSGameLayer pathsList)
  (if (> size 0)
    (do
      (var geographicMapCellPositionBasicArrayList (: (BasicArrayListUtil.getInstance) "getRandom" pathsList))
      (self:setGeographicMapCellHistoryPath geographicMapCellPositionBasicArrayList))))
(do
  (java_overload UnitWaypointBehavior "setRandomGeographicMapCellHistory" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn UnitWaypointBehavior.setGeographicMapCellHistoryPath [self geographicMapCellPositionBasicArrayList]
  (set self.lastPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (if self.associatedAdvancedRTSGameLayer.showMoreCaptionStates
    (do
      (: (self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper) "update" self.unitWaypointStrings.PATHING (. (BasicColorFactory.getInstance) "GREEN"))))
  (self.currentGeographicMapCellHistoryP:init)
  (self.associatedAdvancedRTSGameLayer:init self.currentGeographicMapCellHistoryP geographicMapCellPositionBasicArrayList)
  (self:setTrackingWaypoint true)
  (: (self:getCompleteTimeDelayHelper) "setStartTimeTNT")
  (values))
(do
  (java_overload UnitWaypointBehavior "setGeographicMapCellHistoryPath" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn UnitWaypointBehavior.canInsertWaypoint [self index rtsLayer]
  (var jf_ret_55 false)
  (var jf_val_55 nil)
  (if (> (self.targetList:size) 4)
    nil (self.targetList:contains rtsLayer)
    nil
    (do
      (set jf_ret_55 true) (set jf_val_55 true)))
  (if jf_ret_55 jf_val_55
    (do
    false)))
(do
  (java_overload UnitWaypointBehavior "canInsertWaypoint" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "CollidableDestroyableDamageableLayer"))))))
(fn UnitWaypointBehavior.addBuildingChase [self allbinaryLayer cellPosition] nil)
(do
  (java_overload UnitWaypointBehavior "addBuildingChase" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))))))
(fn UnitWaypointBehavior.moveAwayFromBuilding [self buildingLayer]
  (var geographicMapCellPosition (self.associatedAdvancedRTSGameLayer:getCurrentGeographicMapCellPosition))
  (var list_jf (buildingLayer.geographicMapCellPositionAreaBase:getOccupyingGeographicMapCellPositionList))
  (if (list_jf:contains geographicMapCellPosition)
    (do
      (if (self:insertWaypoint 0 self.FAKE_WAYPOINT_LAYER)
        (do
          (self.associatedAdvancedRTSGameLayer.waypointLogHelperP:moveAwayFromBuilding self.associatedAdvancedRTSGameLayer)
          (self:setCurrentTargetLayerInterface self.FAKE_WAYPOINT_LAYER)
          (var pathsList (buildingLayer:getMoveOutOfBuildAreaPath geographicMapCellPosition))
          (self.associatedAdvancedRTSGameLayer:setClosestGeographicMapCellHistory pathsList))))))
(do
  (java_overload UnitWaypointBehavior "moveAwayFromBuilding" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BuildingLayer"))))))
(fn UnitWaypointBehavior.needToMove [self]
  (self.associatedAdvancedRTSGameLayer.waypointLogHelperP:needToMove self.associatedAdvancedRTSGameLayer self)
  (if (or (or (self:isTrackingWaypoint) (rawequal self.sensorAction (. (SensorActionFactory.getInstance) "EVADE"))) (and (not (rawequal self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance))) (>= (self:getCurrentTargetDistance) (+ self.longWeaponRange (self.currentTargetLayerInterfaceP:getHalfHeight)))))
    (do
      (self.repeatedToLong:setStartTimeTNT)
      true)
    (do
      (if (self.repeatedToLong:isTimeTNT)
        (do
          (var message (.. ((. (require "allbinary_java") "to_string") "Repeating too long: ") ((. (require "allbinary_java") "to_string") (self:getMovementLogicAsString))))
          (ForcedLogUtil.log message self.associatedAdvancedRTSGameLayer)))
      false)))
(java_overload UnitWaypointBehavior "needToMove" 0)
(fn UnitWaypointBehavior.getMovementLogicAsString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "isTrackingWaypoint: ")
  (stringBuffer:appendboolean (self:isTrackingWaypoint))
  (stringBuffer:append " sensorAction: ")
  (stringBuffer:append self.sensorAction.name_f)
  (stringBuffer:append " getCurrentTargetLayerInterface: ")
  (stringBuffer:append (: (StringUtil.getInstance) "toString" self.currentTargetLayerInterfaceP))
  (if (not (rawequal self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (stringBuffer:append " Target Range: ")
      (stringBuffer:appendint (self:getCurrentTargetDistance))
      (stringBuffer:append " >= ")
      (stringBuffer:appendint (java_int (+ self.longWeaponRange (self.currentTargetLayerInterfaceP:getHalfHeight))))))
  (tostring stringBuffer))
(java_overload UnitWaypointBehavior "getMovementLogicAsString" 0)
(fn UnitWaypointBehavior.isMovingFromStopped [self]
  self.movingFromStopped)
(java_overload UnitWaypointBehavior "isMovingFromStopped" 0)
(fn UnitWaypointBehavior.setMovingFromStopped [self movingFromStopped]
  (set self.movingFromStopped movingFromStopped))
(do
  (java_overload UnitWaypointBehavior "setMovingFromStopped" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn UnitWaypointBehavior.setWaypointPathsList [self waypointPathsList]
  (set self.waypointPathsListP waypointPathsList))
(do
  (java_overload UnitWaypointBehavior "setWaypointPathsList" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn UnitWaypointBehavior.getWaypointPathsList [self]
  self.waypointPathsListP)
(java_overload UnitWaypointBehavior "getWaypointPathsList" 0)
(fn UnitWaypointBehavior.isMoving [self]
  self.moving)
(java_overload UnitWaypointBehavior "isMoving" 0)
(fn UnitWaypointBehavior.setMoving [self moving]
  (set self.moving moving))
(do
  (java_overload UnitWaypointBehavior "setMoving" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn UnitWaypointBehavior.isTrackingWaypoint [self]
  self.trackingWaypoint)
(java_overload UnitWaypointBehavior "isTrackingWaypoint" 0)
(fn UnitWaypointBehavior.getPossibleTargetList [self]
  self.possibleTargetList)
(java_overload UnitWaypointBehavior "getPossibleTargetList" 0)
(fn UnitWaypointBehavior.setLastPathGeographicMapCellPosition [self lastPathGeographicMapCellPosition]
  (set self.lastPathGeographicMapCellPosition lastPathGeographicMapCellPosition))
(do
  (java_overload UnitWaypointBehavior "setLastPathGeographicMapCellPosition" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))))))
(fn UnitWaypointBehavior.getLastPathGeographicMapCellPosition [self]
  self.lastPathGeographicMapCellPosition)
(java_overload UnitWaypointBehavior "getLastPathGeographicMapCellPosition" 0)
(fn UnitWaypointBehavior.setCurrentPathGeographicMapCellPosition [self currentPathGeographicMapCellPosition]
  (set self.currentPathGeographicMapCellPosition currentPathGeographicMapCellPosition))
(do
  (java_overload UnitWaypointBehavior "setCurrentPathGeographicMapCellPosition" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))))))
(fn UnitWaypointBehavior.getCurrentPathGeographicMapCellPosition [self]
  self.currentPathGeographicMapCellPosition)
(java_overload UnitWaypointBehavior "getCurrentPathGeographicMapCellPosition" 0)
(fn UnitWaypointBehavior.setSensorAction [self sensorAction]
  (set self.sensorAction sensorAction))
(do
  (java_overload UnitWaypointBehavior "setSensorAction" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "SensorAction"))))))
(fn UnitWaypointBehavior.getSensorAction [self]
  self.sensorAction)
(java_overload UnitWaypointBehavior "getSensorAction" 0)
(fn UnitWaypointBehavior.setCurrentTargetLayerInterface [self currentTargetLayerInterface]
  (set self.currentTargetLayerInterfaceP currentTargetLayerInterface))
(do
  (java_overload UnitWaypointBehavior "setCurrentTargetLayerInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))))))
(fn UnitWaypointBehavior.getCurrentTargetLayerInterface [self]
  self.currentTargetLayerInterfaceP)
(java_overload UnitWaypointBehavior "getCurrentTargetLayerInterface" 0)
(fn UnitWaypointBehavior.setCurrentTargetDistance [self currentTargetDistance]
  (set self.currentTargetDistance currentTargetDistance))
(do
  (java_overload UnitWaypointBehavior "setCurrentTargetDistance" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn UnitWaypointBehavior.getCurrentTargetDistance [self]
  self.currentTargetDistance)
(java_overload UnitWaypointBehavior "getCurrentTargetDistance" 0)
(fn UnitWaypointBehavior.getCompleteTimeDelayHelper [self]
  self.completeTimeDelayHelper)
(java_overload UnitWaypointBehavior "getCompleteTimeDelayHelper" 0)
(fn UnitWaypointBehavior.getCurrentGeographicMapCellHistory [self]
  self.currentGeographicMapCellHistoryP)
(java_overload UnitWaypointBehavior "getCurrentGeographicMapCellHistory" 0)
(fn UnitWaypointBehavior.setTrackingWaypoint [self trackingWaypoint]
  (set self.trackingWaypoint trackingWaypoint))
(do
  (java_overload UnitWaypointBehavior "setTrackingWaypoint" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
UnitWaypointBehavior

