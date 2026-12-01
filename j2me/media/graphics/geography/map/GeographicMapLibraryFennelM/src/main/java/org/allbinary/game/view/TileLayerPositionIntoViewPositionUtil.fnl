;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.game.view
(var TileLayerPositionIntoViewPositionUtil {})
(tset package.loaded "org.allbinary.game.view.TileLayerPositionIntoViewPositionUtil" TileLayerPositionIntoViewPositionUtil)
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
(var TileLayerPositionIntoViewPosition (java_lazy "org.allbinary.game.view.TileLayerPositionIntoViewPosition"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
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
(set TileLayerPositionIntoViewPositionUtil.__index TileLayerPositionIntoViewPositionUtil)
(set TileLayerPositionIntoViewPositionUtil.className "TileLayerPositionIntoViewPositionUtil")
(set TileLayerPositionIntoViewPositionUtil.javaClassName "org.allbinary.game.view.TileLayerPositionIntoViewPositionUtil")
(fn TileLayerPositionIntoViewPositionUtil._jinit [self]
  self)
(fn TileLayerPositionIntoViewPositionUtil.new []
  (TileLayerPositionIntoViewPositionUtil._jinit (setmetatable {} TileLayerPositionIntoViewPositionUtil)))
(fn TileLayerPositionIntoViewPositionUtil.init [gameCanvasInterface viewPosition]
  (var geographicMapCompositeInterface (gameCanvasInterface:getLayerManager))
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (var tiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (viewPosition:setTiledLayer tiledLayer)
  (values))
TileLayerPositionIntoViewPositionUtil

