;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
(var NullRaceTrackGeographicMap {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap" NullRaceTrackGeographicMap)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var Layer (java_lazy "org.allbinary.layer.Layer"))
(var BasicGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellPositionFactoryInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var RaceTrackGeographicMapInterface (require "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface"))
(var RaceTrackData (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData"))
(var RaceTrackInfo (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set NullRaceTrackGeographicMap.__index NullRaceTrackGeographicMap)
(set NullRaceTrackGeographicMap.className "NullRaceTrackGeographicMap")
(set NullRaceTrackGeographicMap.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap")
(set NullRaceTrackGeographicMap.java_implements " RaceTrackGeographicMapInterface ")
(do
  (set NullRaceTrackGeographicMap.java_interfaces (fn []
      [RaceTrackGeographicMapInterface])))
(fn NullRaceTrackGeographicMap._jinit [self]
  self)
(fn NullRaceTrackGeographicMap.new []
  (NullRaceTrackGeographicMap._jinit (setmetatable {} NullRaceTrackGeographicMap)))
(fn NullRaceTrackGeographicMap.getId [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getName [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.reset [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getAllBinaryTiledLayer [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getCellPositionsAt [self layer currentCellPositionArray cellPositionArray]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getCellPositionAtXY [self x y]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getCellPositionAtXYNoThrow [self x y]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getCellTypeFromMapCellTypeInt [self cellTypeId]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getCellTypeAtXY [self x y]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getCellTypeAt [self geographicMapCellPosition]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getGeographicMapCellPositionFactory [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getGeographicMapCellPositionFactoryInterface [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getForegroundBasicColor [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getBackgroundBasicColor [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getRaceTrackInfo [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.setRaceTrackInfo [self aRaceTrackInfo]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.getRaceTrackData [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullRaceTrackGeographicMap.setRaceTrackData [self raceTrackData]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP (NullRaceTrackGeographicMap.new))
NullRaceTrackGeographicMap

