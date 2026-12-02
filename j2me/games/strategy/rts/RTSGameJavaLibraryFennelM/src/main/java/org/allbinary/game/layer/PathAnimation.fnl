;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
(var PathAnimation {})
(tset package.loaded "org.allbinary.game.layer.PathAnimation" PathAnimation)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Animation (require "org.allbinary.animation.Animation"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var LinePathAnimation (java_lazy "org.allbinary.game.layer.LinePathAnimation"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var WaypointBehaviorBase (java_lazy "org.allbinary.game.layer.WaypointBehaviorBase"))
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
(set PathAnimation.__index PathAnimation)
(set PathAnimation.className "PathAnimation")
(set PathAnimation.javaClassName "org.allbinary.game.layer.PathAnimation")
(setmetatable PathAnimation {"__index" Animation})
(fn PathAnimation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.linePathAnimation nil)
    (do
      (set self.linePathAnimation nil)))
  (if (= self.pathFindingLayer nil)
    (do
      (set self.pathFindingLayer nil)))
  (set self.allBinaryGameLayerManagerP (AllBinaryGameLayerManager.getNullInstance))
  (set self.startColor (. (BasicColorFactory.getInstance) "RED"))
  (set self.middleColor (. (BasicColorFactory.getInstance) "BLUE"))
  (set self.endColor (. (BasicColorFactory.getInstance) "GREEN")))
(fn PathAnimation._jinit [self pathFindingLayer linePathAnimation]
  (java_super_init Animation self)
  (PathAnimation._init_fields self)
  (set self.pathFindingLayer pathFindingLayer)
  (set self.linePathAnimation linePathAnimation)
  self)
(fn PathAnimation.new [...]
  (var self (setmetatable {} PathAnimation))
  (PathAnimation._jinit self ...)
  self)
(fn PathAnimation.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  (set self.allBinaryGameLayerManagerP allBinaryGameLayerManager))
(do
  (java_overload PathAnimation "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))))))
(fn PathAnimation.nextFrame [self] nil)
(java_overload PathAnimation "nextFrame" 0)
(fn PathAnimation.paintXY [self graphics x y]
  (var (try_ok try_error try_value) (pcall (fn []
      (var waypointBehaviorBase (self.pathFindingLayer:getWaypointBehavior))
      (if (not (rawequal waypointBehaviorBase nil))
        (do
          (var geographicMapCellHistory (waypointBehaviorBase:getCurrentGeographicMapCellHistory))
          (var list_jf (geographicMapCellHistory:getTracked))
          (var size (list_jf:size))
          (if (> size 0)
            (do
              (var geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
              (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
              (var tiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
              (var geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
              (var nextPoint nil)
              (var point nil)
              (var start (- size 2))
              (for [index 0 (- (- size 1) 1)]
                (if (rawequal index start)
                  (do
                    (self:setBasicColorP self.startColor)
                    (self.basicSetColorUtil:setBasicColorP3 graphics (self:getBasicColorP) (self:getColor))) (geographicMapCellHistory:isVisited geographicMapCellPosition)
                  (do
                    (self:setBasicColorP self.endColor)
                    (self.basicSetColorUtil:setBasicColorP3 graphics (self:getBasicColorP) (self:getColor)))
                  (do
                    (self:setBasicColorP self.middleColor)
                    (self.basicSetColorUtil:setBasicColorP3 graphics (self:getBasicColorP) (self:getColor))))
                (set geographicMapCellPosition (list_jf:get index))
                (set point (geographicMapCellPosition:getMidPoint))
                (set geographicMapCellPosition (list_jf:get (+ index 1)))
                (set nextPoint (geographicMapCellPosition:getMidPoint))
                (self.linePathAnimation:paint graphics point nextPoint tiledLayer)))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:putF "Cleared Target" self (. (CanvasStrings.getInstance) "PAINT")))))
(do
  (java_overload PathAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
PathAnimation

