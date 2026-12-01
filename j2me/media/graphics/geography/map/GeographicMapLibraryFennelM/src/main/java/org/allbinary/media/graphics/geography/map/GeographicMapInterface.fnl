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
;; package org.allbinary.media.graphics.geography.map
(var GeographicMapInterface {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.GeographicMapInterface" GeographicMapInterface)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var Layer (java_lazy "org.allbinary.layer.Layer"))
(var BasicGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellPositionFactoryInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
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
(set GeographicMapInterface.__index GeographicMapInterface)
(set GeographicMapInterface.className "GeographicMapInterface")
(set GeographicMapInterface.javaClassName "org.allbinary.media.graphics.geography.map.GeographicMapInterface")
(fn GeographicMapInterface.getId [self]
  (error "abstract method getId")
  (values))
(fn GeographicMapInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn GeographicMapInterface.reset [self]
  (error "abstract method reset")
  (values))
(fn GeographicMapInterface.getAllBinaryTiledLayer [self]
  (error "abstract method getAllBinaryTiledLayer")
  (values))
(fn GeographicMapInterface.getCellPositionsAt [self layer currentCellPositionArray cellPositionArray]
  (error "abstract method getCellPositionsAt")
  (values))
(fn GeographicMapInterface.getCellPositionAtXY [self x y]
  (error "abstract method getCellPositionAtXY")
  (values))
(fn GeographicMapInterface.getCellPositionAtXYNoThrow [self x y]
  (error "abstract method getCellPositionAtXYNoThrow")
  (values))
(fn GeographicMapInterface.getCellTypeFromMapCellTypeInt [self cellTypeId]
  (error "abstract method getCellTypeFromMapCellTypeInt")
  (values))
(fn GeographicMapInterface.getCellTypeAtXY [self x y]
  (error "abstract method getCellTypeAtXY")
  (values))
(fn GeographicMapInterface.getCellTypeAt [self geographicMapCellPosition]
  (error "abstract method getCellTypeAt")
  (values))
(fn GeographicMapInterface.getGeographicMapCellPositionFactory [self]
  (error "abstract method getGeographicMapCellPositionFactory")
  (values))
(fn GeographicMapInterface.getGeographicMapCellPositionFactoryInterface [self]
  (error "abstract method getGeographicMapCellPositionFactoryInterface")
  (values))
(fn GeographicMapInterface.getForegroundBasicColor [self]
  (error "abstract method getForegroundBasicColor")
  (values))
(fn GeographicMapInterface.getBackgroundBasicColor [self]
  (error "abstract method getBackgroundBasicColor")
  (values))
GeographicMapInterface

