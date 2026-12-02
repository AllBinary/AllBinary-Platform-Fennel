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
;; package org.allbinary.animation.text
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CustomTextBoxIndexedAnimation {})
(tset package.loaded "org.allbinary.animation.text.CustomTextBoxIndexedAnimation" CustomTextBoxIndexedAnimation)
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
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var IndexedAnimation (require "org.allbinary.animation.IndexedAnimation"))
(var RawKeyEventListener (java_lazy "org.allbinary.game.input.event.RawKeyEventListener"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var CustomTextBox (java_lazy "org.allbinary.graphics.form.item.CustomTextBox"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var TextInterface (require "org.allbinary.animation.text.TextInterface"))
(var TextChangeListener (java_lazy "org.allbinary.animation.text.TextChangeListener"))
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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set CustomTextBoxIndexedAnimation.__index CustomTextBoxIndexedAnimation)
(set CustomTextBoxIndexedAnimation.className "CustomTextBoxIndexedAnimation")
(set CustomTextBoxIndexedAnimation.javaClassName "org.allbinary.animation.text.CustomTextBoxIndexedAnimation")
(setmetatable CustomTextBoxIndexedAnimation {"__index" IndexedAnimation})
(set CustomTextBoxIndexedAnimation.java_implements " RawKeyEventListener UpdateMyFontInterface TextInterface ")
(do
  (set CustomTextBoxIndexedAnimation.java_interfaces (fn []
      [RawKeyEventListener UpdateMyFontInterface TextInterface])))
(fn CustomTextBoxIndexedAnimation._init_fields [self]
  (if (= self.customTextBox nil)
    (do
      (set self.customTextBox nil)))
  (set self.lastText (. (StringUtil.getInstance) "INIT_STRING"))
  (set self.hasChanged true)
  (set self.textChangeListener (TextChangeListener.getInstance)))
(fn CustomTextBoxIndexedAnimation._jinit [self customTextBox]
  (java_super_init IndexedAnimation self (AnimationBehavior.getInstance))
  (CustomTextBoxIndexedAnimation._init_fields self)
  (set self.customTextBox customTextBox)
  self)
(fn CustomTextBoxIndexedAnimation.new [...]
  (var self (setmetatable {} CustomTextBoxIndexedAnimation))
  (CustomTextBoxIndexedAnimation._jinit self ...)
  self)
(fn CustomTextBoxIndexedAnimation.setBasicColorP [self basicColor]
  (: (self.customTextBox:getTextFieldItem) "setForegroundBasicColorP" basicColor)
  (values))
(do
  (java_overload CustomTextBoxIndexedAnimation "setBasicColorP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn CustomTextBoxIndexedAnimation.setBackgroundBasicColorP [self basicColor]
  (: (self.customTextBox:getTextFieldItem) "setBackgroundBasicColorP" basicColor)
  (values))
(do
  (java_overload CustomTextBoxIndexedAnimation "setBackgroundBasicColorP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn CustomTextBoxIndexedAnimation.setTextWithOnMeasure [self text textChangeListener]
  (self:setText text)
  (set self.textChangeListener textChangeListener))
(do
  (java_overload CustomTextBoxIndexedAnimation "setTextWithOnMeasure" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "TextChangeListener"))))))
(fn CustomTextBoxIndexedAnimation.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (self.textChangeListener:onMeasure)
  (set self.textChangeListener (TextChangeListener.getInstance)))
(do
  (java_overload CustomTextBoxIndexedAnimation "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn CustomTextBoxIndexedAnimation.setText [self text]
  (if (not (rawequal self.lastText text))
    (do
      (set self.hasChanged true)
      (set self.lastText text)
      (: (self.customTextBox:getTextFieldItem) "setString" text))))
(do
  (java_overload CustomTextBoxIndexedAnimation "setText" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn CustomTextBoxIndexedAnimation.getText [self]
  (: (self.customTextBox:getTextFieldItem) "getString"))
(java_overload CustomTextBoxIndexedAnimation "getText" 0)
(fn CustomTextBoxIndexedAnimation.onEventRaw [self keyCode deviceId repeated]
  (self.customTextBox:onEventRaw keyCode deviceId repeated)
  (values))
(do
  (java_overload CustomTextBoxIndexedAnimation "onEventRaw" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "boolean")))))
(fn CustomTextBoxIndexedAnimation.getFontHeight [self]
  (: (self.customTextBox:getTextFieldItem) "getFontHeight"))
(java_overload CustomTextBoxIndexedAnimation "getFontHeight" 0)
(fn CustomTextBoxIndexedAnimation.paintXY [self graphics x y]
  (self.customTextBox:paintXY graphics x y)
  (values))
(do
  (java_overload CustomTextBoxIndexedAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn CustomTextBoxIndexedAnimation.paintThreedXYZ [self graphics x y z] nil)
(do
  (java_overload CustomTextBoxIndexedAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(fn CustomTextBoxIndexedAnimation.getWidth [self]
  ((java_super IndexedAnimation "getWidth" 0) self))
(java_overload CustomTextBoxIndexedAnimation "getWidth" 0)
CustomTextBoxIndexedAnimation

