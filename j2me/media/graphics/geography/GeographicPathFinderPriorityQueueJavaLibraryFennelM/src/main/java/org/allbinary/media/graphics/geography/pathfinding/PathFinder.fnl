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
;; package org.allbinary.media.graphics.geography.pathfinding
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PathFinder {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.PathFinder" PathFinder)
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
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var MathUtil (java_lazy "org.allbinary.logic.math.MathUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var BasicGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var RaceTrackGeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType"))
(var ABHashSet (java_lazy "org.allbinary.util.ABHashSet"))
(var ABPriorityQueue (java_lazy "org.allbinary.util.ABPriorityQueue"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var GeographicPathFinderBase (require "org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase"))
(var MultipassState (java_lazy "org.allbinary.media.graphics.geography.pathfinding.MultipassState"))
(var PathFindingNode (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode"))
(var PathFindingNodeCost (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost"))
(var PathFindingNodeCostInfo (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo"))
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
(set PathFinder.__index PathFinder)
(set PathFinder.className "PathFinder")
(set PathFinder.javaClassName "org.allbinary.media.graphics.geography.pathfinding.PathFinder")
(setmetatable PathFinder {"__index" GeographicPathFinderBase})
(fn PathFinder._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicArrayListUtil_pPathFinder (BasicArrayListUtil.getInstance))
  (set self.mathUtil_pPathFinder (MathUtil.getInstance))
  (set self.openPriorityQueue_pPathFinder (ABPriorityQueue.new))
  (set self.closedSet_pPathFinder (ABHashSet.new))
  (set self.geographicMapInterface_pPathFinder (. (NullUtil.getInstance) "NULL_OBJECT"))
  (set self.costArray_pPathFinder PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY))
(fn PathFinder._jinit [self]
  (java_super_init GeographicPathFinderBase self)
  (PathFinder._init_fields self)
  self)
(fn PathFinder.new []
  (PathFinder._jinit (setmetatable {} PathFinder)))
(fn PathFinder.init [self geographicMapInterface]
  (set self.geographicMapInterface_pPathFinder geographicMapInterface)
  (var tiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (set self.costArray_pPathFinder (java_new_array nil (tiledLayer:getColumns) (tiledLayer:getRows)))
  (var basicGeographicMapCellPositionFactory (geographicMapInterface:getGeographicMapCellPositionFactory))
  (var node nil)
  (var sizeX (or self.costArray_pPathFinder.n (length self.costArray_pPathFinder)))
  (var sizeY (or (. (. self.costArray_pPathFinder 1) "n") (length (. self.costArray_pPathFinder 1))))
  (for [column 0 (- sizeX 1)]
    (for [row 0 (- sizeY 1)]
      (var geographicMapCellType (geographicMapInterface:getCellTypeAt (basicGeographicMapCellPositionFactory:getAt column row)))
      (var raceTrackGeographicMapCellType geographicMapCellType)
      (set node (PathFindingNodeCost.new (. (NullUtil.getInstance) "NULL_OBJECT") (basicGeographicMapCellPositionFactory:getAt column row) (PathFindingNodeCostInfo.new (raceTrackGeographicMapCellType:getTravelCost) (- 1))))
      (tset (. self.costArray_pPathFinder (+ column 1)) (+ row 1) node))))
(do
  (java_overload PathFinder "init" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicGeographicMap")))) "ClassOrInterfaceType:BasicGeographicMap"))
(fn PathFinder.searchTotalPath [self startPathFindingNodeList endPathFindingNodeList totalPaths]
  (var jf_ret_45 false)
  (var jf_pack_45 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self:search (startPathFindingNodeList:get 0) (endPathFindingNodeList:get 0)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "search" e)
          (set jf_ret_45 true) (set jf_pack_45 (table.pack (self.basicArrayListUtil_pPathFinder:getImmutableInstance)))))))
  (if jf_ret_45 (if jf_pack_45 (table.unpack jf_pack_45 1 jf_pack_45.n))
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(do
  (java_overload PathFinder "searchTotalPath" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))) (= (type java_a3) "number"))) "ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:BasicArrayList,INT:"))
(fn PathFinder.searchTotalPathN [self startPathFindingNodeList endPathFindingNodeList totalPaths multipassState]
  (var jf_ret_49 false)
  (var jf_pack_49 nil)
  (if (rawequal multipassState.step 0)
    (do
      (set multipassState.step (- (band (+ (+ multipassState.step 1) 0x80000000) 0xFFFFFFFF) 0x80000000))) (rawequal multipassState.step 1)
    (do
      (self:searchStart (startPathFindingNodeList:get 0) (endPathFindingNodeList:get 0) multipassState)) (rawequal multipassState.step 2)
    (do
      (set jf_ret_49 true) (set jf_pack_49 (table.pack (self:searchN (startPathFindingNodeList:get 0) (endPathFindingNodeList:get 0) multipassState)))))
  (if jf_ret_49 (if jf_pack_49 (table.unpack jf_pack_49 1 jf_pack_49.n))
    (do
    (self.basicArrayListUtil_pPathFinder:getImmutableInstance))))
(do
  (java_overload PathFinder "searchTotalPathN" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))) (= (type java_a3) "number")) (or (= java_a4 nil) (java_is java_a4 "MultipassState")))) "ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:BasicArrayList,INT:,ClassOrInterfaceType:MultipassState"))
