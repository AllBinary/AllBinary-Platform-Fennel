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
;; package org.allbinary.game.input.form
(var AssignWaypointsUtil {})
(tset package.loaded "org.allbinary.game.input.form.AssignWaypointsUtil" AssignWaypointsUtil)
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
(var AdvancedRTSGameLayer (java_lazy "org.allbinary.game.layer.AdvancedRTSGameLayer"))
(var NullPathFindingLayer (java_lazy "org.allbinary.game.layer.NullPathFindingLayer"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var RTSLayerEvent (java_lazy "org.allbinary.game.layer.RTSLayerEvent"))
(var UnitLayer (java_lazy "org.allbinary.game.layer.unit.UnitLayer"))
(var UnitWaypointBehavior (java_lazy "org.allbinary.game.layer.unit.UnitWaypointBehavior"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PrimaryWaypointHelper (java_lazy "org.allbinary.game.input.form.PrimaryWaypointHelper"))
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
(set AssignWaypointsUtil.__index AssignWaypointsUtil)
(set AssignWaypointsUtil.className "AssignWaypointsUtil")
(set AssignWaypointsUtil.javaClassName "org.allbinary.game.input.form.AssignWaypointsUtil")
(fn AssignWaypointsUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.WAYPOINT_EVENT (RTSLayerEvent.new NullPathFindingLayer.NULL_PATH_FINDING_LAYER)))
(fn AssignWaypointsUtil._jinit [self]
  (AssignWaypointsUtil._init_fields self)
  self)
(fn AssignWaypointsUtil.new []
  (AssignWaypointsUtil._jinit (setmetatable {} AssignWaypointsUtil)))
(fn AssignWaypointsUtil.getInstance []
  AssignWaypointsUtil.instance_f)
(tset AssignWaypointsUtil "set" (fn [self unitLayer ownerAdvancedRTSGameLayer]
  (var (try_ok try_error try_value) (pcall (fn []
      (var list_jf (: (ownerAdvancedRTSGameLayer:getWaypointBehavior) "getOwnedWaypointList"))
      (var unitWaypointBehavior (unitLayer:getWaypointBehavior))
      (for [index (- (list_jf:size) 1) 0 (- 1)]
        (var ownedWaypointLayer (list_jf:get index))
        (self.WAYPOINT_EVENT:setRtsLayer ownedWaypointLayer)
        (unitWaypointBehavior:onWaypointEvent self.WAYPOINT_EVENT))
      (var waypointLayer (: (PrimaryWaypointHelper.getInstance) "getWaypointLayer"))
      (if (not (rawequal waypointLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER))
        (do
          (self.WAYPOINT_EVENT:setRtsLayer waypointLayer)
          (unitWaypointBehavior:onWaypointEvent self.WAYPOINT_EVENT))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self "set" e)))))
(set AssignWaypointsUtil.instance_f (AssignWaypointsUtil.new))
AssignWaypointsUtil

