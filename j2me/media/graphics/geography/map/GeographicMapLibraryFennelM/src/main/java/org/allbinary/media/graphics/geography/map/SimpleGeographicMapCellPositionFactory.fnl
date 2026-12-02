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
(var SimpleGeographicMapCellPositionFactory {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory" SimpleGeographicMapCellPositionFactory)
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
(var GeographicMapCellPositionFactoryInterface (require "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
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
(set SimpleGeographicMapCellPositionFactory.__index SimpleGeographicMapCellPositionFactory)
(set SimpleGeographicMapCellPositionFactory.className "SimpleGeographicMapCellPositionFactory")
(set SimpleGeographicMapCellPositionFactory.javaClassName "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory")
(set SimpleGeographicMapCellPositionFactory.java_implements " GeographicMapCellPositionFactoryInterface ")
(do
  (set SimpleGeographicMapCellPositionFactory.java_interfaces (fn []
      [GeographicMapCellPositionFactoryInterface])))
(fn SimpleGeographicMapCellPositionFactory._jinit [self]
  self)
(fn SimpleGeographicMapCellPositionFactory.new []
  (SimpleGeographicMapCellPositionFactory._jinit (setmetatable {} SimpleGeographicMapCellPositionFactory)))
(fn SimpleGeographicMapCellPositionFactory.getInstance [self geographicMapInterface i_column i_row columns rows width height]
  (GeographicMapCellPosition.new i_column i_row columns rows width height))
(set SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION (GeographicMapCellPosition.new (- 1) (- 1) (- 1) (- 1) (- 1) (- 1)))
SimpleGeographicMapCellPositionFactory

