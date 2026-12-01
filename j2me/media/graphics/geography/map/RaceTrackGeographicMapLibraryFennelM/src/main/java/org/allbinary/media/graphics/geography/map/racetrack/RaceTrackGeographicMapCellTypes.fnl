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
(var RaceTrackGeographicMapCellTypes {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes" RaceTrackGeographicMapCellTypes)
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
(var RaceTrackGeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType"))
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
(set RaceTrackGeographicMapCellTypes.__index RaceTrackGeographicMapCellTypes)
(set RaceTrackGeographicMapCellTypes.className "RaceTrackGeographicMapCellTypes")
(set RaceTrackGeographicMapCellTypes.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes")
(fn RaceTrackGeographicMapCellTypes._init_fields [self]
  (if (= self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE nil)
    (do
      (set self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE nil)))
  (if (= self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE nil)
    (do
      (set self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE nil)))
  (if (= self.TOP_LEFT_TURN_ROAD_CELL_TYPE nil)
    (do
      (set self.TOP_LEFT_TURN_ROAD_CELL_TYPE nil)))
  (if (= self.TOP_RIGHT_TURN_ROAD_CELL_TYPE nil)
    (do
      (set self.TOP_RIGHT_TURN_ROAD_CELL_TYPE nil)))
  (if (= self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE nil)
    (do
      (set self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE nil)))
  (if (= self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE nil)
    (do
      (set self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE nil)))
  (if (= self.START_LINE_ROAD_CELL_TYPE nil)
    (do
      (set self.START_LINE_ROAD_CELL_TYPE nil)))
  (if (= self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE nil)
    (do
      (set self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE nil))))
(fn RaceTrackGeographicMapCellTypes.getInstance []
  RaceTrackGeographicMapCellTypes.instance_f)
(fn RaceTrackGeographicMapCellTypes._jinit [self]
  (RaceTrackGeographicMapCellTypes._init_fields self)
  (set self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType.new "Bottom Left Turn" 1 1 0))
  (set self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType.new "Bottom Right Turn" 2 1 0))
  (set self.TOP_LEFT_TURN_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType.new "Top Left Turn" 3 1 0))
  (set self.TOP_RIGHT_TURN_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType.new "Top Right Turne" 4 1 0))
  (set self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType.new "Horizontal Straight" 5 1 0))
  (set self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType.new "Vertical Straight" 6 1 0))
  (set self.START_LINE_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType.new "Start Line" 7 1 0))
  (set self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType.new "Finish Line" 8 1 0))
  self)
(fn RaceTrackGeographicMapCellTypes.new [...]
  (var self (setmetatable {} RaceTrackGeographicMapCellTypes))
  (RaceTrackGeographicMapCellTypes._jinit self ...)
  self)
(set RaceTrackGeographicMapCellTypes.instance_f (RaceTrackGeographicMapCellTypes.new))
RaceTrackGeographicMapCellTypes

