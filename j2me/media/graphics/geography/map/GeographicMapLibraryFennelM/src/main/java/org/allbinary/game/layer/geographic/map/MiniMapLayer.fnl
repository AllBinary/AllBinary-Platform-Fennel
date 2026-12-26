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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MiniMapLayer {})
(tset package.loaded "org.allbinary.game.layer.geographic.map.MiniMapLayer" MiniMapLayer)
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
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(set MiniMapLayer.__index MiniMapLayer)
(set MiniMapLayer.className "MiniMapLayer")
(set MiniMapLayer.javaClassName "org.allbinary.game.layer.geographic.map.MiniMapLayer")
(setmetatable MiniMapLayer {"__index" AllBinaryLayer})
(set MiniMapLayer.java_implements " GeographicMapCellPositionEventListenerInterface ")
(do
  (set MiniMapLayer.java_interfaces (fn []
      [GeographicMapCellPositionEventListenerInterface])))
(fn MiniMapLayer._init_fields [self]
  (set self.lockObject_pMiniMapLayer (SynchObject.new))
  (if (= self.allBinaryTiledLayer nil)
    (do
      (set self.allBinaryTiledLayer nil)))
  (if (= self.geographicMapCellPositionFactory_pMiniMapLayer nil)
    (do
      (set self.geographicMapCellPositionFactory_pMiniMapLayer nil)))
  (if (= self.list_pMiniMapLayer nil)
    (do
      (set self.list_pMiniMapLayer nil)))
  (if (= self.basicColorList_pMiniMapLayer nil)
    (do
      (set self.basicColorList_pMiniMapLayer nil)))
  (if (= self.positionList_pMiniMapLayer nil)
    (do
      (set self.positionList_pMiniMapLayer nil)))
  (if (= self.animationInterface_pMiniMapLayer nil)
    (do
      (set self.animationInterface_pMiniMapLayer nil))))
(fn MiniMapLayer._jinit [self geographicMapInterface viewPosition]
  (java_super_init AllBinaryLayer self (. (StringUtil.getInstance) "EMPTY_STRING") (Rectangle.new (: (PointFactory.getInstance) "createXY" 0 (viewPosition:getY)) (: (geographicMapInterface:getAllBinaryTiledLayer) "getWidth") (: (geographicMapInterface:getAllBinaryTiledLayer) "getHeight")) viewPosition)
  (MiniMapLayer._init_fields self)
  (set self.allBinaryTiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (set self.geographicMapCellPositionFactory_pMiniMapLayer (geographicMapInterface:getGeographicMapCellPositionFactory))
  (set self.animationInterface_pMiniMapLayer (CircleFilledAnimation.new (self.allBinaryTiledLayer:getCellWidth) (self.allBinaryTiledLayer:getCellHeight) (. (BasicColorFactory.getInstance) "WHITE")))
  (set self.list_pMiniMapLayer (BasicArrayListD.new))
  (set self.basicColorList_pMiniMapLayer (BasicArrayListD.new))
  (set self.positionList_pMiniMapLayer (BasicArrayListD.new))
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
(java_overload MiniMapLayer "init" 0 nil "")
(fn MiniMapLayer.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload MiniMapLayer "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject")))) "ClassOrInterfaceType:AllBinaryEventObject"))
(fn MiniMapLayer.onRemoveGeographicMapCellPositionEvent [self geographicMapCellPositionEvent]
  (do
    (if (= self.lockObject_pMiniMapLayer nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var colorCompositeInterface (geographicMapCellPositionEvent:getSource))
    (var index (self.list_pMiniMapLayer:indexOf colorCompositeInterface))
    (if (>= index 0)
      (do
        (self.list_pMiniMapLayer:removeAt index)
        (self.basicColorList_pMiniMapLayer:removeAt index)
        (self.positionList_pMiniMapLayer:removeAt index)))))
(do
  (java_overload MiniMapLayer "onRemoveGeographicMapCellPositionEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPositionEvent")))) "ClassOrInterfaceType:GeographicMapCellPositionEvent"))
(fn MiniMapLayer.onGeographicMapCellPositionEvent [self geographicMapCellPositionEvent]
  (do
    (if (= self.lockObject_pMiniMapLayer nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var colorCompositeInterface (geographicMapCellPositionEvent:getSource))
    (var layerIndex (- 1))
    (var size (self.list_pMiniMapLayer:size))
    (var nextColorCompositeInterface nil)
    (var jf_brk_41 false)
    (for [index 0 (- size 1) &until jf_brk_41]
      (set nextColorCompositeInterface (self.list_pMiniMapLayer:get index))
      (if (rawequal nextColorCompositeInterface colorCompositeInterface)
        (do
          (set layerIndex index)
          (set jf_brk_41 true))))
    (var geographicMapCellPosition (self.geographicMapCellPositionFactory_pMiniMapLayer:getInstance (geographicMapCellPositionEvent:getGeographicMapCellPosition)))
    (var point (geographicMapCellPosition:getPoint))
    (if (rawequal layerIndex (- 1))
      (do
        (self.list_pMiniMapLayer:add colorCompositeInterface)
        (var basicColor (colorCompositeInterface:getBasicColorP))
        (self.basicColorList_pMiniMapLayer:add basicColor)
        (self.positionList_pMiniMapLayer:add point)
        (set layerIndex (- (self.basicColorList_pMiniMapLayer:size) 1)))
      (do
        (: self.positionList_pMiniMapLayer "set" layerIndex point)))))
(do
  (java_overload MiniMapLayer "onGeographicMapCellPositionEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPositionEvent")))) "ClassOrInterfaceType:GeographicMapCellPositionEvent"))
(fn MiniMapLayer.paintDots [self graphics]
  (var localPositionList self.positionList_pMiniMapLayer)
  (var localBasicColorList self.basicColorList_pMiniMapLayer)
  (var length_jf (localPositionList:size))
  (var point nil)
  (var basicColor nil)
  (do
    (var index length_jf)
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (set point (localPositionList:get index))
      (set basicColor (localBasicColorList:get index))
      (graphics:setColor ((. (require "allbinary_java") "number_value") basicColor "intValue"))
      (self.animationInterface_pMiniMapLayer:setBasicColorP basicColor)
      (self.animationInterface_pMiniMapLayer:paintXY graphics (- (band (+ (+ (point:getX) self.x) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (point:getY) self.y) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
(do
  (java_overload MiniMapLayer "paintDots" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn MiniMapLayer.paint [self graphics]
  (self.allBinaryTiledLayer:paint graphics)
  (self:paintDots graphics)
  (values))
(do
  (java_overload MiniMapLayer "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
MiniMapLayer

