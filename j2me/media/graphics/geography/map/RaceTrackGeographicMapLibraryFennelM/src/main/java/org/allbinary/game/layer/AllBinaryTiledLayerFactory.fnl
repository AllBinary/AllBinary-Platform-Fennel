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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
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
  (var allbinaryTiledLayer (AllBinaryJ2METiledLayer.new (smallIntegerSingletonFactory:getAt (- (band (+ (+ (+ ((. (require "allbinary_java") "number_value") (raceTrackData:getId) "intValue") 100) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)) tiledLayer (raceTrackData:getMapArray) ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "RED") "intValue")))
  (allbinaryTiledLayer:setCells (raceTrackData:getMapArray))
  allbinaryTiledLayer)
AllBinaryTiledLayerFactory

