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
(var PathFinderGraphHackVisitor {})
(tset package.loaded "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor" PathFinderGraphHackVisitor)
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
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "SimpleWeightedGraph"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))) (or (= java_a3 nil) (java_is java_a3 "BasicArrayList"))))))
(fn PathFinderGraphHackVisitor.fixStart [self graph startPathFindingNodeList]
  (var geographicMapCellPositionFactory (self.geographicMapInterface:getGeographicMapCellPositionFactory))
  (var tiledLayer (self.geographicMapInterface:getAllBinaryTiledLayer))
  (for [index (- (startPathFindingNodeList:size) 1) 0 (- 1)]
    (var startPathFindingNode (startPathFindingNodeList:get index))
    (var geographicMapCellPosition startPathFindingNode.geographicMapCellPosition)
    (var column (geographicMapCellPosition:getColumn))
    (var row (geographicMapCellPosition:getRow))
    (var nextRow (+ row 1))
    (if (tiledLayer:isOnTileLayer column nextRow)
      (do
        (var geographicMapCellPositionNeighbor (geographicMapCellPositionFactory:getAt column nextRow))
        (graph:removeEdge geographicMapCellPosition geographicMapCellPositionNeighbor)))))
(do
  (java_overload PathFinderGraphHackVisitor "fixStart" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "SimpleWeightedGraph"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))))))
(fn PathFinderGraphHackVisitor.fixEnd [self graph endPathFindingNodeList]
  (var geographicMapCellPositionFactory (self.geographicMapInterface:getGeographicMapCellPositionFactory))
  (var tiledLayer (self.geographicMapInterface:getAllBinaryTiledLayer))
  (for [index (- (endPathFindingNodeList:size) 1) 0 (- 1)]
    (var endPathFindingNode (endPathFindingNodeList:get index))
    (var geographicMapCellPosition endPathFindingNode.geographicMapCellPosition)
    (graph:addVertex geographicMapCellPosition)
    (var column (geographicMapCellPosition:getColumn))
    (var row (geographicMapCellPosition:getRow))
    (var nextRow (+ row 1))
    (if (tiledLayer:isOnTileLayer column nextRow)
      (do
        (var geographicMapCellPositionNeighbor (geographicMapCellPositionFactory:getAt column nextRow))
        (graph:addEdge geographicMapCellPosition geographicMapCellPositionNeighbor)))))
(do
  (java_overload PathFinderGraphHackVisitor "fixEnd" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "SimpleWeightedGraph"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))))))
(fn PathFinderGraphHackVisitor.fixOverPassEdges [self graph]
  (var geographicMapCellPositionFactory (self.geographicMapInterface:getGeographicMapCellPositionFactory))
  (var raceTrackGeographicMap self.geographicMapInterface)
  (var CellPositionArray (: (raceTrackGeographicMap:getRaceTrackData) "getOverPassGeographicMapCellPositionArray"))
  (for [index (- (or CellPositionArray.n (length CellPositionArray)) 1) 0 (- 1)]
    (var overPassGeographicMapCellPosition (. CellPositionArray (+ index 1)))
    (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Fixing Over Pass: ") ((. (require "allbinary_java") "to_string") (overPassGeographicMapCellPosition:getColumn)))) ((. (require "allbinary_java") "to_string") ", "))) ((. (require "allbinary_java") "to_string") (overPassGeographicMapCellPosition:getRow))) self "fixOverPassEdges")
    (var underPassGeographicMapCellPosition (geographicMapCellPositionFactory:getAt (overPassGeographicMapCellPosition:getColumn) (overPassGeographicMapCellPosition:getRow)))
    (var rightUnderPassGeographicMapCellPosition (geographicMapCellPositionFactory:getAt (+ (overPassGeographicMapCellPosition:getColumn) 1) (overPassGeographicMapCellPosition:getRow)))
    (var leftUnderPassGeographicMapCellPosition (geographicMapCellPositionFactory:getAt (- (overPassGeographicMapCellPosition:getColumn) 1) (overPassGeographicMapCellPosition:getRow)))
    (graph:removeEdge underPassGeographicMapCellPosition rightUnderPassGeographicMapCellPosition)
    (graph:removeEdge underPassGeographicMapCellPosition leftUnderPassGeographicMapCellPosition)
    (graph:addVertex overPassGeographicMapCellPosition)
    (graph:addEdge overPassGeographicMapCellPosition rightUnderPassGeographicMapCellPosition)
    (graph:addEdge overPassGeographicMapCellPosition leftUnderPassGeographicMapCellPosition)))
(do
  (java_overload PathFinderGraphHackVisitor "fixOverPassEdges" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "SimpleWeightedGraph"))))))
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
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))) (or (= java_a3 nil) (java_is java_a3 "BasicArrayList"))))))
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
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn PathFinderGraphHackVisitor.isValid [self graphPath]
  (if (and (and (> (: (graphPath:getEdgeList) "size") self.edgeMinimum) (< (graphPath:getWeight) self.maxPathWeight)) (> (graphPath:getWeight) self.minPathWeight))
    (do
      true)
    (do
      false)))
(do
  (java_overload PathFinderGraphHackVisitor "isValid" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GraphPath"))))))
PathFinderGraphHackVisitor

