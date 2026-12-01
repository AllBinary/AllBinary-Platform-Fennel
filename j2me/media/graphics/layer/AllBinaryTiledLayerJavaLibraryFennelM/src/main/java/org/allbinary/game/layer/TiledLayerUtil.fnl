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
;; package org.allbinary.game.layer
(var TiledLayerUtil {})
(tset package.loaded "org.allbinary.game.layer.TiledLayerUtil" TiledLayerUtil)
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
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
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
(set TiledLayerUtil.__index TiledLayerUtil)
(set TiledLayerUtil.className "TiledLayerUtil")
(set TiledLayerUtil.javaClassName "org.allbinary.game.layer.TiledLayerUtil")
(fn TiledLayerUtil._jinit [self]
  self)
(fn TiledLayerUtil.new []
  (TiledLayerUtil._jinit (setmetatable {} TiledLayerUtil)))
(fn TiledLayerUtil.getInstance []
  TiledLayerUtil.instance_f)
(fn TiledLayerUtil.keepOnBorderdMapX [self terrainTiledLayer x width mapBorderBufferWidth]
  (var newX x)
  (var maxRight (- (- (terrainTiledLayer:getWidth) width) mapBorderBufferWidth))
  (if (> (+ x width) maxRight)
    (do
      (set newX maxRight)))
  (if (< x mapBorderBufferWidth)
    (do
      (set newX mapBorderBufferWidth)))
  newX)
(fn TiledLayerUtil.keepOnBorderdMapY [self terrainTiledLayer y height mapBorderBufferHeight]
  (var newY y)
  (var maxBottom (- (- (terrainTiledLayer:getHeight) height) mapBorderBufferHeight))
  (if (> (+ y height) maxBottom)
    (do
      (set newY maxBottom)))
  (if (< y mapBorderBufferHeight)
    (do
      (set newY mapBorderBufferHeight)))
  newY)
(fn TiledLayerUtil.keepOnMapX [self terrainTiledLayer x width]
  (var newX x)
  (var maxRight (- (terrainTiledLayer:getWidth) width))
  (if (>= x maxRight)
    (do
      (set newX maxRight)))
  (if (< x 0)
    (do
      (set newX 0)))
  newX)
(fn TiledLayerUtil.keepOnMapY [self terrainTiledLayer y height]
  (var newY y)
  (var maxBottom (- (terrainTiledLayer:getHeight) height))
  (if (>= y maxBottom)
    (do
      (set newY maxBottom)))
  (if (< y 0)
    (do
      (set newY 0)))
  newY)
(set TiledLayerUtil.instance_f (TiledLayerUtil.new))
TiledLayerUtil

