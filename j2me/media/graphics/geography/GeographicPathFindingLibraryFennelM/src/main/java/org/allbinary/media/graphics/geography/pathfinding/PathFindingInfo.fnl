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
(var PathFindingInfo {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo" PathFindingInfo)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var PathFindingInfoInterface (require "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfoInterface"))
(var GeographicPathFinderBase (java_lazy "org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase"))
(var PathFindingNode (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode"))
(var PathFindingNodeCostInfoFactoryBase (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase"))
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
(set PathFindingInfo.__index PathFindingInfo)
(set PathFindingInfo.className "PathFindingInfo")
(set PathFindingInfo.javaClassName "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo")
(set PathFindingInfo.java_implements " PathFindingInfoInterface ")
(do
  (set PathFindingInfo.java_interfaces (fn []
      [PathFindingInfoInterface])))
(fn PathFindingInfo._init_fields [self]
  (set self.pathFinder GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE)
  (if (= self.startPathFindingNodeList nil)
    (do
      (set self.startPathFindingNodeList nil)))
  (if (= self.endPathFindingNodeList nil)
    (do
      (set self.endPathFindingNodeList nil)))
  (if (= self.pathFindingNodeCostInfoFactoryInterface nil)
    (do
      (set self.pathFindingNodeCostInfoFactoryInterface nil))))
(fn PathFindingInfo._jinit [self pathFindingNodeCostInfoFactoryInterface startPathFindingNodeList endPathFindingNodeList]
  (PathFindingInfo._init_fields self)
  (set self.pathFindingNodeCostInfoFactoryInterface pathFindingNodeCostInfoFactoryInterface)
  (set self.startPathFindingNodeList startPathFindingNodeList)
  (set self.endPathFindingNodeList endPathFindingNodeList)
  self)
(fn PathFindingInfo.new [...]
  (var self (setmetatable {} PathFindingInfo))
  (PathFindingInfo._jinit self ...)
  self)
(fn PathFindingInfo.getStartPathFindingNodeList [self]
  self.startPathFindingNodeList)
(fn PathFindingInfo.getEndPathFindingNodeList [self]
  self.endPathFindingNodeList)
(fn PathFindingInfo.getPathFinder [self]
  self.pathFinder)
(fn PathFindingInfo.addStartPathFindingNode [self startPathFindingNode]
  (self.startPathFindingNodeList:add startPathFindingNode)
  (values))
(fn PathFindingInfo.addEndPathFindingNode [self endPathFindingNode]
  (self.endPathFindingNodeList:add endPathFindingNode)
  (values))
(fn PathFindingInfo.setPathFinder [self pathFinder]
  (set self.pathFinder pathFinder))
(fn PathFindingInfo.getPathFindingNodeCostInfoFactoryInterface [self]
  self.pathFindingNodeCostInfoFactoryInterface)
(set PathFindingInfo.NULL_PATH_FINDING_INFO (PathFindingInfo.new PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE (: (BasicArrayListUtil.getInstance) "getImmutableInstance") (: (BasicArrayListUtil.getInstance) "getImmutableInstance")))
PathFindingInfo

