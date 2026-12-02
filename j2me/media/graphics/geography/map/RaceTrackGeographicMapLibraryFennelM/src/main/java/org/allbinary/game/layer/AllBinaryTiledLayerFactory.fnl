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
;; package org.allbinary.game.layer
(var AllBinaryTiledLayerFactory {})
(tset package.loaded "org.allbinary.game.layer.AllBinaryTiledLayerFactory" AllBinaryTiledLayerFactory)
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
(var TiledLayer (java_lazy "javax.microedition.lcdui.game.TiledLayer"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var AllBinaryTiledLayerFactoryInterface (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface"))
(var RaceTrackData (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData"))
(var RaceTrackInfo (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo"))
(var TiledLayerFactory (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory"))
(var AllBinaryJ2METiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryJ2METiledLayer"))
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
(set AllBinaryTiledLayerFactory.__index AllBinaryTiledLayerFactory)
(set AllBinaryTiledLayerFactory.className "AllBinaryTiledLayerFactory")
(set AllBinaryTiledLayerFactory.javaClassName "org.allbinary.game.layer.AllBinaryTiledLayerFactory")
(set AllBinaryTiledLayerFactory.java_implements " AllBinaryTiledLayerFactoryInterface ")
(do
  (set AllBinaryTiledLayerFactory.java_interfaces (fn []
      [AllBinaryTiledLayerFactoryInterface])))
(fn AllBinaryTiledLayerFactory._jinit [self]
  self)
(fn AllBinaryTiledLayerFactory.new []
  (AllBinaryTiledLayerFactory._jinit (setmetatable {} AllBinaryTiledLayerFactory)))
(fn AllBinaryTiledLayerFactory.getInstance [self raceTrackInfo raceTrackData]
  (var allbinaryTiledLayer nil)
  (var tiledLayer (: (TiledLayerFactory.new) "getInstance" raceTrackData))
  (set allbinaryTiledLayer (AllBinaryJ2METiledLayer.new (raceTrackData:getId) tiledLayer (raceTrackData:getMapArray) ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "RED") "intValue")))
  (allbinaryTiledLayer:setCells (raceTrackData:getMapArray))
  allbinaryTiledLayer)
(fn AllBinaryTiledLayerFactory.getMiniInstance [self raceTrackData]
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var tiledLayer (: (TiledLayerFactory.new) "getMiniInstance" raceTrackData))
  (var allbinaryTiledLayer (AllBinaryJ2METiledLayer.new (smallIntegerSingletonFactory:getAt (+ (+ ((. (require "allbinary_java") "number_value") (raceTrackData:getId) "intValue") 100) 1)) tiledLayer (raceTrackData:getMapArray) ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "RED") "intValue")))
  (allbinaryTiledLayer:setCells (raceTrackData:getMapArray))
  allbinaryTiledLayer)
AllBinaryTiledLayerFactory

