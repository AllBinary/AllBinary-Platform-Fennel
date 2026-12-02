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
(var SelectionHudPaintable {})
(tset package.loaded "org.allbinary.game.layer.SelectionHudPaintable" SelectionHudPaintable)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var InitUpdatePaintable (require "org.allbinary.graphics.paint.InitUpdatePaintable"))
(var CommonButtons (java_lazy "org.allbinary.input.motion.button.CommonButtons"))
(var TouchButtonLocationHelper (java_lazy "org.allbinary.input.motion.button.TouchButtonLocationHelper"))
(var PrimitiveLongUtil (java_lazy "org.allbinary.logic.math.PrimitiveLongUtil"))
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
(set SelectionHudPaintable.__index SelectionHudPaintable)
(set SelectionHudPaintable.className "SelectionHudPaintable")
(set SelectionHudPaintable.javaClassName "org.allbinary.game.layer.SelectionHudPaintable")
(setmetatable SelectionHudPaintable {"__index" InitUpdatePaintable})
(set SelectionHudPaintable.java_implements " UpdateMyFontInterface ")
(do
  (set SelectionHudPaintable.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn SelectionHudPaintable._init_fields [self]
  (set self.y (+ (. (CommonButtons.getInstance) "STANDARD_BUTTON_SIZE") 17))
  (if (= self.primitiveLongUtil nil)
    (do
      (set self.primitiveLongUtil nil)))
  (set self.updateMyFontProcessor (UpdateMyFontProcessor.new self))
  (set self.myFontProcessor self.updateMyFontProcessor)
  (if (= self.x nil)
    (do
      (set self.x 0)))
  (if (= self.textX nil)
    (do
      (set self.textX 0)))
  (if (= self.imageX nil)
    (do
      (set self.imageX 0)))
  (set self.basicColor (. (BasicColorFactory.getInstance) "BLACK"))
  (if (= self.color nil)
    (do
      (set self.color 0)))
  (if (= self.width nil)
    (do
      (set self.width 0)))
  (if (= self.height nil)
    (do
      (set self.height 0)))
  (set self.name_f (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.animationInterface (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
  (set self.backgroundColor ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "GREY") "intValue")))
(fn SelectionHudPaintable._jinit [self]
  (java_super_init InitUpdatePaintable self)
  (SelectionHudPaintable._init_fields self)
  (self:update)
  (set self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen 10000))
  self)
(fn SelectionHudPaintable.new [...]
  (var self (setmetatable {} SelectionHudPaintable))
  (SelectionHudPaintable._jinit self ...)
  self)
(fn SelectionHudPaintable.updateMeasurement [self graphics]
  (var commonButtons (CommonButtons.getInstance))
  (var font (graphics:getFont))
  (self:setHeight (+ commonButtons.STANDARD_BUTTON_SIZE (font:getHeight)))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(do
  (java_overload SelectionHudPaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn SelectionHudPaintable.update [self]
  (var commonButtons (CommonButtons.getInstance))
  (var touchButtonLocationHelper (TouchButtonLocationHelper.new))
  (var displayInfoSingleton (DisplayInfoSingleton.getInstance))
  (set self.x (+ commonButtons.STANDARD_BUTTON_SIZE (touchButtonLocationHelper:getColumnsRemainderHalf)))
  (set self.textX (+ (self:getX) 4))
  (set self.width (- (displayInfoSingleton:getLastWidth) (* (self:getX) 2)))
  (set self.imageX (- (+ (self:getWidth) (touchButtonLocationHelper:getColumnsRemainderHalf)) 10))
  (set self.myFontProcessor self.updateMyFontProcessor))
(java_overload SelectionHudPaintable "update" 0)
(fn SelectionHudPaintable.updateSelectionInfo [self] nil)
(java_overload SelectionHudPaintable "updateSelectionInfo" 0)
(fn SelectionHudPaintable.updateInfo [self] nil)
(java_overload SelectionHudPaintable "updateInfo" 0)
(fn SelectionHudPaintable.getPrimitiveLongUtil [self]
  self.primitiveLongUtil)
(java_overload SelectionHudPaintable "getPrimitiveLongUtil" 0)
(fn SelectionHudPaintable.setAnimationInterface [self animationInterface]
  (set self.animationInterface animationInterface))
(do
  (java_overload SelectionHudPaintable "setAnimationInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Animation"))))))
(fn SelectionHudPaintable.getAnimationInterface [self]
  self.animationInterface)
(java_overload SelectionHudPaintable "getAnimationInterface" 0)
(fn SelectionHudPaintable.setName [self name]
  (set self.name_f name))
(do
  (java_overload SelectionHudPaintable "setName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn SelectionHudPaintable.getName [self]
  self.name_f)
(java_overload SelectionHudPaintable "getName" 0)
(fn SelectionHudPaintable.setBasicColorP [self basicColor]
  (set self.basicColor basicColor)
  (self:setColor ((. (require "allbinary_java") "number_value") basicColor "intValue"))
  (values))
(do
  (java_overload SelectionHudPaintable "setBasicColorP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn SelectionHudPaintable.getBasicColorP [self]
  self.basicColor)
(java_overload SelectionHudPaintable "getBasicColorP" 0)
(fn SelectionHudPaintable.setColor [self color]
  (set self.color color))
(do
  (java_overload SelectionHudPaintable "setColor" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn SelectionHudPaintable.getColor [self]
  self.color)
(java_overload SelectionHudPaintable "getColor" 0)
(fn SelectionHudPaintable.getWidth [self]
  self.width)
(java_overload SelectionHudPaintable "getWidth" 0)
(fn SelectionHudPaintable.setHeight [self height]
  (set self.height height))
(do
  (java_overload SelectionHudPaintable "setHeight" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn SelectionHudPaintable.getHeight [self]
  self.height)
(java_overload SelectionHudPaintable "getHeight" 0)
(fn SelectionHudPaintable.getX [self]
  self.x)
(java_overload SelectionHudPaintable "getX" 0)
(fn SelectionHudPaintable.paint [self graphics]
  (self.myFontProcessor:process graphics)
  (graphics:setColor self.backgroundColor)
  (graphics:drawRect (self:getX) self.y (self:getWidth) (self:getHeight))
  (graphics:setColor (self:getColor))
  (graphics:drawString (self:getName) self.textX self.y 0)
  (values))
(do
  (java_overload SelectionHudPaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
SelectionHudPaintable

