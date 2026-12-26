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
;; package org.allbinary.media.graphics.geography.map.racetrack.drop
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var RaceTrackRandomDropCellPositionGenerator {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackRandomDropCellPositionGenerator" RaceTrackRandomDropCellPositionGenerator)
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
(var PickedUpLayerInterfaceFactoryInterface (java_lazy "org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var DropLayerFactory (java_lazy "org.allbinary.game.layer.drop.DropLayerFactory"))
(var PickupLayerCircularStaticPool (java_lazy "org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool"))
(var RaceTrackPickupLayer (java_lazy "org.allbinary.game.layer.pickup.RaceTrackPickupLayer"))
(var MyRandomFactory (java_lazy "org.allbinary.game.rand.MyRandomFactory"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var RaceTrackDropCellPositionGenerator (require "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator"))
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
        (var jf_ret_15 false)
        (var jf_val_15 nil)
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
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set RaceTrackRandomDropCellPositionGenerator.__index RaceTrackRandomDropCellPositionGenerator)
(set RaceTrackRandomDropCellPositionGenerator.className "RaceTrackRandomDropCellPositionGenerator")
(set RaceTrackRandomDropCellPositionGenerator.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackRandomDropCellPositionGenerator")
(setmetatable RaceTrackRandomDropCellPositionGenerator {"__index" RaceTrackDropCellPositionGenerator})
(fn RaceTrackRandomDropCellPositionGenerator._init_fields [self]
  (set self.myRandomFactory_pRaceTrackRandomDropCellPositionGenerator (MyRandomFactory.getInstance))
  (set self.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator 3)
  (set self.totalCells_pRaceTrackRandomDropCellPositionGenerator (- (band (+ (* self.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator self.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.rowArray_pRaceTrackRandomDropCellPositionGenerator {"jt" "I" 1 0 2 1 3 2 4 0 5 1 6 2 7 0 8 1 9 2})
  (set self.columnArray_pRaceTrackRandomDropCellPositionGenerator {"jt" "I" 1 0 2 0 3 0 4 1 5 1 6 1 7 2 8 2 9 2})
  (if (= self.cellWidth_pRaceTrackRandomDropCellPositionGenerator nil)
    (do
      (set self.cellWidth_pRaceTrackRandomDropCellPositionGenerator 0)))
  (if (= self.cellHeight_pRaceTrackRandomDropCellPositionGenerator nil)
    (do
      (set self.cellHeight_pRaceTrackRandomDropCellPositionGenerator 0))))
(fn RaceTrackRandomDropCellPositionGenerator.getInstance []
  RaceTrackRandomDropCellPositionGenerator.SINGLETON)
(fn RaceTrackRandomDropCellPositionGenerator._jinit [self]
  (java_super_init RaceTrackDropCellPositionGenerator self)
  (RaceTrackRandomDropCellPositionGenerator._init_fields self)
  self)
(fn RaceTrackRandomDropCellPositionGenerator.new [...]
  (var self (setmetatable {} RaceTrackRandomDropCellPositionGenerator))
  (RaceTrackRandomDropCellPositionGenerator._jinit self ...)
  self)
(fn RaceTrackRandomDropCellPositionGenerator.update [self allBinaryGameLayerManager geographicMapInterface]
  ((java_super RaceTrackDropCellPositionGenerator "update" 2) self allBinaryGameLayerManager geographicMapInterface)
  (var tiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (set self.cellWidth_pRaceTrackRandomDropCellPositionGenerator (java_idiv (tiledLayer:getCellWidth) self.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator))
  (set self.cellHeight_pRaceTrackRandomDropCellPositionGenerator (java_idiv (tiledLayer:getCellHeight) self.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator)))
(do
  (java_overload RaceTrackRandomDropCellPositionGenerator "update" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "BasicGeographicMap")))) "ClassOrInterfaceType:AllBinaryGameLayerManager,ClassOrInterfaceType:BasicGeographicMap"))
(fn RaceTrackRandomDropCellPositionGenerator.drop [self allBinaryLayerManager index]
  (var geographicMapCellPosition (: (. self "list") "get" index))
  (var point (geographicMapCellPosition:getPoint))
  (var randomCell (self.myRandomFactory_pRaceTrackRandomDropCellPositionGenerator:getAbsoluteNextInt self.totalCells_pRaceTrackRandomDropCellPositionGenerator))
  (var row (. self.rowArray_pRaceTrackRandomDropCellPositionGenerator (+ randomCell 1)))
  (var column (. self.columnArray_pRaceTrackRandomDropCellPositionGenerator (+ randomCell 1)))
  (var x (- (band (+ (+ (point:getX) (* row self.cellWidth_pRaceTrackRandomDropCellPositionGenerator)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var y (- (band (+ (+ (point:getY) (* column self.cellHeight_pRaceTrackRandomDropCellPositionGenerator)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var pickedUpLayerInterfaceFactory (: (DropLayerFactory.getInstance) "getRandomInstance"))
  (var tiledLayer (self.raceTrackGeographicMap:getAllBinaryTiledLayer))
  (var pickupLayer (: (PickupLayerCircularStaticPool.getInstance) "getInstanceXYZ" pickedUpLayerInterfaceFactory x y (- (band (+ (+ (tiledLayer:getZP) 3) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (pickupLayer:setTiledLayer tiledLayer)
  (allBinaryLayerManager:append pickupLayer)
  (values))
(do
  (java_overload RaceTrackRandomDropCellPositionGenerator "drop" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:AllBinaryLayerManager,INT:"))
(set RaceTrackRandomDropCellPositionGenerator.SINGLETON (RaceTrackRandomDropCellPositionGenerator.new))
RaceTrackRandomDropCellPositionGenerator

