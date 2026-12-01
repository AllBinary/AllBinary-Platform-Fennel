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
(var PrimaryWaypointHelper {})
(tset package.loaded "org.allbinary.game.input.form.PrimaryWaypointHelper" PrimaryWaypointHelper)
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
(var NullPathFindingLayer (java_lazy "org.allbinary.game.layer.NullPathFindingLayer"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var WaypointLayer (java_lazy "org.allbinary.game.layer.waypoint.WaypointLayer"))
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
(set PrimaryWaypointHelper.__index PrimaryWaypointHelper)
(set PrimaryWaypointHelper.className "PrimaryWaypointHelper")
(set PrimaryWaypointHelper.javaClassName "org.allbinary.game.input.form.PrimaryWaypointHelper")
(fn PrimaryWaypointHelper._init_fields [self]
  (set self.waypointLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER))
(fn PrimaryWaypointHelper.getInstance []
  PrimaryWaypointHelper.instance_f)
(fn PrimaryWaypointHelper._jinit [self]
  (PrimaryWaypointHelper._init_fields self)
  self)
(fn PrimaryWaypointHelper.new [...]
  (var self (setmetatable {} PrimaryWaypointHelper))
  (PrimaryWaypointHelper._jinit self ...)
  self)
(fn PrimaryWaypointHelper.getWaypointLayer [self]
  self.waypointLayer)
(fn PrimaryWaypointHelper.setWaypointLayer [self waypointLayer]
  (set self.waypointLayer waypointLayer))
(set PrimaryWaypointHelper.instance_f (PrimaryWaypointHelper.new))
PrimaryWaypointHelper

