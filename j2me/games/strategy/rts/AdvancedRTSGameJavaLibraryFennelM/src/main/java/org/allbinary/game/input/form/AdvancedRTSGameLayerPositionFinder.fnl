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
(var AdvancedRTSGameLayerPositionFinder {})
(tset package.loaded "org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder" AdvancedRTSGameLayerPositionFinder)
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
(var LayerPositionFinderInterface (java_lazy "org.allbinary.game.input.LayerPositionFinderInterface"))
(var WaypointCellPositionHistory (java_lazy "org.allbinary.game.layer.waypoint.WaypointCellPositionHistory"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var DropCellPositionHistory (java_lazy "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"))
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
(set AdvancedRTSGameLayerPositionFinder.__index AdvancedRTSGameLayerPositionFinder)
(set AdvancedRTSGameLayerPositionFinder.className "AdvancedRTSGameLayerPositionFinder")
(set AdvancedRTSGameLayerPositionFinder.javaClassName "org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder")
(set AdvancedRTSGameLayerPositionFinder.java_implements " LayerPositionFinderInterface ")
(do
  (set AdvancedRTSGameLayerPositionFinder.java_interfaces (fn []
      [LayerPositionFinderInterface])))
(fn AdvancedRTSGameLayerPositionFinder.getInstance []
  AdvancedRTSGameLayerPositionFinder.instance_f)
(fn AdvancedRTSGameLayerPositionFinder._jinit [self]
  self)
(fn AdvancedRTSGameLayerPositionFinder.new [...]
  (var self (setmetatable {} AdvancedRTSGameLayerPositionFinder))
  (AdvancedRTSGameLayerPositionFinder._jinit self ...)
  self)
(fn AdvancedRTSGameLayerPositionFinder.getLayerInterface [self geographicMapCellPosition]
  (var layerInterface (: (DropCellPositionHistory.getInstance) "getLayerInterface" geographicMapCellPosition))
  (if (rawequal layerInterface AllBinaryLayer.NULL_ALLBINARY_LAYER)
    (do
      (set layerInterface (: (WaypointCellPositionHistory.getInstance) "getLayerInterface" geographicMapCellPosition))))
  layerInterface)
(set AdvancedRTSGameLayerPositionFinder.instance_f (AdvancedRTSGameLayerPositionFinder.new))
AdvancedRTSGameLayerPositionFinder

