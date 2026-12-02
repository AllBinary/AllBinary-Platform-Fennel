;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2002 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.waypoint.event
(var WaypointEventListenerInterface {})
(tset package.loaded "org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface" WaypointEventListenerInterface)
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
(var RTSLayerEvent (java_lazy "org.allbinary.game.layer.RTSLayerEvent"))
(var EventListenerInterface (require "org.allbinary.logic.util.event.EventListenerInterface"))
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
(set WaypointEventListenerInterface.__index WaypointEventListenerInterface)
(set WaypointEventListenerInterface.className "WaypointEventListenerInterface")
(set WaypointEventListenerInterface.javaClassName "org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface")
(setmetatable WaypointEventListenerInterface {"__index" EventListenerInterface})
(do
  (set WaypointEventListenerInterface.java_interfaces (fn []
      [EventListenerInterface])))
(fn WaypointEventListenerInterface.onWaypointEvent [self event]
  (error "abstract method onWaypointEvent")
  (values))
WaypointEventListenerInterface

