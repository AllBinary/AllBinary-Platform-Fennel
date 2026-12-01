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
;; package org.allbinary.game.layer
(var GeographicMapCellPositionAreaInterface {})
(tset package.loaded "org.allbinary.game.layer.GeographicMapCellPositionAreaInterface" GeographicMapCellPositionAreaInterface)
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
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set GeographicMapCellPositionAreaInterface.__index GeographicMapCellPositionAreaInterface)
(set GeographicMapCellPositionAreaInterface.className "GeographicMapCellPositionAreaInterface")
(set GeographicMapCellPositionAreaInterface.javaClassName "org.allbinary.game.layer.GeographicMapCellPositionAreaInterface")
(fn GeographicMapCellPositionAreaInterface.getNextSurroundingGeographicMapCellPosition [self]
  (error "abstract method getNextSurroundingGeographicMapCellPosition")
  (values))
(fn GeographicMapCellPositionAreaInterface.getOccupyingGeographicMapCellPositionList [self]
  (error "abstract method getOccupyingGeographicMapCellPositionList")
  (values))
(fn GeographicMapCellPositionAreaInterface.getSurroundingGeographicMapCellPositionList [self]
  (error "abstract method getSurroundingGeographicMapCellPositionList")
  (values))
(fn GeographicMapCellPositionAreaInterface.update [self geographicMapInterface]
  (error "abstract method update")
  (values))
GeographicMapCellPositionAreaInterface

