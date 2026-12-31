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
(var RaceTrackAdjacentDropCellPositionGenerator {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropCellPositionGenerator" RaceTrackAdjacentDropCellPositionGenerator)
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
(var GroupCommonFactory (java_lazy "org.allbinary.game.identification.GroupCommonFactory"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var BasicGroupFactory (java_lazy "org.allbinary.game.identification.BasicGroupFactory"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var LayerCoveringCellPositionsUtil (java_lazy "org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var BasicGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapDirectionUtil (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(var DropCellPositionGeneratorInterface (java_lazy "org.allbinary.media.graphics.geography.map.drop.DropCellPositionGeneratorInterface"))
(var DropCellPositionHistory (java_lazy "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"))
(var BaseRaceTrackGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap"))
(var RaceTrackGeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType"))
(var RaceTrackGeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var RaceTrackDropCellPositionGenerator (require "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator"))
(var RaceTrackAdjacentDropLayerFactory (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropLayerFactory"))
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
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
      (var jf_brk_24 false)
      (while (and (not jf_brk_24) (= (type current) "table"))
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
            (set jf_brk_24 true)))
        (when (not jf_brk_24)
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
(set RaceTrackAdjacentDropCellPositionGenerator.__index RaceTrackAdjacentDropCellPositionGenerator)
(set RaceTrackAdjacentDropCellPositionGenerator.className "RaceTrackAdjacentDropCellPositionGenerator")
(set RaceTrackAdjacentDropCellPositionGenerator.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropCellPositionGenerator")
(setmetatable RaceTrackAdjacentDropCellPositionGenerator {"__index" RaceTrackDropCellPositionGenerator})
(fn RaceTrackAdjacentDropCellPositionGenerator._init_fields [self]
  (set self.layerCoveringCellPositionsUtil_pRaceTrackAdjacentDropCellPositionGenerator (LayerCoveringCellPositionsUtil.getInstance))
  (set self.groupCommonFactory_pRaceTrackAdjacentDropCellPositionGenerator (GroupCommonFactory.getInstance))
  (set self.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator (java_new_array nil 4))
  (set self.hashtable_pRaceTrackAdjacentDropCellPositionGenerator (: (StdUtil.getInstance) "createHashtable"))
  (set self.geographicMapDirectionUtil_pRaceTrackAdjacentDropCellPositionGenerator (GeographicMapDirectionUtil.getInstance)))
(fn RaceTrackAdjacentDropCellPositionGenerator.getInstance []
  RaceTrackAdjacentDropCellPositionGenerator.SINGLETON)
(fn RaceTrackAdjacentDropCellPositionGenerator._jinit [self]
  (java_super_init RaceTrackDropCellPositionGenerator self)
  (RaceTrackAdjacentDropCellPositionGenerator._init_fields self)
  self)
(fn RaceTrackAdjacentDropCellPositionGenerator.new [...]
  (var self (setmetatable {} RaceTrackAdjacentDropCellPositionGenerator))
  (RaceTrackAdjacentDropCellPositionGenerator._jinit self ...)
  self)
(fn RaceTrackAdjacentDropCellPositionGenerator.getFirstNonRoadAdjacentCellPosition [self column row]
  (var nonRoadGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (var geographicMapCellPositionFactory (self.raceTrackGeographicMap:getGeographicMapCellPositionFactory))
  (tset self.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator 1 (geographicMapCellPositionFactory:getAt column (- (band (+ (- row 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (tset self.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator 2 (geographicMapCellPositionFactory:getAt column (- (band (+ (+ row 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (tset self.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator 3 (geographicMapCellPositionFactory:getAt (- (band (+ (- column 1) 0x80000000) 0xFFFFFFFF) 0x80000000) row))
  (tset self.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator 4 (geographicMapCellPositionFactory:getAt (- (band (+ (+ column 1) 0x80000000) 0xFFFFFFFF) 0x80000000) row))
  (var baseRaceTrackGeographicMap self.raceTrackGeographicMap)
  (var raceTrackGeographicMapCellTypeFactory (baseRaceTrackGeographicMap:getGeographicMapCellTypeFactory))
  (var geographicMapCellPosition nil)
  (var raceTrackGeographicMapCellType nil)
  (do
    (var index (or self.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator.n (length self.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator)))
    (var jf_brk_39 false)
    (while (and (not jf_brk_39) (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0))
      (set geographicMapCellPosition (. self.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator (+ index 1)))
      (set raceTrackGeographicMapCellType (self.raceTrackGeographicMap:getCellTypeAt geographicMapCellPosition))
      (if (not (pick-values 1 (raceTrackGeographicMapCellTypeFactory:isPath raceTrackGeographicMapCellType)))
        (do
          (set nonRoadGeographicMapCellPosition geographicMapCellPosition)
          (set jf_brk_39 true)))))
  nonRoadGeographicMapCellPosition)
(do
  (java_overload RaceTrackAdjacentDropCellPositionGenerator "getFirstNonRoadAdjacentCellPosition" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn RaceTrackAdjacentDropCellPositionGenerator.update [self allBinaryGameLayerManager geographicMapInterface]
  (self.hashtable_pRaceTrackAdjacentDropCellPositionGenerator:put AllBinaryGameLayerManager.ID allBinaryGameLayerManager)
  ((java_super RaceTrackDropCellPositionGenerator "update" 2) self allBinaryGameLayerManager geographicMapInterface)
  (values))
(do
  (java_overload RaceTrackAdjacentDropCellPositionGenerator "update" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "BasicGeographicMap")))) "ClassOrInterfaceType:AllBinaryGameLayerManager,ClassOrInterfaceType:BasicGeographicMap"))
(fn RaceTrackAdjacentDropCellPositionGenerator.drop [self allBinaryLayerManager index]
  (var jf_ret_46 false)
  (var jf_val_46 nil)
  (var geographicMapCellPosition (: (. self "list") "get" index))
  (var randomGeographicMapCellPosition (self:getFirstNonRoadAdjacentCellPosition (geographicMapCellPosition:getColumn) (geographicMapCellPosition:getRow)))
  (if (or (rawequal randomGeographicMapCellPosition nil) (rawequal randomGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (values))
    (do
      (var dropCellPositionHistory (DropCellPositionHistory.getInstance))
      (if (not (pick-values 1 (dropCellPositionHistory:isCellPositionWithDrop geographicMapCellPosition)))
        (do
          (var direction (self.geographicMapDirectionUtil_pRaceTrackAdjacentDropCellPositionGenerator:getDirectionFromCellPositionToAdjacentCellPosition randomGeographicMapCellPosition geographicMapCellPosition))
          (var objectCanBeNull (self.hashtable_pRaceTrackAdjacentDropCellPositionGenerator:get self.groupCommonFactory_pRaceTrackAdjacentDropCellPositionGenerator.ID))
          (if (not (rawequal objectCanBeNull nil))
            nil
            (do
              (self.hashtable_pRaceTrackAdjacentDropCellPositionGenerator:put self.groupCommonFactory_pRaceTrackAdjacentDropCellPositionGenerator.ID (. (BasicGroupFactory.getInstance) "NONE_ARRAY"))))
          (self.hashtable_pRaceTrackAdjacentDropCellPositionGenerator:put (. (DirectionFactory.getInstance) "NAME") direction)
          (var point (randomGeographicMapCellPosition:getPoint))
          (var x (point:getX))
          (var y (point:getY))
          (var z (point:getZ))
          (var layerInterface (: (: (RaceTrackAdjacentDropLayerFactory.getInstance) "getRandomInstance") "getNextInstance" self.hashtable_pRaceTrackAdjacentDropCellPositionGenerator x y z))
          (var baseRaceTrackGeographicMap self.raceTrackGeographicMap)
          (var list_jf (self.layerCoveringCellPositionsUtil_pRaceTrackAdjacentDropCellPositionGenerator:getAll baseRaceTrackGeographicMap randomGeographicMapCellPosition layerInterface (BasicArrayListD.new)))
          (if (dropCellPositionHistory:anyCellPositionWithDrop list_jf)
            (do
              (values))
            (do
              (var geographicMapCellType nil)
              (do
                (var index2 (list_jf:size))
                (while (and (not jf_ret_46) (>= ((fn []
      (var java_v (- (band (+ (- index2 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index2 java_v)
      java_v)) 0))
                  (set geographicMapCellType (self.raceTrackGeographicMap:getCellTypeAt (list_jf:get index2)))
                  (if (self.raceTrackGeographicMapCellTypeFactory:isPath geographicMapCellType)
                    (do
                      (set jf_ret_46 true)))))
              (if jf_ret_46 jf_val_46
                (do
                (dropCellPositionHistory:addAll list_jf layerInterface)
                (allBinaryLayerManager:append layerInterface)
                (values))))))
        (values)))))
(do
  (java_overload RaceTrackAdjacentDropCellPositionGenerator "drop" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:AllBinaryLayerManager,INT:"))
(set RaceTrackAdjacentDropCellPositionGenerator.SINGLETON (RaceTrackAdjacentDropCellPositionGenerator.new))
RaceTrackAdjacentDropCellPositionGenerator

