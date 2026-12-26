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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var PathFindingInfoInterface (require "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfoInterface"))
(var GeographicPathFinderBase (java_lazy "org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase"))
(var PathFindingNode (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode"))
(var PathFindingNodeCostInfoFactoryBase (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase"))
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
(set PathFindingInfo.__index PathFindingInfo)
(set PathFindingInfo.className "PathFindingInfo")
(set PathFindingInfo.javaClassName "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo")
(set PathFindingInfo.java_implements " PathFindingInfoInterface ")
(do
  (set PathFindingInfo.java_interfaces (fn []
      [PathFindingInfoInterface])))
(fn PathFindingInfo._init_fields [self]
  (set self.pathFinder_pPathFindingInfo GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE)
  (if (= self.startPathFindingNodeList_pPathFindingInfo nil)
    (do
      (set self.startPathFindingNodeList_pPathFindingInfo nil)))
  (if (= self.endPathFindingNodeList_pPathFindingInfo nil)
    (do
      (set self.endPathFindingNodeList_pPathFindingInfo nil)))
  (if (= self.pathFindingNodeCostInfoFactoryInterface_pPathFindingInfo nil)
    (do
      (set self.pathFindingNodeCostInfoFactoryInterface_pPathFindingInfo nil))))
(fn PathFindingInfo._jinit [self pathFindingNodeCostInfoFactoryInterface startPathFindingNodeList endPathFindingNodeList]
  (PathFindingInfo._init_fields self)
  (set self.pathFindingNodeCostInfoFactoryInterface_pPathFindingInfo pathFindingNodeCostInfoFactoryInterface)
  (set self.startPathFindingNodeList_pPathFindingInfo startPathFindingNodeList)
  (set self.endPathFindingNodeList_pPathFindingInfo endPathFindingNodeList)
  self)
(fn PathFindingInfo.new [...]
  (var self (setmetatable {} PathFindingInfo))
  (PathFindingInfo._jinit self ...)
  self)
(fn PathFindingInfo.getStartPathFindingNodeList [self]
  self.startPathFindingNodeList_pPathFindingInfo)
(fn PathFindingInfo.getEndPathFindingNodeList [self]
  self.endPathFindingNodeList_pPathFindingInfo)
(fn PathFindingInfo.getPathFinder [self]
  self.pathFinder_pPathFindingInfo)
(fn PathFindingInfo.addStartPathFindingNode [self startPathFindingNode]
  (self.startPathFindingNodeList_pPathFindingInfo:add startPathFindingNode)
  (values))
(fn PathFindingInfo.addEndPathFindingNode [self endPathFindingNode]
  (self.endPathFindingNodeList_pPathFindingInfo:add endPathFindingNode)
  (values))
(fn PathFindingInfo.setPathFinder [self pathFinder]
  (set self.pathFinder_pPathFindingInfo pathFinder))
(fn PathFindingInfo.getPathFindingNodeCostInfoFactoryInterface [self]
  self.pathFindingNodeCostInfoFactoryInterface_pPathFindingInfo)
(set PathFindingInfo.NULL_PATH_FINDING_INFO (PathFindingInfo.new PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE (: (BasicArrayListUtil.getInstance) "getImmutableInstance") (: (BasicArrayListUtil.getInstance) "getImmutableInstance")))
PathFindingInfo

