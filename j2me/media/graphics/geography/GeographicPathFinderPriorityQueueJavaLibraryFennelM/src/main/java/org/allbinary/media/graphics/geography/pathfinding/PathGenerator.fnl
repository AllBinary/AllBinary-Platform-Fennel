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

