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
;; package org.allbinary.media.graphics.geography.map.drop
(var BaseDropCellPositionGenerator {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator" BaseDropCellPositionGenerator)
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
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var DropCellPositionGeneratorInterface (require "org.allbinary.media.graphics.geography.map.drop.DropCellPositionGeneratorInterface"))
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
(set BaseDropCellPositionGenerator.__index BaseDropCellPositionGenerator)
(set BaseDropCellPositionGenerator.className "BaseDropCellPositionGenerator")
(set BaseDropCellPositionGenerator.javaClassName "org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator")
(set BaseDropCellPositionGenerator.java_implements " DropCellPositionGeneratorInterface ")
(do
  (set BaseDropCellPositionGenerator.java_interfaces (fn []
      [DropCellPositionGeneratorInterface])))
(fn BaseDropCellPositionGenerator._jinit [self]
  self)
(fn BaseDropCellPositionGenerator.new []
  (BaseDropCellPositionGenerator._jinit (setmetatable {} BaseDropCellPositionGenerator)))
(fn BaseDropCellPositionGenerator.getName [self]
  (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
(fn BaseDropCellPositionGenerator.update [self allBinaryGameLayerManager geographicMapInterface] nil)
(fn BaseDropCellPositionGenerator.isDropAllowedAt [self geographicMapCellPosition]
  true)
(fn BaseDropCellPositionGenerator.processTick [self allBinaryLayerManager] nil)
BaseDropCellPositionGenerator

