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
;; package org.allbinary.game.layer
(var AdvancedRTSLayerUtil {})
(tset package.loaded "org.allbinary.game.layer.AdvancedRTSLayerUtil" AdvancedRTSLayerUtil)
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
(var WorkWaypoint (java_lazy "org.allbinary.game.layer.waypoint.WorkWaypoint"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var BaseRaceTrackGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var RTSLayerUtil (java_lazy "org.allbinary.game.layer.RTSLayerUtil"))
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
(set AdvancedRTSLayerUtil.__index AdvancedRTSLayerUtil)
(set AdvancedRTSLayerUtil.className "AdvancedRTSLayerUtil")
(set AdvancedRTSLayerUtil.javaClassName "org.allbinary.game.layer.AdvancedRTSLayerUtil")
(fn AdvancedRTSLayerUtil._jinit [self]
  self)
(fn AdvancedRTSLayerUtil.new []
  (AdvancedRTSLayerUtil._jinit (setmetatable {} AdvancedRTSLayerUtil)))
(fn AdvancedRTSLayerUtil.getInstance []
  AdvancedRTSLayerUtil.instance_f)
(fn AdvancedRTSLayerUtil.createFakeRTSLayerHashtable [self baseRaceTrackGeographicMap]
  (var hashtable (: (RTSLayerUtil.getInstance) "createFakeRTSLayerHashtable" baseRaceTrackGeographicMap))
  (hashtable:put WorkWaypoint.ID (: (SmallIntegerSingletonFactory.getInstance) "getAt" 50))
  hashtable)
(set AdvancedRTSLayerUtil.instance_f (AdvancedRTSLayerUtil.new))
AdvancedRTSLayerUtil

