;; Generated Code Do Not Modify
;; package org.allbinary.media.graphics.geography.map.racetrack
(var AllBinaryTiledLayerFactoryInterface {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface" AllBinaryTiledLayerFactoryInterface)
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
(set AllBinaryTiledLayerFactoryInterface.__index AllBinaryTiledLayerFactoryInterface)
(set AllBinaryTiledLayerFactoryInterface.className "AllBinaryTiledLayerFactoryInterface")
(set AllBinaryTiledLayerFactoryInterface.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface")
(fn AllBinaryTiledLayerFactoryInterface.getInstance [self raceTrackInfo raceTrackData]
  (error "abstract method getInstance")
  (values))
(fn AllBinaryTiledLayerFactoryInterface.getMiniInstance [self raceTrackData]
  (error "abstract method getMiniInstance")
  (values))
AllBinaryTiledLayerFactoryInterface

