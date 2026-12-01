;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.game.layer
(var RTSLayerLogHelper {})
(tset package.loaded "org.allbinary.game.layer.RTSLayerLogHelper" RTSLayerLogHelper)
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
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var NamedAngle (java_lazy "org.allbinary.math.NamedAngle"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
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
(set RTSLayerLogHelper.__index RTSLayerLogHelper)
(set RTSLayerLogHelper.className "RTSLayerLogHelper")
(set RTSLayerLogHelper.javaClassName "org.allbinary.game.layer.RTSLayerLogHelper")
(fn RTSLayerLogHelper._jinit [self]
  self)
(fn RTSLayerLogHelper.new []
  (RTSLayerLogHelper._jinit (setmetatable {} RTSLayerLogHelper)))
(fn RTSLayerLogHelper.getInstance []
  RTSLayerLogHelper.instance_f)
(fn RTSLayerLogHelper.setClosestGeographicMapCellHistory [self associatedAdvancedRTSGameLayer pathsList] nil)
(fn RTSLayerLogHelper.trackTo [self associatedAdvancedRTSGameLayer nextUnvisitedPathGeographicMapCellPosition dx dy reason] nil)
(fn RTSLayerLogHelper.turnTo [self associatedAdvancedRTSGameLayer dx dy angleInfo angle movementAngle evading targetAngle] nil)
(fn RTSLayerLogHelper.doneMoving [self associatedAdvancedRTSGameLayer] nil)
(fn RTSLayerLogHelper.closeEnough [self associatedAdvancedRTSGameLayer] nil)
(fn RTSLayerLogHelper.movingLeft [self associatedAdvancedRTSGameLayer] nil)
(fn RTSLayerLogHelper.movingRight [self associatedAdvancedRTSGameLayer] nil)
(fn RTSLayerLogHelper.movingUp [self associatedAdvancedRTSGameLayer] nil)
(fn RTSLayerLogHelper.movingDown [self associatedAdvancedRTSGameLayer] nil)
(fn RTSLayerLogHelper.currentMoveEnded [self associatedAdvancedRTSGameLayer] nil)
(fn RTSLayerLogHelper.evade [self associatedAdvancedRTSGameLayer] nil)
(fn RTSLayerLogHelper.rotateLeft [self associatedAdvancedRTSGameLayer] nil)
(fn RTSLayerLogHelper.rotateRight [self associatedAdvancedRTSGameLayer] nil)
(fn RTSLayerLogHelper.handle [self associatedAdvancedRTSGameLayer movementAngle] nil)
(fn RTSLayerLogHelper.noRotation [self associatedAdvancedRTSGameLayer] nil)
(fn RTSLayerLogHelper.notOnPath [self associatedAdvancedRTSGameLayer geographicMapCellHistory currentGeographicMapCellPosition pathList] nil)
(set RTSLayerLogHelper.instance_f (RTSLayerLogHelper.new))
RTSLayerLogHelper

