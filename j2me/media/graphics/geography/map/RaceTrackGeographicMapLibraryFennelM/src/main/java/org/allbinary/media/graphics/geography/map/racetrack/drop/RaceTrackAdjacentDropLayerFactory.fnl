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
;; package org.allbinary.media.graphics.geography.map.racetrack.drop
(var RaceTrackAdjacentDropLayerFactory {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropLayerFactory" RaceTrackAdjacentDropLayerFactory)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var LayerInterfaceFactoryInterface (java_lazy "org.allbinary.layer.LayerInterfaceFactoryInterface"))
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
(set RaceTrackAdjacentDropLayerFactory.__index RaceTrackAdjacentDropLayerFactory)
(set RaceTrackAdjacentDropLayerFactory.className "RaceTrackAdjacentDropLayerFactory")
(set RaceTrackAdjacentDropLayerFactory.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropLayerFactory")
(fn RaceTrackAdjacentDropLayerFactory._init_fields [self]
  (tset self "list" (BasicArrayListD.new))
  (set self.basicArrayListUtil (BasicArrayListUtil.getInstance)))
(fn RaceTrackAdjacentDropLayerFactory._jinit [self]
  (RaceTrackAdjacentDropLayerFactory._init_fields self)
  self)
(fn RaceTrackAdjacentDropLayerFactory.new [...]
  (var self (setmetatable {} RaceTrackAdjacentDropLayerFactory))
  (RaceTrackAdjacentDropLayerFactory._jinit self ...)
  self)
(fn RaceTrackAdjacentDropLayerFactory.clear [self]
  (: (. self "list") "clear")
  (values))
(fn RaceTrackAdjacentDropLayerFactory.getInstance []
  RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY)
(fn RaceTrackAdjacentDropLayerFactory.getSize [self]
  (: (. self "list") "size"))
(fn RaceTrackAdjacentDropLayerFactory.getRandomInstance [self]
  (self.basicArrayListUtil:getRandom (. self "list")))
(fn RaceTrackAdjacentDropLayerFactory.add [self layerInterfaceFactoryInterface]
  (: (. self "list") "add" layerInterfaceFactoryInterface)
  (values))
(set RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY (RaceTrackAdjacentDropLayerFactory.new))
RaceTrackAdjacentDropLayerFactory

