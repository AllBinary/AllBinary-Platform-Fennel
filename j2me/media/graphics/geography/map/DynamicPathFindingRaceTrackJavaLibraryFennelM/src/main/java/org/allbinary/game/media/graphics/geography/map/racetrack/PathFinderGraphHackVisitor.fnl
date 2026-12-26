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
;; package org.allbinary.game.media.graphics.geography.map.racetrack
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PathFinderGraphHackVisitor {})
(tset package.loaded "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor" PathFinderGraphHackVisitor)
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
(var GraphPath (java_lazy "org.jgrapht.GraphPath"))
(var DefaultWeightedEdge (java_lazy "org.jgrapht.graph.DefaultWeightedEdge"))
(var SimpleWeightedGraph (java_lazy "org.jgrapht.graph.SimpleWeightedGraph"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var BasicGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"))
(var BasicGeographicMapUtil (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var RaceTrackGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap"))
(var PathFindingNode (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode"))
(var BasePathFinderGraphVisitor (require "org.allbinary.game.media.graphics.geography.map.racetrack.BasePathFinderGraphVisitor"))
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
(set PathFinderGraphHackVisitor.__index PathFinderGraphHackVisitor)
(set PathFinderGraphHackVisitor.className "PathFinderGraphHackVisitor")
(set PathFinderGraphHackVisitor.javaClassName "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor")
(setmetatable PathFinderGraphHackVisitor {"__index" BasePathFinderGraphVisitor})
(fn PathFinderGraphHackVisitor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn PathFinderGraphHackVisitor._jinit [self geographicMapInterface edgeMinimum minPathWeight maxPathWeight]
  (java_super_init BasePathFinderGraphVisitor self geographicMapInterface edgeMinimum minPathWeight maxPathWeight)
  (PathFinderGraphHackVisitor._init_fields self)
  self)
(fn PathFinderGraphHackVisitor.new [...]
  (var self (setmetatable {} PathFinderGraphHackVisitor))
  (PathFinderGraphHackVisitor._jinit self ...)
  self)
(fn PathFinderGraphHackVisitor.visit [self graph startPathFindingNodeList endPathFindingNodeList]
  (self:fixStart graph startPathFindingNodeList)
  (self:fixEnd graph endPathFindingNodeList)
  (self:fixOverPassEdges graph)
  (values))
(do
  (java_overload PathFinderGraphHackVisitor "visit" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "SimpleWeightedGraph"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))) (or (= java_a3 nil) (java_is java_a3 "BasicArrayList")))) "ClassOrInterfaceType:SimpleWeightedGraph,ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:BasicArrayList"))
(fn PathFinderGraphHackVisitor.fixStart [self graph startPathFindingNodeList]
  (var geographicMapCellPositionFactory (self.geographicMapInterface:getGeographicMapCellPositionFactory))
  (var tiledLayer (self.geographicMapInterface:getAllBinaryTiledLayer))
  (for [index (- (startPathFindingNodeList:size) 1) 0 (- 1)]
    (var startPathFindingNode (startPathFindingNodeList:get index))
    (var geographicMapCellPosition startPathFindingNode.geographicMapCellPosition)
    (var column (geographicMapCellPosition:getColumn))
    (var row (geographicMapCellPosition:getRow))
    (var nextRow (- (band (+ (+ row 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (if (tiledLayer:isOnTileLayer column nextRow)
      (do
        (var geographicMapCellPositionNeighbor (geographicMapCellPositionFactory:getAt column nextRow))
        (graph:removeEdge geographicMapCellPosition geographicMapCellPositionNeighbor)))))
(do
  (java_overload PathFinderGraphHackVisitor "fixStart" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "SimpleWeightedGraph"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList")))) "ClassOrInterfaceType:SimpleWeightedGraph,ClassOrInterfaceType:BasicArrayList"))
(fn PathFinderGraphHackVisitor.fixEnd [self graph endPathFindingNodeList]
  (var geographicMapCellPositionFactory (self.geographicMapInterface:getGeographicMapCellPositionFactory))
  (var tiledLayer (self.geographicMapInterface:getAllBinaryTiledLayer))
  (for [index (- (endPathFindingNodeList:size) 1) 0 (- 1)]
    (var endPathFindingNode (endPathFindingNodeList:get index))
    (var geographicMapCellPosition endPathFindingNode.geographicMapCellPosition)
    (graph:addVertex geographicMapCellPosition)
    (var column (geographicMapCellPosition:getColumn))
    (var row (geographicMapCellPosition:getRow))
    (var nextRow (- (band (+ (+ row 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (if (tiledLayer:isOnTileLayer column nextRow)
      (do
        (var geographicMapCellPositionNeighbor (geographicMapCellPositionFactory:getAt column nextRow))
        (graph:addEdge geographicMapCellPosition geographicMapCellPositionNeighbor)))))
(do
  (java_overload PathFinderGraphHackVisitor "fixEnd" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "SimpleWeightedGraph"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList")))) "ClassOrInterfaceType:SimpleWeightedGraph,ClassOrInterfaceType:BasicArrayList"))
(fn PathFinderGraphHackVisitor.fixOverPassEdges [self graph]
  (var geographicMapCellPositionFactory (self.geographicMapInterface:getGeographicMapCellPositionFactory))
  (var raceTrackGeographicMap self.geographicMapInterface)
  (var CellPositionArray (: (raceTrackGeographicMap:getRaceTrackData) "getOverPassGeographicMapCellPositionArray"))
  (for [index (- (or CellPositionArray.n (length CellPositionArray)) 1) 0 (- 1)]
    (var overPassGeographicMapCellPosition (. CellPositionArray (+ index 1)))
    (self.logUtil:putF (.. "Fixing Over Pass: " (.. ((. (require "allbinary_java") "to_string") (overPassGeographicMapCellPosition:getColumn)) (.. ", " ((. (require "allbinary_java") "to_string") (overPassGeographicMapCellPosition:getRow))))) self "fixOverPassEdges")
    (var underPassGeographicMapCellPosition (geographicMapCellPositionFactory:getAt (overPassGeographicMapCellPosition:getColumn) (overPassGeographicMapCellPosition:getRow)))
    (var rightUnderPassGeographicMapCellPosition (geographicMapCellPositionFactory:getAt (- (band (+ (+ (overPassGeographicMapCellPosition:getColumn) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (overPassGeographicMapCellPosition:getRow)))
    (var leftUnderPassGeographicMapCellPosition (geographicMapCellPositionFactory:getAt (- (band (+ (- (overPassGeographicMapCellPosition:getColumn) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (overPassGeographicMapCellPosition:getRow)))
    (graph:removeEdge underPassGeographicMapCellPosition rightUnderPassGeographicMapCellPosition)
    (graph:removeEdge underPassGeographicMapCellPosition leftUnderPassGeographicMapCellPosition)
    (graph:addVertex overPassGeographicMapCellPosition)
    (graph:addEdge overPassGeographicMapCellPosition rightUnderPassGeographicMapCellPosition)
    (graph:addEdge overPassGeographicMapCellPosition leftUnderPassGeographicMapCellPosition)))
(do
  (java_overload PathFinderGraphHackVisitor "fixOverPassEdges" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "SimpleWeightedGraph")))) "ClassOrInterfaceType:SimpleWeightedGraph"))
(fn PathFinderGraphHackVisitor.fixPath [self startPathFindingNodeList endPathFindingNodeList pathList]
  (for [index (- (startPathFindingNodeList:size) 1) 0 (- 1)]
    (var endPathFindingNode (endPathFindingNodeList:get index))
    (var startPathFindingNode (startPathFindingNodeList:get index))
    (if (: (BasicGeographicMapUtil.getInstance) "isSameCellPosition" startPathFindingNode.geographicMapCellPosition endPathFindingNode.geographicMapCellPosition)
      (do
        (if (pathList:remove endPathFindingNode.geographicMapCellPosition)
          (do
            (pathList:remove startPathFindingNode.geographicMapCellPosition)
            (pathList:addAt 0 startPathFindingNode.geographicMapCellPosition))))))
  (self:removeOverPassEdges pathList)
  (values))
(do
  (java_overload PathFinderGraphHackVisitor "fixPath" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))) (or (= java_a3 nil) (java_is java_a3 "BasicArrayList")))) "ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:BasicArrayList"))
(fn PathFinderGraphHackVisitor.removeOverPassEdges [self pathList]
  (var geographicMapCellPositionFactory (self.geographicMapInterface:getGeographicMapCellPositionFactory))
  (var raceTrackGeographicMap self.geographicMapInterface)
  (var CellPositionArray (: (raceTrackGeographicMap:getRaceTrackData) "getOverPassGeographicMapCellPositionArray"))
  (for [index (- (or CellPositionArray.n (length CellPositionArray)) 1) 0 (- 1)]
    (var overPassGeographicMapCellPosition (. CellPositionArray (+ index 1)))
    (var underPassGeographicMapCellPosition (geographicMapCellPositionFactory:getAt (overPassGeographicMapCellPosition:getColumn) (overPassGeographicMapCellPosition:getRow)))
    (var indexOf (pathList:indexOf overPassGeographicMapCellPosition))
    (if (not (rawequal indexOf (- 1)))
      (do
        (: pathList "set" indexOf underPassGeographicMapCellPosition)))))
(do
  (java_overload PathFinderGraphHackVisitor "removeOverPassEdges" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList")))) "ClassOrInterfaceType:BasicArrayList"))
(fn PathFinderGraphHackVisitor.isValid [self graphPath]
  (if (and (and (> (: (graphPath:getEdgeList) "size") self.edgeMinimum) (< (graphPath:getWeight) self.maxPathWeight)) (> (graphPath:getWeight) self.minPathWeight))
    (do
      true)
    (do
      false)))
(do
  (java_overload PathFinderGraphHackVisitor "isValid" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GraphPath")))) "ClassOrInterfaceType:GraphPath"))
PathFinderGraphHackVisitor

