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
;; package org.allbinary.media.graphics.geography.map.racetrack
(var BasicGeographicMapFactory {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.BasicGeographicMapFactory" BasicGeographicMapFactory)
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
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPositionBaseFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory"))
(var GeographicMapCellPositionFactoryInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface"))
(var GeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
(var AllBinaryTiledLayerFactoryInterface (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface"))
(var RaceTrackData (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData"))
(var RaceTrackInfo (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo"))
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
(set BasicGeographicMapFactory.__index BasicGeographicMapFactory)
(set BasicGeographicMapFactory.className "BasicGeographicMapFactory")
(set BasicGeographicMapFactory.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.BasicGeographicMapFactory")
(fn BasicGeographicMapFactory._jinit [self]
  self)
(fn BasicGeographicMapFactory.new []
  (BasicGeographicMapFactory._jinit (setmetatable {} BasicGeographicMapFactory)))
(fn BasicGeographicMapFactory.getInstance [self raceTrackInfo raceTrackData tiledLayerFactoryInterface geographicMapCellPositionFactoryInterface geographicMapCellTypeFactory]
  (BasicGeographicMap.new (: (SmallIntegerSingletonFactory.getInstance) "getAt" (+ (+ ((. (require "allbinary_java") "number_value") (raceTrackInfo:getId) "intValue") 100) 1)) (raceTrackInfo:getName) (raceTrackData:getCellTypeIdToGeographicMapCellTypeArray) (tiledLayerFactoryInterface:getMiniInstance raceTrackData) (. (BasicColorFactory.getInstance) "CLEAR_COLOR") (. (BasicColorFactory.getInstance) "CLEAR_COLOR") geographicMapCellPositionFactoryInterface (GeographicMapCellPositionBaseFactory.new) geographicMapCellTypeFactory))
BasicGeographicMapFactory

