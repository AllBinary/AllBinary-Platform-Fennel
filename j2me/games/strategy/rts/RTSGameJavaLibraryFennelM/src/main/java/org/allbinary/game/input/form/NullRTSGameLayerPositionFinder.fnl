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
;; package org.allbinary.game.input.form
(var NullRTSGameLayerPositionFinder {})
(tset package.loaded "org.allbinary.game.input.form.NullRTSGameLayerPositionFinder" NullRTSGameLayerPositionFinder)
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
(set NullRTSGameLayerPositionFinder.__index NullRTSGameLayerPositionFinder)
(set NullRTSGameLayerPositionFinder.className "NullRTSGameLayerPositionFinder")
(set NullRTSGameLayerPositionFinder.javaClassName "org.allbinary.game.input.form.NullRTSGameLayerPositionFinder")
(set NullRTSGameLayerPositionFinder.java_implements " LayerPositionFinderInterface ")
(do
  (set NullRTSGameLayerPositionFinder.java_interfaces (fn []
      [LayerPositionFinderInterface])))
(fn NullRTSGameLayerPositionFinder.getInstance []
  NullRTSGameLayerPositionFinder.instance_f)
(fn NullRTSGameLayerPositionFinder._jinit [self]
  self)
(fn NullRTSGameLayerPositionFinder.new [...]
  (var self (setmetatable {} NullRTSGameLayerPositionFinder))
  (NullRTSGameLayerPositionFinder._jinit self ...)
  self)
(fn NullRTSGameLayerPositionFinder.getLayerInterface [self geographicMapCellPosition]
  (var layerInterface (: (DropCellPositionHistory.getInstance) "getLayerInterface" geographicMapCellPosition))
  layerInterface)
(set NullRTSGameLayerPositionFinder.instance_f (NullRTSGameLayerPositionFinder.new))
NullRTSGameLayerPositionFinder

