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
(var RaceTrackGeographicMapCellTypeFactory {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory" RaceTrackGeographicMapCellTypeFactory)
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
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapCellTypeFactory (require "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
(var RaceTrackGeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType"))
(var RaceTrackGeographicMapCellTypes (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set RaceTrackGeographicMapCellTypeFactory.__index RaceTrackGeographicMapCellTypeFactory)
(set RaceTrackGeographicMapCellTypeFactory.className "RaceTrackGeographicMapCellTypeFactory")
(set RaceTrackGeographicMapCellTypeFactory.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory")
(setmetatable RaceTrackGeographicMapCellTypeFactory {"__index" GeographicMapCellTypeFactory})
(fn RaceTrackGeographicMapCellTypeFactory._init_fields [self]
  (set self.EMPTY_CELL_TYPE (GeographicMapCellType.new 0 (- 1)))
  (set self.EASY_CELL_TYPE self.EMPTY_CELL_TYPE)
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
      (set self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE nil)))
  (set self.FINISH_LINE_ROAD_CELL_TYPE GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE))
(fn RaceTrackGeographicMapCellTypeFactory.getInstance []
  RaceTrackGeographicMapCellTypeFactory.instanceC)
(fn RaceTrackGeographicMapCellTypeFactory._jinit [self]
  (java_super_init GeographicMapCellTypeFactory self)
  (RaceTrackGeographicMapCellTypeFactory._init_fields self)
  (var raceTrackGeographicMapCellTypes (RaceTrackGeographicMapCellTypes.getInstance))
  (set self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE)
  (set self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE)
  (set self.TOP_LEFT_TURN_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE)
  (set self.TOP_RIGHT_TURN_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE)
  (set self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)
  (set self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE)
  (set self.START_LINE_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE)
  (set self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE)
  self)
(fn RaceTrackGeographicMapCellTypeFactory.new [...]
  (var self (setmetatable {} RaceTrackGeographicMapCellTypeFactory))
  (RaceTrackGeographicMapCellTypeFactory._jinit self ...)
  self)
(fn RaceTrackGeographicMapCellTypeFactory.getStartType [self]
  (self.START_LINE_ROAD_CELL_TYPE:getType))
(java_overload RaceTrackGeographicMapCellTypeFactory "getStartType" 0)
(fn RaceTrackGeographicMapCellTypeFactory.getEndType [self]
  (self.FINISH_LINE_ROAD_CELL_TYPE:getType))
(java_overload RaceTrackGeographicMapCellTypeFactory "getEndType" 0)
(fn RaceTrackGeographicMapCellTypeFactory.getEmptyType [self]
  (self.EMPTY_CELL_TYPE:getType))
(java_overload RaceTrackGeographicMapCellTypeFactory "getEmptyType" 0)
(fn RaceTrackGeographicMapCellTypeFactory.isPath [self cellType]
  (if (and (not (rawequal cellType self.EMPTY_CELL_TYPE)) (not (rawequal cellType self.EASY_CELL_TYPE)))
    (do
      true)
    (do
      false)))
(do
  (java_overload RaceTrackGeographicMapCellTypeFactory "isPath" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellType"))))))
(set RaceTrackGeographicMapCellTypeFactory.instanceC (RaceTrackGeographicMapCellTypeFactory.new))
RaceTrackGeographicMapCellTypeFactory