(fn PathFinder.search [self startPathFindingNode endPathFindingNode]
  (var list_jf (self:findPath startPathFindingNode.geographicMapCellPosition endPathFindingNode.geographicMapCellPosition))
  (var pathList (BasicArrayListD.new))
  (pathList:add list_jf)
  pathList)
(do
  (java_overload PathFinder "search" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingNode"))) (or (= java_a2 nil) (java_is java_a2 "PathFindingNode")))) "ClassOrInterfaceType:PathFindingNode,ClassOrInterfaceType:PathFindingNode"))
(fn PathFinder.searchStart [self startPathFindingNode endPathFindingNode multipassState]
  (self:findPathStart startPathFindingNode.geographicMapCellPosition endPathFindingNode.geographicMapCellPosition multipassState)
  (values))
(do
  (java_overload PathFinder "searchStart" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingNode"))) (or (= java_a2 nil) (java_is java_a2 "PathFindingNode"))) (or (= java_a3 nil) (java_is java_a3 "MultipassState")))) "ClassOrInterfaceType:PathFindingNode,ClassOrInterfaceType:PathFindingNode,ClassOrInterfaceType:MultipassState"))
(fn PathFinder.searchN [self startPathFindingNode endPathFindingNode multipassState]
  (var list_jf (self:findPathEnd startPathFindingNode.geographicMapCellPosition endPathFindingNode.geographicMapCellPosition multipassState))
  (if (rawequal list_jf nil)
    (do
      (self.basicArrayListUtil_pPathFinder:getImmutableInstance))
    (do
      (var pathList (BasicArrayListD.new))
      (pathList:add list_jf)
      (set multipassState.iteration 0)
      (set multipassState.step 0)
      pathList)))
(do
  (java_overload PathFinder "searchN" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingNode"))) (or (= java_a2 nil) (java_is java_a2 "PathFindingNode"))) (or (= java_a3 nil) (java_is java_a3 "MultipassState")))) "ClassOrInterfaceType:PathFindingNode,ClassOrInterfaceType:PathFindingNode,ClassOrInterfaceType:MultipassState"))
(fn PathFinder.findPath [self start target]
  (var jf_ret_61 false)
  (var jf_pack_61 nil)
  (self.openPriorityQueue_pPathFinder:clear)
  (self.closedSet_pPathFinder:clear)
  (var discoveryCalculation 0)
  (var node nil)
  (var targetColumn (target:getColumn))
  (var targetRow (target:getRow))
  (var sizeX (or self.costArray_pPathFinder.n (length self.costArray_pPathFinder)))
  (var sizeY (or (. (. self.costArray_pPathFinder 1) "n") (length (. self.costArray_pPathFinder 1))))
  (for [column 0 (- sizeX 1)]
    (var column column)
    (for [row 0 (- sizeY 1)]
      (var row row)
      (set discoveryCalculation (+ (self.mathUtil_pPathFinder:abs (- (band (+ (- column targetColumn) 0x80000000) 0xFFFFFFFF) 0x80000000)) (self.mathUtil_pPathFinder:abs (- (band (+ (- row targetRow) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (set node (. (. self.costArray_pPathFinder (+ column 1)) (+ row 1)))
      (set node.pathFindingNodeCostInfoP.totalCostP 0)
      (set node.pathFindingNodeCostInfoP.costToEndP discoveryCalculation)))
  (var startNode (. (. self.costArray_pPathFinder (+ (start:getColumn) 1)) (+ (start:getRow) 1)))
  (self.openPriorityQueue_pPathFinder:add startNode)
  (var geographicMapInterface self.geographicMapInterface_pPathFinder)
  (var basicGeographicMapCellPositionFactory (geographicMapInterface:getGeographicMapCellPositionFactory))
  (var allBinaryTiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (var targetNode (. (. self.costArray_pPathFinder (+ (target:getColumn) 1)) (+ (target:getRow) 1)))
  (var current nil)
  (var jf_brk_64 false)
  (while (not (or jf_brk_64 jf_ret_61))
    (set current (self.openPriorityQueue_pPathFinder:poll))
    (self.closedSet_pPathFinder:add current)
    (if ((. (require "allbinary_java") "equals") current targetNode)
      (do
        (set jf_ret_61 true) (set jf_pack_61 (table.pack (self:extractPath start current)))))
    (when (not jf_ret_61)
      (var neighbor nil)
      (var neighborInfo nil)
      (var calculatedCost 0)
      (do
        (var column (- (band (+ (- (current.geographicMapCellPosition:getColumn) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (while (< column (- (band (+ (+ (current.geographicMapCellPosition:getColumn) 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (do
            (var row (- (band (+ (- (current.geographicMapCellPosition:getRow) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (while (< row (- (band (+ (+ (current.geographicMapCellPosition:getRow) 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (var jf_go_continue_N70404 false)
              (do
                (if (and (and (and (and (> column 0) (> row 0)) (< column (allBinaryTiledLayer:getColumns))) (< row (allBinaryTiledLayer:getRows))) (geographicMapInterface:isOnMap (basicGeographicMapCellPositionFactory:getAt column row)))
                  (do
                    (set neighbor (. (. self.costArray_pPathFinder (+ column 1)) (+ row 1)))
                    (if (self.closedSet_pPathFinder:contains neighbor)
                      (do
                        (set jf_go_continue_N70404 true)))
                    (when (not jf_go_continue_N70404)
                      (set neighborInfo neighbor.pathFindingNodeCostInfoP)
                      (set calculatedCost (+ (+ neighborInfo.costToEndP neighborInfo.costFromStartP) current.pathFindingNodeCostInfoP.totalCostP))
                      (if (or (< calculatedCost neighborInfo.totalCostP) (not (pick-values 1 (self.openPriorityQueue_pPathFinder:contains neighbor))))
                        (do
                          (set neighborInfo.totalCostP calculatedCost)
                          (set neighbor.parent current)
                          (if (not (pick-values 1 (self.openPriorityQueue_pPathFinder:contains neighbor)))
                            (do
                              (if (geographicMapInterface:isOfFourDirections current.geographicMapCellPosition neighbor.geographicMapCellPosition)
                                (do
                                  (self.openPriorityQueue_pPathFinder:add neighbor)))))))))))
              (set jf_go_continue_N70404 false)
              (set row (- (band (+ (+ row 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (set column (- (band (+ (+ column 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (when (not (not (pick-values 1 (self.openPriorityQueue_pPathFinder:isEmpty)))) (set jf_brk_64 true))))
  (if jf_ret_61 (if jf_pack_61 (table.unpack jf_pack_61 1 jf_pack_61.n))
    (do
    (error ((. (require "java.lang.RuntimeException") "new")) 0)
    (values))))
(do
  (java_overload PathFinder "findPath" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition")))) "ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:GeographicMapCellPosition"))
(fn PathFinder.findPathStart [self start target multipassState]
  (self.openPriorityQueue_pPathFinder:clear)
  (self.closedSet_pPathFinder:clear)
  (var discoveryCalculation 0)
  (var node nil)
  (var targetColumn (target:getColumn))
  (var targetRow (target:getRow))
  (var sizeX (or self.costArray_pPathFinder.n (length self.costArray_pPathFinder)))
  (var sizeY (or (. (. self.costArray_pPathFinder 1) "n") (length (. self.costArray_pPathFinder 1))))
  (for [column 0 (- sizeX 1)]
    (for [row 0 (- sizeY 1)]
      (set discoveryCalculation (+ (self.mathUtil_pPathFinder:abs (- (band (+ (- column targetColumn) 0x80000000) 0xFFFFFFFF) 0x80000000)) (self.mathUtil_pPathFinder:abs (- (band (+ (- row targetRow) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (set node (. (. self.costArray_pPathFinder (+ column 1)) (+ row 1)))
      (set node.pathFindingNodeCostInfoP.totalCostP 0)
      (set node.pathFindingNodeCostInfoP.costToEndP discoveryCalculation)))
  (var startNode (. (. self.costArray_pPathFinder (+ (start:getColumn) 1)) (+ (start:getRow) 1)))
  (self.openPriorityQueue_pPathFinder:add startNode)
  (set multipassState.step (- (band (+ (+ multipassState.step 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(do
  (java_overload PathFinder "findPathStart" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))) (or (= java_a3 nil) (java_is java_a3 "MultipassState")))) "ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:MultipassState"))
(fn PathFinder.findPathEnd [self start target multipassState]
  (var jf_ret_74 false)
  (var jf_pack_74 nil)
  (var geographicMapInterface self.geographicMapInterface_pPathFinder)
  (var basicGeographicMapCellPositionFactory (geographicMapInterface:getGeographicMapCellPositionFactory))
  (var allBinaryTiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (var targetNode (. (. self.costArray_pPathFinder (+ (target:getColumn) 1)) (+ (target:getRow) 1)))
  (var current nil)
  (var total 0)
  (var jf_brk_75 false)
  (while (not (or jf_brk_75 jf_ret_74))
    (set current (self.openPriorityQueue_pPathFinder:poll))
    (self.closedSet_pPathFinder:add current)
    (if ((. (require "allbinary_java") "equals") current targetNode)
      (do
        (set jf_ret_74 true) (set jf_pack_74 (table.pack (self:extractPath start current)))))
    (when (not jf_ret_74)
      (var neighbor nil)
      (var neighborInfo nil)
      (var calculatedCost 0)
      (do
        (var column (- (band (+ (- (current.geographicMapCellPosition:getColumn) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (while (< column (- (band (+ (+ (current.geographicMapCellPosition:getColumn) 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (do
            (var row (- (band (+ (- (current.geographicMapCellPosition:getRow) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (while (< row (- (band (+ (+ (current.geographicMapCellPosition:getRow) 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (var jf_go_continue_N72950 false)
              (do
                (if (and (and (and (and (> column 0) (> row 0)) (< column (allBinaryTiledLayer:getColumns))) (< row (allBinaryTiledLayer:getRows))) (geographicMapInterface:isOnMap (basicGeographicMapCellPositionFactory:getAt column row)))
                  (do
                    (set neighbor (. (. self.costArray_pPathFinder (+ column 1)) (+ row 1)))
                    (if (self.closedSet_pPathFinder:contains neighbor)
                      (do
                        (set jf_go_continue_N72950 true)))
                    (when (not jf_go_continue_N72950)
                      (set neighborInfo neighbor.pathFindingNodeCostInfoP)
                      (set calculatedCost (+ (+ neighborInfo.costToEndP neighborInfo.costFromStartP) current.pathFindingNodeCostInfoP.totalCostP))
                      (if (or (< calculatedCost neighborInfo.totalCostP) (not (pick-values 1 (self.openPriorityQueue_pPathFinder:contains neighbor))))
                        (do
                          (set neighborInfo.totalCostP calculatedCost)
                          (set neighbor.parent current)
                          (if (not (pick-values 1 (self.openPriorityQueue_pPathFinder:contains neighbor)))
                            (do
                              (if (geographicMapInterface:isOfFourDirections current.geographicMapCellPosition neighbor.geographicMapCellPosition)
                                (do
                                  (self.openPriorityQueue_pPathFinder:add neighbor)))))))))))
              (set jf_go_continue_N72950 false)
              (set row (- (band (+ (+ row 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (set column (- (band (+ (+ column 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (set total (- (band (+ (+ total 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if (> total 10)
        (do
          (set jf_ret_74 true) (set jf_pack_74 (table.pack (self.basicArrayListUtil_pPathFinder:getImmutableInstance)))))
      (when (not jf_ret_74)
        (when (not (not (pick-values 1 (self.openPriorityQueue_pPathFinder:isEmpty)))) (set jf_brk_75 true)))))
  (if jf_ret_74 (if jf_pack_74 (table.unpack jf_pack_74 1 jf_pack_74.n))
    (do
    (error ((. (require "java.lang.RuntimeException") "new")) 0)
    (values))))
(do
  (java_overload PathFinder "findPathEnd" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))) (or (= java_a3 nil) (java_is java_a3 "MultipassState")))) "ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:MultipassState"))
(fn PathFinder.extractPath [self start current]
  (var current current)
  (var path (BasicArrayListD.new))
  (while (not (rawequal current.parent (. (NullUtil.getInstance) "NULL_OBJECT")))
    (path:add current.geographicMapCellPosition)
    (set current current.parent))
  (path:add start)
  (self.basicArrayListUtil_pPathFinder:reverse path)
  path)
(do
  (java_overload PathFinder "extractPath" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))) (or (= java_a2 nil) (java_is java_a2 "PathFindingNodeCost")))) "ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:PathFindingNodeCost"))
PathFinder

