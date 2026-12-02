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
;; package org.allbinary.game.layer.geographic.map
(var MiniMapLayer {})
(tset package.loaded "org.allbinary.game.layer.geographic.map.MiniMapLayer" MiniMapLayer)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var CircleFilledAnimation (java_lazy "org.allbinary.animation.vector.CircleFilledAnimation"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var ColorCompositeInterface (java_lazy "org.allbinary.graphics.color.ColorCompositeInterface"))
(var AllBinaryLayer (require "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var BasicGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellPositionEvent (java_lazy "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent"))
(var GeographicMapCellPositionEventHandler (java_lazy "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler"))
(var GeographicMapCellPositionEventListenerInterface (java_lazy "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventListenerInterface"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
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
(set MiniMapLayer.__index MiniMapLayer)
(set MiniMapLayer.className "MiniMapLayer")
(set MiniMapLayer.javaClassName "org.allbinary.game.layer.geographic.map.MiniMapLayer")
(setmetatable MiniMapLayer {"__index" AllBinaryLayer})
(set MiniMapLayer.java_implements " GeographicMapCellPositionEventListenerInterface ")
(do
  (set MiniMapLayer.java_interfaces (fn []
      [GeographicMapCellPositionEventListenerInterface])))
(fn MiniMapLayer._init_fields [self]
  (if (= self.allBinaryTiledLayer nil)
    (do
      (set self.allBinaryTiledLayer nil)))
  (if (= self.geographicMapCellPositionFactory nil)
    (do
      (set self.geographicMapCellPositionFactory nil)))
  (if (= (. self "list") nil)
    (do
      (tset self "list" nil)))
  (if (= self.basicColorList nil)
    (do
      (set self.basicColorList nil)))
  (if (= self.positionList nil)
    (do
      (set self.positionList nil)))
  (if (= self.animationInterface nil)
    (do
      (set self.animationInterface nil))))
(fn MiniMapLayer._jinit [self geographicMapInterface viewPosition]
  (java_super_init AllBinaryLayer self (. (StringUtil.getInstance) "EMPTY_STRING") (Rectangle.new (: (PointFactory.getInstance) "createXY" 0 (viewPosition:getY)) (: (geographicMapInterface:getAllBinaryTiledLayer) "getWidth") (: (geographicMapInterface:getAllBinaryTiledLayer) "getHeight")) viewPosition)
  (MiniMapLayer._init_fields self)
  (set self.allBinaryTiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (set self.geographicMapCellPositionFactory (geographicMapInterface:getGeographicMapCellPositionFactory))
  (set self.animationInterface (CircleFilledAnimation.new (self.allBinaryTiledLayer:getCellWidth) (self.allBinaryTiledLayer:getCellHeight) (. (BasicColorFactory.getInstance) "WHITE")))
  (tset self "list" (BasicArrayListD.new))
  (set self.basicColorList (BasicArrayListD.new))
  (set self.positionList (BasicArrayListD.new))
  (: (GeographicMapCellPositionEventHandler.getInstance) "addListener" self)
  (self:init)
  self)
(fn MiniMapLayer.new [...]
  (var self (setmetatable {} MiniMapLayer))
  (MiniMapLayer._jinit self ...)
  self)
(fn MiniMapLayer.init [self]
  (self.allBinaryTiledLayer:setPosition self.x self.y self.z)
  (values))
(java_overload MiniMapLayer "init" 0)
(fn MiniMapLayer.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload MiniMapLayer "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn MiniMapLayer.onRemoveGeographicMapCellPositionEvent [self geographicMapCellPositionEvent]
  (var colorCompositeInterface (geographicMapCellPositionEvent:getSource))
  (var index (: (. self "list") "indexOf" colorCompositeInterface))
  (if (>= index 0)
    (do
      (: (. self "list") "removeAt" index)
      (self.basicColorList:removeAt index)
      (self.positionList:removeAt index))))
(do
  (java_overload MiniMapLayer "onRemoveGeographicMapCellPositionEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPositionEvent"))))))
(fn MiniMapLayer.onGeographicMapCellPositionEvent [self geographicMapCellPositionEvent]
  (var colorCompositeInterface (geographicMapCellPositionEvent:getSource))
  (var layerIndex (- 1))
  (var size (: (. self "list") "size"))
  (var nextColorCompositeInterface nil)
  (var jf_brk_32 false)
  (for [index 0 (- size 1) &until jf_brk_32]
    (set nextColorCompositeInterface (: (. self "list") "get" index))
    (if (rawequal nextColorCompositeInterface colorCompositeInterface)
      (do
        (set layerIndex index)
        (set jf_brk_32 true))))
  (var geographicMapCellPosition (self.geographicMapCellPositionFactory:getInstance (geographicMapCellPositionEvent:getGeographicMapCellPosition)))
  (var point (geographicMapCellPosition:getPoint))
  (if (rawequal layerIndex (- 1))
    (do
      (: (. self "list") "add" colorCompositeInterface)
      (var basicColor (colorCompositeInterface:getBasicColorP))
      (self.basicColorList:add basicColor)
      (self.positionList:add point)
      (set layerIndex (- (self.basicColorList:size) 1)))
    (do
      (: self.positionList "set" layerIndex point))))
(do
  (java_overload MiniMapLayer "onGeographicMapCellPositionEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPositionEvent"))))))
(fn MiniMapLayer.paintDots [self graphics]
  (var localPositionList self.positionList)
  (var localBasicColorList self.basicColorList)
  (var length_jf (localPositionList:size))
  (var point nil)
  (var basicColor nil)
  (do
    (var index length_jf)
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set point (localPositionList:get index))
      (set basicColor (localBasicColorList:get index))
      (graphics:setColor ((. (require "allbinary_java") "number_value") basicColor "intValue"))
      (self.animationInterface:setBasicColorP basicColor)
      (self.animationInterface:paintXY graphics (+ (point:getX) self.x) (+ (point:getY) self.y)))))
(do
  (java_overload MiniMapLayer "paintDots" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn MiniMapLayer.paint [self graphics]
  (self.allBinaryTiledLayer:paint graphics)
  (self:paintDots graphics)
  (values))
(do
  (java_overload MiniMapLayer "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
MiniMapLayer

