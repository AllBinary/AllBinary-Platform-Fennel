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
(var RaceTrackFrictionProperties {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties" RaceTrackFrictionProperties)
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
(var FrictionData (java_lazy "org.allbinary.game.physics.friction.FrictionData"))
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
(set RaceTrackFrictionProperties.__index RaceTrackFrictionProperties)
(set RaceTrackFrictionProperties.className "RaceTrackFrictionProperties")
(set RaceTrackFrictionProperties.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties")
(fn RaceTrackFrictionProperties._init_fields [self]
  (if (= self.ROAD_FRICTION_NOMINATOR nil)
    (do
      (set self.ROAD_FRICTION_NOMINATOR 0)))
  (if (= self.GROUND_FRICTION_NOMINATOR nil)
    (do
      (set self.GROUND_FRICTION_NOMINATOR 0))))
(fn RaceTrackFrictionProperties._jinit [self roadFriction groundFriction]
  (RaceTrackFrictionProperties._init_fields self)
  (set self.ROAD_FRICTION_NOMINATOR (- (FrictionData.getFrictionDenominator) roadFriction))
  (set self.GROUND_FRICTION_NOMINATOR (- (FrictionData.getFrictionDenominator) groundFriction))
  self)
(fn RaceTrackFrictionProperties.new [...]
  (var self (setmetatable {} RaceTrackFrictionProperties))
  (RaceTrackFrictionProperties._jinit self ...)
  self)
(fn RaceTrackFrictionProperties.getRoadFrictionNominator [self]
  self.ROAD_FRICTION_NOMINATOR)
(fn RaceTrackFrictionProperties.getGroundFrictionNominator [self]
  self.GROUND_FRICTION_NOMINATOR)
RaceTrackFrictionProperties

