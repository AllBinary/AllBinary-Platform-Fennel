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
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.geological.resources
(var GeologicalGeographicMapCellPositionFactory {})
(tset package.loaded "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory" GeologicalGeographicMapCellPositionFactory)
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
(var MyRandomFactory (java_lazy "org.allbinary.game.rand.MyRandomFactory"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellPositionFactoryInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface"))
(var GeologicalGeographicMapCellPosition (java_lazy "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition"))
(var GeologicalResource (java_lazy "org.allbinary.game.layer.geological.resources.GeologicalResource"))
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
(set GeologicalGeographicMapCellPositionFactory.__index GeologicalGeographicMapCellPositionFactory)
(set GeologicalGeographicMapCellPositionFactory.className "GeologicalGeographicMapCellPositionFactory")
(set GeologicalGeographicMapCellPositionFactory.javaClassName "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory")
(set GeologicalGeographicMapCellPositionFactory.java_implements " GeographicMapCellPositionFactoryInterface ")
(do
  (set GeologicalGeographicMapCellPositionFactory.java_interfaces (fn []
      [GeographicMapCellPositionFactoryInterface])))
(fn GeologicalGeographicMapCellPositionFactory._init_fields [self]
  (if (= self.resourcePerMapCellType nil)
    (do
      (set self.resourcePerMapCellType nil))))
(fn GeologicalGeographicMapCellPositionFactory._jinit [self resourcePerMapCellType]
  (GeologicalGeographicMapCellPositionFactory._init_fields self)
  (set self.resourcePerMapCellType resourcePerMapCellType)
  self)
(fn GeologicalGeographicMapCellPositionFactory.new [...]
  (var self (setmetatable {} GeologicalGeographicMapCellPositionFactory))
  (GeologicalGeographicMapCellPositionFactory._jinit self ...)
  self)
(fn GeologicalGeographicMapCellPositionFactory.getInstance [self geographicMapInterface i_column i_row columns rows width height]
  (var tiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (var resources (+ (. self.resourcePerMapCellType (+ (tiledLayer:getCell i_column i_row) 1)) (: (MyRandomFactory.getInstance) "getAbsoluteNextInt" 1000)))
  (GeologicalGeographicMapCellPosition.new i_column i_row columns rows width height (GeologicalResource.new resources)))
GeologicalGeographicMapCellPositionFactory

