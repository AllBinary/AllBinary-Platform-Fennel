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
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(fn java_super [class name count]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_20) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_20 true) (set jf_val_20 method)))
    (when (not jf_ret_20)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_20 true) (set jf_val_20 method)))
      (when (not jf_ret_20)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_20 jf_val_20
    (do
    (. class name))))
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
(set RaceTrackAdjacentDropCellPositionGenerator.__index RaceTrackAdjacentDropCellPositionGenerator)
(set RaceTrackAdjacentDropCellPositionGenerator.className "RaceTrackAdjacentDropCellPositionGenerator")
(set RaceTrackAdjacentDropCellPositionGenerator.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropCellPositionGenerator")
(setmetatable RaceTrackAdjacentDropCellPositionGenerator {"__index" RaceTrackDropCellPositionGenerator})
(fn RaceTrackAdjacentDropCellPositionGenerator._init_fields [self]
  (set self.layerCoveringCellPositionsUtil (LayerCoveringCellPositionsUtil.getInstance))
  (set self.groupCommonFactory (GroupCommonFactory.getInstance))
  (set self.surroundingCellPositions (java_new_array nil 4))
  (set self.hashtable (: (StdUtil.getInstance) "createHashtable"))
  (set self.geographicMapDirectionUtil (GeographicMapDirectionUtil.getInstance)))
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
  (tset self.surroundingCellPositions 1 (geographicMapCellPositionFactory:getAt column (- row 1)))
  (tset self.surroundingCellPositions 2 (geographicMapCellPositionFactory:getAt column (+ row 1)))
  (tset self.surroundingCellPositions 3 (geographicMapCellPositionFactory:getAt (- column 1) row))
  (tset self.surroundingCellPositions 4 (geographicMapCellPositionFactory:getAt (+ column 1) row))
  (var baseRaceTrackGeographicMap self.raceTrackGeographicMap)
  (var raceTrackGeographicMapCellTypeFactory (baseRaceTrackGeographicMap:getGeographicMapCellTypeFactory))
  (var geographicMapCellPosition nil)
  (var raceTrackGeographicMapCellType nil)
  (do
    (var index (or self.surroundingCellPositions.n (length self.surroundingCellPositions)))
    (var jf_brk_29 false)
    (while (and (not jf_brk_29) (>= ((fn []
      (set index (- index 1))
      index)) 0))
      (set geographicMapCellPosition (. self.surroundingCellPositions (+ index 1)))
      (set raceTrackGeographicMapCellType (self.raceTrackGeographicMap:getCellTypeAt geographicMapCellPosition))
      (if (not (pick-values 1 (raceTrackGeographicMapCellTypeFactory:isPath raceTrackGeographicMapCellType)))
        (do
          (set nonRoadGeographicMapCellPosition geographicMapCellPosition)
          (set jf_brk_29 true)))))
  nonRoadGeographicMapCellPosition)
(do
  (java_overload RaceTrackAdjacentDropCellPositionGenerator "getFirstNonRoadAdjacentCellPosition" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn RaceTrackAdjacentDropCellPositionGenerator.update [self allBinaryGameLayerManager geographicMapInterface]
  (self.hashtable:put AllBinaryGameLayerManager.ID allBinaryGameLayerManager)
  ((java_super RaceTrackDropCellPositionGenerator "update" 2) self allBinaryGameLayerManager geographicMapInterface)
  (values))
(do
  (java_overload RaceTrackAdjacentDropCellPositionGenerator "update" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "BasicGeographicMap"))))))
(fn RaceTrackAdjacentDropCellPositionGenerator.drop [self allBinaryLayerManager index]
  (var jf_ret_36 false)
  (var jf_val_36 nil)
  (var geographicMapCellPosition (: (. self "list") "get" index))
  (var randomGeographicMapCellPosition (self:getFirstNonRoadAdjacentCellPosition (geographicMapCellPosition:getColumn) (geographicMapCellPosition:getRow)))
  (if (rawequal randomGeographicMapCellPosition nil)
    (do
      (values))
    (do
      (var dropCellPositionHistory (DropCellPositionHistory.getInstance))
      (if (not (pick-values 1 (dropCellPositionHistory:isCellPositionWithDrop geographicMapCellPosition)))
        (do
          (var direction (self.geographicMapDirectionUtil:getDirectionFromCellPositionToAdjacentCellPosition randomGeographicMapCellPosition geographicMapCellPosition))
          (var objectCanBeNull (self.hashtable:get self.groupCommonFactory.ID))
          (if (not (rawequal objectCanBeNull nil))
            nil
            (do
              (self.hashtable:put self.groupCommonFactory.ID (. (BasicGroupFactory.getInstance) "NONE_ARRAY"))))
          (self.hashtable:put (. (DirectionFactory.getInstance) "NAME") direction)
          (var point (randomGeographicMapCellPosition:getPoint))
          (var x (point:getX))
          (var y (point:getY))
          (var z (point:getZ))
          (var layerInterface (: (: (RaceTrackAdjacentDropLayerFactory.getInstance) "getRandomInstance") "getNextInstance" self.hashtable x y z))
          (var baseRaceTrackGeographicMap self.raceTrackGeographicMap)
          (var list_jf (self.layerCoveringCellPositionsUtil:getAll baseRaceTrackGeographicMap randomGeographicMapCellPosition layerInterface (BasicArrayListD.new)))
          (if (dropCellPositionHistory:anyCellPositionWithDrop list_jf)
            (do
              (values))
            (do
              (var geographicMapCellType nil)
              (do
                (var index2 (list_jf:size))
                (while (and (not jf_ret_36) (>= ((fn []
      (set index2 (- index2 1))
      index2)) 0))
                  (set geographicMapCellType (self.raceTrackGeographicMap:getCellTypeAt (list_jf:get index2)))
                  (if (self.raceTrackGeographicMapCellTypeFactory:isPath geographicMapCellType)
                    (do
                      (set jf_ret_36 true)))))
              (if jf_ret_36 jf_val_36
                (do
                (dropCellPositionHistory:addAll list_jf layerInterface)
                (allBinaryLayerManager:append layerInterface)
                (values))))))
        (values)))))
(do
  (java_overload RaceTrackAdjacentDropCellPositionGenerator "drop" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (= (type java_a2) "number")))))
(set RaceTrackAdjacentDropCellPositionGenerator.SINGLETON (RaceTrackAdjacentDropCellPositionGenerator.new))
RaceTrackAdjacentDropCellPositionGenerator

