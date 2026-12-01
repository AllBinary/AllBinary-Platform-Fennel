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
(var RaceTrackInfo {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo" RaceTrackInfo)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var RaceTrackFrictionProperties (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties"))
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
(set RaceTrackInfo.__index RaceTrackInfo)
(set RaceTrackInfo.className "RaceTrackInfo")
(set RaceTrackInfo.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo")
(fn RaceTrackInfo._init_fields [self]
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.raceTrackFrictionProperties nil)
    (do
      (set self.raceTrackFrictionProperties nil)))
  (if (= self.foregroundBasicColor nil)
    (do
      (set self.foregroundBasicColor nil)))
  (if (= self.backgroundBasicColor nil)
    (do
      (set self.backgroundBasicColor nil)))
  (if (= self.qualifyTime nil)
    (do
      (set self.qualifyTime 0)))
  (if (= self.worstContinuePosition nil)
    (do
      (set self.worstContinuePosition 0)))
  (if (= self.totalLaps nil)
    (do
      (set self.totalLaps 0))))
(fn RaceTrackInfo._jinit [self id name raceTrackFrictionProperties foregroundBasicColor backgroundBasicColor qualifyTime worstContinuePosition totalLaps]
  (RaceTrackInfo._init_fields self)
  (set self.id id)
  (set self.name_f name)
  (set self.raceTrackFrictionProperties raceTrackFrictionProperties)
  (set self.backgroundBasicColor backgroundBasicColor)
  (set self.foregroundBasicColor foregroundBasicColor)
  (set self.qualifyTime qualifyTime)
  (set self.worstContinuePosition worstContinuePosition)
  (set self.totalLaps totalLaps)
  self)
(fn RaceTrackInfo.new [...]
  (var self (setmetatable {} RaceTrackInfo))
  (RaceTrackInfo._jinit self ...)
  self)
(fn RaceTrackInfo.getId [self]
  self.id)
(fn RaceTrackInfo.setId [self id]
  (set self.id id))
(fn RaceTrackInfo.getName [self]
  self.name_f)
(fn RaceTrackInfo.setName [self name]
  (set self.name_f name))
(fn RaceTrackInfo.getQualifyTime [self]
  self.qualifyTime)
(fn RaceTrackInfo.setQualifyTime [self qualifyTime]
  (set self.qualifyTime qualifyTime))
(fn RaceTrackInfo.getWorstContinuePosition [self]
  self.worstContinuePosition)
(fn RaceTrackInfo.setWorstContinuePosition [self worstContinuePosition]
  (set self.worstContinuePosition worstContinuePosition))
(fn RaceTrackInfo.getTotalLaps [self]
  self.totalLaps)
(fn RaceTrackInfo.setTotalLaps [self totalLaps]
  (set self.totalLaps totalLaps))
(fn RaceTrackInfo.getForegroundBasicColor [self]
  self.foregroundBasicColor)
(fn RaceTrackInfo.setForegroundBasicColor [self foregroundBasicColor]
  (set self.foregroundBasicColor foregroundBasicColor))
(fn RaceTrackInfo.getBackgroundBasicColor [self]
  self.backgroundBasicColor)
(fn RaceTrackInfo.setBackgroundBasicColor [self backgroundBasicColor]
  (set self.backgroundBasicColor backgroundBasicColor))
(fn RaceTrackInfo.getRaceTrackFrictionProperties [self]
  self.raceTrackFrictionProperties)
(fn RaceTrackInfo.setRaceTrackFrictionProperties [self raceTrackFrictionProperties]
  (set self.raceTrackFrictionProperties raceTrackFrictionProperties))
RaceTrackInfo

