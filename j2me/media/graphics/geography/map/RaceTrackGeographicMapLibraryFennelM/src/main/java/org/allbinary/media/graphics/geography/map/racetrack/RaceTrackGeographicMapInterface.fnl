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
(var RaceTrackGeographicMapInterface {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface" RaceTrackGeographicMapInterface)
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
(var GeographicMapInterface (require "org.allbinary.media.graphics.geography.map.GeographicMapInterface"))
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
(set RaceTrackGeographicMapInterface.__index RaceTrackGeographicMapInterface)
(set RaceTrackGeographicMapInterface.className "RaceTrackGeographicMapInterface")
(set RaceTrackGeographicMapInterface.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface")
(setmetatable RaceTrackGeographicMapInterface {"__index" GeographicMapInterface})
(do
  (set RaceTrackGeographicMapInterface.java_interfaces (fn []
      [GeographicMapInterface])))
(fn RaceTrackGeographicMapInterface.getRaceTrackInfo [self]
  (error "abstract method getRaceTrackInfo")
  (values))
(fn RaceTrackGeographicMapInterface.setRaceTrackInfo [self aRaceTrackInfo]
  (error "abstract method setRaceTrackInfo")
  (values))
(fn RaceTrackGeographicMapInterface.getRaceTrackData [self]
  (error "abstract method getRaceTrackData")
  (values))
(fn RaceTrackGeographicMapInterface.setRaceTrackData [self raceTrackData]
  (error "abstract method setRaceTrackData")
  (values))
RaceTrackGeographicMapInterface

