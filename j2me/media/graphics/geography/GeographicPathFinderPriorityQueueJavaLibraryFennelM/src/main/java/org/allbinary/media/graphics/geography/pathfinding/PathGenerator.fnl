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
(var PathGenerator {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.PathGenerator" PathGenerator)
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
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var PathGeneratorInterface (require "org.allbinary.media.graphics.geography.pathfinding.PathGeneratorInterface"))
(var GeographicPathFinderBase (java_lazy "org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase"))
(var MultipassState (java_lazy "org.allbinary.media.graphics.geography.pathfinding.MultipassState"))
(var PathFindingInfo (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo"))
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
(set PathGenerator.__index PathGenerator)
(set PathGenerator.className "PathGenerator")
(set PathGenerator.javaClassName "org.allbinary.media.graphics.geography.pathfinding.PathGenerator")
(set PathGenerator.java_implements " PathGeneratorInterface ")
(do
  (set PathGenerator.java_interfaces (fn []
      [PathGeneratorInterface])))
(fn PathGenerator.getInstance []
  PathGenerator.SINGLETON)
(fn PathGenerator._jinit [self]
  self)
(fn PathGenerator.new [...]
  (var self (setmetatable {} PathGenerator))
  (PathGenerator._jinit self ...)
  self)
(fn PathGenerator.init [self geographicMapInterface totalPaths] nil)
(fn PathGenerator.getInstanceNoCache [self geographicMapInterface pathFindingInfo totalPaths]
  (var geographicMapCellPositionBasicArrayList (self:create geographicMapInterface pathFindingInfo totalPaths))
  geographicMapCellPositionBasicArrayList)
(fn PathGenerator.createList [self geographicMapInterface geographicMapCellHistory pathFindingInfo totalPaths]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn PathGenerator.create [self geographicMapInterface pathFindingInfo totalPaths]
  (var startPathFindingNodeList (pathFindingInfo:getStartPathFindingNodeList))
  (var endPathFindingNodeList (pathFindingInfo:getEndPathFindingNodeList))
  (var geographicPathFinderInterface (pathFindingInfo:getPathFinder))
  (var geographicMapCellPositionBasicArrayList (geographicPathFinderInterface:searchTotalPath startPathFindingNodeList endPathFindingNodeList totalPaths))
  geographicMapCellPositionBasicArrayList)
(fn PathGenerator.createN [self geographicMapInterface pathFindingInfo totalPaths multipassState]
  (var startPathFindingNodeList (pathFindingInfo:getStartPathFindingNodeList))
  (var endPathFindingNodeList (pathFindingInfo:getEndPathFindingNodeList))
  (var geographicPathFinderInterface (pathFindingInfo:getPathFinder))
  (var geographicMapCellPositionBasicArrayList (geographicPathFinderInterface:searchTotalPathN startPathFindingNodeList endPathFindingNodeList totalPaths multipassState))
  geographicMapCellPositionBasicArrayList)
(fn PathGenerator.isValid [self pathList geographicMapCellHistory]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set PathGenerator.SINGLETON (PathGenerator.new))
PathGenerator

