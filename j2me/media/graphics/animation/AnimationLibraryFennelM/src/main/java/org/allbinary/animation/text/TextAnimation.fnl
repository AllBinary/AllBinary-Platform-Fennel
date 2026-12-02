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
;; package org.allbinary.animation.text
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TextAnimation {})
(tset package.loaded "org.allbinary.animation.text.TextAnimation" TextAnimation)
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
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var SWTJOGLProcessor (java_lazy "org.allbinary.graphics.threed.SWTJOGLProcessor"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TextChangeListener (java_lazy "org.allbinary.animation.text.TextChangeListener"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set TextAnimation.__index TextAnimation)
(set TextAnimation.className "TextAnimation")
(set TextAnimation.javaClassName "org.allbinary.animation.text.TextAnimation")
(setmetatable TextAnimation {"__index" IndexedAnimation})
(set TextAnimation.java_implements " UpdateMyFontInterface ")
(do
  (set TextAnimation.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn TextAnimation._init_fields [self]
  (set self.updateMyFontProcessor (UpdateMyFontProcessor.new self))
  (set self.myFontProcessor self.updateMyFontProcessor)
  (set self.textArrayP (. (StringUtil.getInstance) "ONE_EMPTY_STRING_ARRAY"))
  (set self.anchor Anchor.TOP_LEFT)
  (set self.fontHeight 0)
  (set self.offsetY 0)
  (set self.textChangeListener (TextChangeListener.getInstance)))
(fn TextAnimation._jinit [self text animationBehavior]
  (java_super_init IndexedAnimation self animationBehavior)
  (TextAnimation._init_fields self)
  (self:setText text)
  self)
(fn TextAnimation.new [...]
  (var self (setmetatable {} TextAnimation))
  (TextAnimation._jinit self ...)
  self)
(fn TextAnimation.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.fontHeight (font:getHeight))
  (var adjustedFontHeight (java_int (* (- (+ self.fontHeight 0.0)) 2.00)))
  (set self.offsetY ((fn []
      (if (: (SWTJOGLProcessor.getInstance) "isJOGL")
        (do
          adjustedFontHeight)
        (do
          0)))))
  (self.textChangeListener:onMeasure)
  (set self.textChangeListener (TextChangeListener.getInstance))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(do
  (java_overload TextAnimation "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn TextAnimation.nextFrame [self] nil)
(java_overload TextAnimation "nextFrame" 0)
(fn TextAnimation.paintXY [self graphics x y]
  (self.myFontProcessor:process graphics)
  (self:paintXYNoUpdate graphics x y)
  (values))
(do
  (java_overload TextAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn TextAnimation.paintXYNoUpdate [self graphics x y]
  (self.basicSetColorUtil:setBasicColorP3 graphics (self:getBasicColorP) (self:getColor))
  (var size (or self.textArrayP.n (length self.textArrayP)))
  (for [index 0 (- size 1)]
    (graphics:drawString (. self.textArrayP (+ index 1)) x (+ (+ y self.offsetY) (* index self.fontHeight)) self.anchor)))
(do
  (java_overload TextAnimation "paintXYNoUpdate" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn TextAnimation.setTextWithOnMeasure [self text textChangeListener]
  (self:setText text)
  (set self.textChangeListener textChangeListener))
(do
  (java_overload TextAnimation "setTextWithOnMeasure" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "TextChangeListener"))))))
(fn TextAnimation.setText [self text]
  (var list_jf (BasicArrayListD.new))
  (if (> (length text) 0)
    (do
      (var index 0)
      (var startIndex 0)
      (var endIndex 0)
      (var jf_brk_43 false)
      (while (and (not jf_brk_43) (>= index 0))
        (set startIndex index)
        (set index (- (or (string.find text "\n" (+ startIndex 1) true) 0) 1))
        (set endIndex index)
        (if (< index 0)
          (do
            (set endIndex (length text))))
        (list_jf:add (string.sub text (+ startIndex 1) endIndex))
        (if (< index 0)
          (do
            (set jf_brk_43 true)))
        (when (not jf_brk_43)
          (set index (+ index 1))))))
  (if (> (list_jf:size) 0)
    (do
      (var textArray (java_new_array nil (list_jf:size)))
      (var size (list_jf:size))
      (for [index 0 (- size 1)]
        (var index index)
        (tset textArray (+ index 1) (list_jf:get index)))
      (set self.textArrayP textArray))
    (do
      (set self.textArrayP (. (StringUtil.getInstance) "ONE_EMPTY_STRING_ARRAY"))))
  (set self.myFontProcessor self.updateMyFontProcessor))
(do
  (java_overload TextAnimation "setText" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TextAnimation.getTextArray [self]
  self.textArrayP)
(java_overload TextAnimation "getTextArray" 0)
(fn TextAnimation.getFontHeight [self]
  self.fontHeight)
(java_overload TextAnimation "getFontHeight" 0)
TextAnimation

