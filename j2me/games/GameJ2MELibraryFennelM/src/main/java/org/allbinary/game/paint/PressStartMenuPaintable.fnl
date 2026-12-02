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
;; package org.allbinary.game.paint
(var PressStartMenuPaintable {})
(tset package.loaded "org.allbinary.game.paint.PressStartMenuPaintable" PressStartMenuPaintable)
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
(var AppletUtil (java_lazy "org.allbinary.AppletUtil"))
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var Paintable (require "org.allbinary.graphics.paint.Paintable"))
(var TouchScreenFactory (java_lazy "org.allbinary.input.motion.button.TouchScreenFactory"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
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
(set PressStartMenuPaintable.__index PressStartMenuPaintable)
(set PressStartMenuPaintable.className "PressStartMenuPaintable")
(set PressStartMenuPaintable.javaClassName "org.allbinary.game.paint.PressStartMenuPaintable")
(setmetatable PressStartMenuPaintable {"__index" Paintable})
(set PressStartMenuPaintable.java_implements " UpdateMyFontInterface ")
(do
  (set PressStartMenuPaintable.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn PressStartMenuPaintable._init_fields [self]
  (set self.displayInfo (DisplayInfoSingleton.getInstance))
  (set self.PRESS_START "Press Screen To Start")
  (set self.KEY_START "Press or Click F2 To Begin")
  (set self.MENU_START "Press Start From The Menu To Begin")
  (set self.myFontProcessor (UpdateMyFontProcessor.new self))
  (set self.startString (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.timeDelayHelper (TimeDelayHelper.new 1100))
  (if (= self.flash nil)
    (do
      (set self.flash false)))
  (set self.anchor Anchor.TOP_LEFT)
  (if (= self.beginWidth nil)
    (do
      (set self.beginWidth 0)))
  (if (= self.line nil)
    (do
      (set self.line 0))))
(fn PressStartMenuPaintable._jinit [self]
  (java_super_init Paintable self)
  (PressStartMenuPaintable._init_fields self)
  (if (: (TouchScreenFactory.getInstance) "isTouch")
    (do
      (set self.startString self.PRESS_START)) (AppletUtil.isAppletLoader self)
    (do
      (set self.startString self.KEY_START))
    (do
      (set self.startString self.MENU_START)))
  self)
(fn PressStartMenuPaintable.new [...]
  (var self (setmetatable {} PressStartMenuPaintable))
  (PressStartMenuPaintable._jinit self ...)
  self)
(fn PressStartMenuPaintable.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.beginWidth (// (pick-values 1 (: (graphics:getFont) "stringWidth" self.startString)) (lshift 1 1)))
  (set self.line (+ (* 4 (MyFontProcessor.defaultCharWidth font)) (// (pick-values 1 (font:getHeight)) (lshift 1 1))))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(do
  (java_overload PressStartMenuPaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn PressStartMenuPaintable.paint [self graphics]
  (if (self.timeDelayHelper:isTimeTNT)
    (do
      (if (self:isFlash)
        (do
          (self:setFlash false))
        (do
          (self:setFlash true)))))
  (if (self:isFlash)
    (do
      (self.myFontProcessor:process graphics)
      (graphics:drawString self.startString (- (self.displayInfo:getLastHalfWidth) self.beginWidth) (- (self.displayInfo:getLastHeight) self.line) self.anchor))))
(do
  (java_overload PressStartMenuPaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn PressStartMenuPaintable.setFlash [self flash]
  (set self.flash flash))
(do
  (java_overload PressStartMenuPaintable "setFlash" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn PressStartMenuPaintable.isFlash [self]
  self.flash)
(java_overload PressStartMenuPaintable "isFlash" 0)
PressStartMenuPaintable

