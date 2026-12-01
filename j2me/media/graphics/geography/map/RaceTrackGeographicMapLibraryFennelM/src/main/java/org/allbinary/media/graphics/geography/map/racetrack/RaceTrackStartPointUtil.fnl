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
;; package org.allbinary.media.graphics.geography.map.racetrack
(var RaceTrackStartPointUtil {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil" RaceTrackStartPointUtil)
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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var PathFindingInfo (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo"))
(var PathFindingNode (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode"))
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
(set RaceTrackStartPointUtil.__index RaceTrackStartPointUtil)
(set RaceTrackStartPointUtil.className "RaceTrackStartPointUtil")
(set RaceTrackStartPointUtil.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil")
(fn RaceTrackStartPointUtil._jinit [self]
  self)
(fn RaceTrackStartPointUtil.new []
  (RaceTrackStartPointUtil._jinit (setmetatable {} RaceTrackStartPointUtil)))
(fn RaceTrackStartPointUtil.get [geographicMapInterface pathFindingInfo index]
  (var list_jf (pathFindingInfo:getStartPathFindingNodeList))
  (var startPathFindingNode (list_jf:get index))
  (var geographicMapCellPosition startPathFindingNode.geographicMapCellPosition)
  (var point (geographicMapCellPosition:getPoint))
  (: (PointFactory.getInstance) "createXY" (point:getX) (+ (point:getY) (: (geographicMapInterface:getAllBinaryTiledLayer) "getHalfCellHeight"))))
RaceTrackStartPointUtil

