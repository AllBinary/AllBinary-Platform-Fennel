;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CustomMapGenerator {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator" CustomMapGenerator)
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
(var AdvancedRTSGameLayer (java_lazy "org.allbinary.game.layer.AdvancedRTSGameLayer"))
(var WaypointLayer (java_lazy "org.allbinary.game.layer.waypoint.WaypointLayer"))
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var BasicGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"))
(var GeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
(var DropCellPositionHistory (java_lazy "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"))
(var CustomMapGeneratorBase (require "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase"))
(var RaceTrackGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap"))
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
(set CustomMapGenerator.__index CustomMapGenerator)
(set CustomMapGenerator.className "CustomMapGenerator")
(set CustomMapGenerator.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator")
(setmetatable CustomMapGenerator {"__index" CustomMapGeneratorBase})
(fn CustomMapGenerator._init_fields [self]
  (if (= self.customMapArray nil)
    (do
      (set self.customMapArray nil)))
  (if (= self.raceTrackGeographicMap nil)
    (do
      (set self.raceTrackGeographicMap nil)))
  (if (= self.geographicMapCellTypeFactory nil)
    (do
      (set self.geographicMapCellTypeFactory nil)))
  (set self.dropCellPositionHistory (DropCellPositionHistory.getInstance)))
(fn CustomMapGenerator._jinit [self raceTrackGeographicMap]
  (java_super_init CustomMapGeneratorBase self)
  (CustomMapGenerator._init_fields self)
  (set self.raceTrackGeographicMap raceTrackGeographicMap)
  (set self.geographicMapCellTypeFactory (self.raceTrackGeographicMap:getGeographicMapCellTypeFactory))
  (var mapArray (: (raceTrackGeographicMap:getRaceTrackData) "getMapArray"))
  (var size2 (or (. (. mapArray 1) "n") (length (. mapArray 1))))
  (set self.customMapArray (java_new_array 0 (or mapArray.n (length mapArray)) size2))
  (if (or (not (rawequal (or mapArray.n (length mapArray)) (or self.customMapArray.n (length self.customMapArray)))) (not (rawequal (or (. (. mapArray 1) "n") (length (. mapArray 1))) (or (. (. self.customMapArray 1) "n") (length (. self.customMapArray 1))))))
    (do
      (error ((. (require "java.lang.Exception") "new") "Array Incorrect") 0)))
  self)
(fn CustomMapGenerator.new [...]
  (var self (setmetatable {} CustomMapGenerator))
  (CustomMapGenerator._jinit self ...)
  self)
(fn CustomMapGenerator.copyMapIntoCustomMap [self]
  (var mapArray (: (self.raceTrackGeographicMap:getRaceTrackData) "getMapArray"))
  (var startIndex2 (- (or (. (. mapArray 1) "n") (length (. mapArray 1))) 1))
  (for [index (- (or mapArray.n (length mapArray)) 1) 0 (- 1)]
    (for [index2 startIndex2 0 (- 1)]
      (tset (. self.customMapArray (+ index 1)) (+ index2 1) (self:getCustomType index2 index (. (. mapArray (+ index 1)) (+ index2 1)))))))
(java_overload CustomMapGenerator "copyMapIntoCustomMap" 0)
(fn CustomMapGenerator.getCustomType [self column row currentType]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (var emptyType (self.geographicMapCellTypeFactory:getEmptyType))
  (var geographicMapCellPositionFactory (self.raceTrackGeographicMap:getGeographicMapCellPositionFactory))
  (var cellPosition (geographicMapCellPositionFactory:getAt column row))
  (if (self.dropCellPositionHistory:isCellPositionWithDrop cellPosition)
    (do
      (var layer (self.dropCellPositionHistory:getLayerInterface cellPosition))
      (if (rawequal layer AllBinaryLayer.NULL_ALLBINARY_LAYER)
        (do
          (set jf_ret_33 true) (set jf_val_33 emptyType)))
      (when (not jf_ret_33)
        (var rtsLayer layer)
        (if (not (pick-values 1 (rawequal (rtsLayer:getType) (WaypointLayer.getStaticType))))
          (do
            (set jf_ret_33 true) (set jf_val_33 emptyType))))))
  (if jf_ret_33 jf_val_33
    (do
    currentType)))
(do
  (java_overload CustomMapGenerator "getCustomType" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn CustomMapGenerator.getCustomMapArray [self]
  self.customMapArray)
(java_overload CustomMapGenerator "getCustomMapArray" 0)
CustomMapGenerator

