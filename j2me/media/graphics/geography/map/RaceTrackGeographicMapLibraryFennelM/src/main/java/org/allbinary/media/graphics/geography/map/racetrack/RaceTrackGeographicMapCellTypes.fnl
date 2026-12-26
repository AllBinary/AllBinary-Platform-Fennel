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
(var RaceTrackGeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType"))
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

