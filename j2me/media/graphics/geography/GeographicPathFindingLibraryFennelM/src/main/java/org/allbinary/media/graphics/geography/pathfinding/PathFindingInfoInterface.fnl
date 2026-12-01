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
(var PathFindingInfoInterface {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfoInterface" PathFindingInfoInterface)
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
(var GeographicPathFinderBase (java_lazy "org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase"))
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
(set PathFindingInfoInterface.__index PathFindingInfoInterface)
(set PathFindingInfoInterface.className "PathFindingInfoInterface")
(set PathFindingInfoInterface.javaClassName "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfoInterface")
(fn PathFindingInfoInterface.getStartPathFindingNodeList [self]
  (error "abstract method getStartPathFindingNodeList")
  (values))
(fn PathFindingInfoInterface.getEndPathFindingNodeList [self]
  (error "abstract method getEndPathFindingNodeList")
  (values))
(fn PathFindingInfoInterface.getPathFinder [self]
  (error "abstract method getPathFinder")
  (values))
PathFindingInfoInterface

