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
;; package org.allbinary.media.graphics.geography.pathfinding
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PathFindingNodeCostInfoFactory {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory" PathFindingNodeCostInfoFactory)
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
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var PathFindingNodeCostInfoFactoryBase (require "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase"))
(var PathFindingNodeCostInfo (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo"))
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
(set PathFindingNodeCostInfoFactory.__index PathFindingNodeCostInfoFactory)
(set PathFindingNodeCostInfoFactory.className "PathFindingNodeCostInfoFactory")
(set PathFindingNodeCostInfoFactory.javaClassName "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory")
(setmetatable PathFindingNodeCostInfoFactory {"__index" PathFindingNodeCostInfoFactoryBase})
(fn PathFindingNodeCostInfoFactory._init_fields [self]
  (if (= self.pathFindingNodeCostInfoAdjacencyList nil)
    (do
      (set self.pathFindingNodeCostInfoAdjacencyList nil))))
(fn PathFindingNodeCostInfoFactory._jinit [self max]
  (java_super_init PathFindingNodeCostInfoFactoryBase self)
  (PathFindingNodeCostInfoFactory._init_fields self)
  (set self.pathFindingNodeCostInfoAdjacencyList (java_new_array nil max max))
  self)
(fn PathFindingNodeCostInfoFactory.new [...]
  (var self (setmetatable {} PathFindingNodeCostInfoFactory))
  (PathFindingNodeCostInfoFactory._jinit self ...)
  self)
(fn PathFindingNodeCostInfoFactory.create [self geographicMapInterface goingToGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd]
  (self:getInstance goingToGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd)
  (values))
(do
  (java_overload PathFindingNodeCostInfoFactory "create" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicGeographicMap"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))) (or (= java_a3 nil) (java_is java_a3 "GeographicMapCellPosition"))) (= (type java_a4) "number")) (= (type java_a5) "number")))))
(fn PathFindingNodeCostInfoFactory.getInstance_j4 [self goingToGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd]
  (var pathFindingNodeCostInfo (self:getInstance goingToGeographicMapCellPosition geographicMapCellPosition))
  (if (rawequal pathFindingNodeCostInfo nil)
    (do
      (set pathFindingNodeCostInfo (PathFindingNodeCostInfo.new costFromStart costToEnd))
      (pathFindingNodeCostInfo:setCalculatedTotalCost)
      (tset (. self.pathFindingNodeCostInfoAdjacencyList (+ (geographicMapCellPosition:getId) 1)) (+ (goingToGeographicMapCellPosition:getId) 1) pathFindingNodeCostInfo))
    (do
      (pathFindingNodeCostInfo:setCostFromStart costFromStart)
      (pathFindingNodeCostInfo:setCostToEnd costToEnd)
      (pathFindingNodeCostInfo:setCalculatedTotalCost)))
  pathFindingNodeCostInfo)
(fn PathFindingNodeCostInfoFactory.getInstance_j2 [self goingToFromGeographicMapCellPosition geographicMapCellPosition]
  (. (. self.pathFindingNodeCostInfoAdjacencyList (+ (geographicMapCellPosition:getId) 1)) (+ (goingToFromGeographicMapCellPosition:getId) 1)))
(fn PathFindingNodeCostInfoFactory.getInstance [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:getInstance_j4 ...))
    (do
      (if (= count 2)
        (do
          (self:getInstance_j2 ...))
        (do
          (var parent (. (getmetatable PathFindingNodeCostInfoFactory) "__index"))
          (if parent.getInstance
            (do
              (parent.getInstance self ...))
            (do
              (error (.. "No method getInstance takes " (.. count " arguments")))
              (values))))))))
(set PathFindingNodeCostInfoFactory.getInstance__jdispatcher PathFindingNodeCostInfoFactory.getInstance)
(fn PathFindingNodeCostInfoFactory.getTotalCost [self geographicMapInterface comingFromGeographicMapCellPosition geographicMapCellPosition]
  (. (self:getInstance comingFromGeographicMapCellPosition geographicMapCellPosition) "totalCostP"))
(do
  (java_overload PathFindingNodeCostInfoFactory "getTotalCost" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicGeographicMap"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))) (or (= java_a3 nil) (java_is java_a3 "GeographicMapCellPosition"))))))
PathFindingNodeCostInfoFactory

