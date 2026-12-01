;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
(var UnitWaypointStrings {})
(tset package.loaded "org.allbinary.game.layer.unit.UnitWaypointStrings" UnitWaypointStrings)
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
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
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
(set UnitWaypointStrings.__index UnitWaypointStrings)
(set UnitWaypointStrings.className "UnitWaypointStrings")
(set UnitWaypointStrings.javaClassName "org.allbinary.game.layer.unit.UnitWaypointStrings")
(fn UnitWaypointStrings._init_fields [self]
  (set self.PATHING "Pathing")
  (set self.WANDERING "Order?")
  (set self.THINKING "Thinking")
  (set self.THINKING_ABOUT_TARGET "Hmmm")
  (set self.TARGET "Target")
  (set self.KILL "Kill!")
  (set self.STOP "Stop")
  (set self.WAYPOINT_DESTROYED_SHORT "Uh Oh")
  (set self.WAYPOINT_DESTROYED "Waypoint Destroyed")
  (set self.ALL_VISITED_SHORT "Arrived")
  (set self.ALL_VISITED "All Visited")
  (set self.ALREADY_THERE_SHORT "Again?")
  (set self.ALREADY_THERE "Already There")
  (set self.NEXT_PATH_NODE (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "NEXT")) ((. (require "allbinary_java") "to_string") " Path Node")))
  (set self._ALL_VISITED_SHORT " Arrived")
  (set self._ALREADY_THERE_SHORT " Again?")
  (set self.VISITED_MOST_OF_THE_PATH " visited most of the path")
  (set self.RETURNING_AS_WAYPOINT_PATH_LIST " returning as waypointPathsList was runningWaypointPathList"))
(fn UnitWaypointStrings._jinit [self]
  (UnitWaypointStrings._init_fields self)
  self)
(fn UnitWaypointStrings.new []
  (UnitWaypointStrings._jinit (setmetatable {} UnitWaypointStrings)))
(fn UnitWaypointStrings.getInstance []
  UnitWaypointStrings.instance_f)
(set UnitWaypointStrings.instance_f (UnitWaypointStrings.new))
UnitWaypointStrings

