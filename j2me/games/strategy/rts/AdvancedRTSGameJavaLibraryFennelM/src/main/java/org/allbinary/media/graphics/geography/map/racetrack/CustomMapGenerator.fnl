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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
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
  (if jf_ret_17 jf_val_17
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_24 false)
        (var jf_val_24 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_25 false)
                (while (and (not (or jf_brk_25 jf_ret_24)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_24 true) (set jf_val_24 false)))
                      (when (not jf_ret_24)
                        (set jf_brk_25 true))))
                  (when (not (or jf_brk_25 jf_ret_24))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_24 jf_val_24
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(set CustomMapGenerator.__index CustomMapGenerator)
(set CustomMapGenerator.className "CustomMapGenerator")
(set CustomMapGenerator.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator")
(setmetatable CustomMapGenerator {"__index" CustomMapGeneratorBase})
(fn CustomMapGenerator._init_fields [self]
  (if (= self.customMapArray_pCustomMapGenerator nil)
    (do
      (set self.customMapArray_pCustomMapGenerator nil)))
  (if (= self.raceTrackGeographicMap_pCustomMapGenerator nil)
    (do
      (set self.raceTrackGeographicMap_pCustomMapGenerator nil)))
  (if (= self.geographicMapCellTypeFactory_pCustomMapGenerator nil)
    (do
      (set self.geographicMapCellTypeFactory_pCustomMapGenerator nil)))
  (set self.dropCellPositionHistory_pCustomMapGenerator (DropCellPositionHistory.getInstance)))
(fn CustomMapGenerator._jinit [self raceTrackGeographicMap]
  (java_super_init CustomMapGeneratorBase self)
  (CustomMapGenerator._init_fields self)
  (set self.raceTrackGeographicMap_pCustomMapGenerator raceTrackGeographicMap)
  (set self.geographicMapCellTypeFactory_pCustomMapGenerator (self.raceTrackGeographicMap_pCustomMapGenerator:getGeographicMapCellTypeFactory))
  (var mapArray (: (raceTrackGeographicMap:getRaceTrackData) "getMapArray"))
  (var size2 (or (. (. mapArray 1) "n") (length (. mapArray 1))))
  (set self.customMapArray_pCustomMapGenerator (java_new_array 0 (or mapArray.n (length mapArray)) size2))
  (if (or (not (rawequal (or mapArray.n (length mapArray)) (or self.customMapArray_pCustomMapGenerator.n (length self.customMapArray_pCustomMapGenerator)))) (not (rawequal (or (. (. mapArray 1) "n") (length (. mapArray 1))) (or (. (. self.customMapArray_pCustomMapGenerator 1) "n") (length (. self.customMapArray_pCustomMapGenerator 1))))))
    (do
      (error ((. (require "java.lang.Exception") "new") "Array Incorrect") 0)))
  self)
(fn CustomMapGenerator.new [...]
  (var self (setmetatable {} CustomMapGenerator))
  (CustomMapGenerator._jinit self ...)
  self)
(fn CustomMapGenerator.copyMapIntoCustomMap [self]
  (var mapArray (: (self.raceTrackGeographicMap_pCustomMapGenerator:getRaceTrackData) "getMapArray"))
  (var startIndex2 (- (or (. (. mapArray 1) "n") (length (. mapArray 1))) 1))
  (for [index (- (or mapArray.n (length mapArray)) 1) 0 (- 1)]
    (for [index2 startIndex2 0 (- 1)]
      (tset (. self.customMapArray_pCustomMapGenerator (+ index 1)) (+ index2 1) (self:getCustomType index2 index (. (. mapArray (+ index 1)) (+ index2 1)))))))
(java_overload CustomMapGenerator "copyMapIntoCustomMap" 0 nil "")
(fn CustomMapGenerator.getCustomType [self column row currentType]
  (var jf_ret_43 false)
  (var jf_val_43 nil)
  (var emptyType (self.geographicMapCellTypeFactory_pCustomMapGenerator:getEmptyType))
  (var geographicMapCellPositionFactory (self.raceTrackGeographicMap_pCustomMapGenerator:getGeographicMapCellPositionFactory))
  (var cellPosition (geographicMapCellPositionFactory:getAt column row))
  (if (self.dropCellPositionHistory_pCustomMapGenerator:isCellPositionWithDrop cellPosition)
    (do
      (var layer (self.dropCellPositionHistory_pCustomMapGenerator:getLayerInterface cellPosition))
      (if (rawequal layer AllBinaryLayer.NULL_ALLBINARY_LAYER)
        (do
          (set jf_ret_43 true) (set jf_val_43 emptyType)))
      (when (not jf_ret_43)
        (var rtsLayer layer)
        (if (not (pick-values 1 (rawequal (rtsLayer:getType) (WaypointLayer.getStaticType))))
          (do
            (set jf_ret_43 true) (set jf_val_43 emptyType))))))
  (if jf_ret_43 jf_val_43
    (do
    currentType)))
(do
  (java_overload CustomMapGenerator "getCustomType" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn CustomMapGenerator.getCustomMapArray [self]
  self.customMapArray_pCustomMapGenerator)
(java_overload CustomMapGenerator "getCustomMapArray" 0 nil "")
CustomMapGenerator

