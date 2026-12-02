;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
;; package org.allbinary.game.input
(var RTSGameLayerPositionFinder {})
(tset package.loaded "org.allbinary.game.input.RTSGameLayerPositionFinder" RTSGameLayerPositionFinder)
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
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var DropCellPositionHistory (java_lazy "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"))
(var LayerPositionFinderInterface (require "org.allbinary.game.input.LayerPositionFinderInterface"))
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
(set RTSGameLayerPositionFinder.__index RTSGameLayerPositionFinder)
(set RTSGameLayerPositionFinder.className "RTSGameLayerPositionFinder")
(set RTSGameLayerPositionFinder.javaClassName "org.allbinary.game.input.RTSGameLayerPositionFinder")
(set RTSGameLayerPositionFinder.java_implements " LayerPositionFinderInterface ")
(do
  (set RTSGameLayerPositionFinder.java_interfaces (fn []
      [LayerPositionFinderInterface])))
(fn RTSGameLayerPositionFinder.getInstance []
  RTSGameLayerPositionFinder.instance_f)
(fn RTSGameLayerPositionFinder._jinit [self]
  self)
(fn RTSGameLayerPositionFinder.new [...]
  (var self (setmetatable {} RTSGameLayerPositionFinder))
  (RTSGameLayerPositionFinder._jinit self ...)
  self)
(fn RTSGameLayerPositionFinder.getLayerInterface [self geographicMapCellPosition]
  (: (DropCellPositionHistory.getInstance) "getLayerInterface" geographicMapCellPosition))
(set RTSGameLayerPositionFinder.instance_f (RTSGameLayerPositionFinder.new))
RTSGameLayerPositionFinder

