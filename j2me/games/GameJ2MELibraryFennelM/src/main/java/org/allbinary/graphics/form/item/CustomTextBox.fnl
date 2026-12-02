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
;; package org.allbinary.graphics.form.item
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CustomTextBox {})
(tset package.loaded "org.allbinary.graphics.form.item.CustomTextBox" CustomTextBox)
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
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var GameCommandCanvas (require "org.allbinary.game.displayable.canvas.GameCommandCanvas"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var PlatformKeyFactory (java_lazy "org.allbinary.game.input.PlatformKeyFactory"))
(var RawKeyEventListener (java_lazy "org.allbinary.game.input.event.RawKeyEventListener"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var TextItemVisitor (java_lazy "org.allbinary.graphics.form.item.validation.TextItemVisitor"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var ABTextFieldItem (java_lazy "org.allbinary.graphics.form.item.ABTextFieldItem"))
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
(set CustomTextBox.__index CustomTextBox)
(set CustomTextBox.className "CustomTextBox")
(set CustomTextBox.javaClassName "org.allbinary.graphics.form.item.CustomTextBox")
(setmetatable CustomTextBox {"__index" GameCommandCanvas})
(set CustomTextBox.java_implements " RawKeyEventListener ")
(do
  (set CustomTextBox.java_interfaces (fn []
      [RawKeyEventListener])))
(fn CustomTextBox._init_fields [self]
  (if (= self.textFieldItem nil)
    (do
      (set self.textFieldItem nil)))
  (set self.inputFactory (InputFactory.getInstance)))
(fn CustomTextBox._jinit [self cmdListener label text maxSize constraints font backgroundBasicColor foregroundBasicColor]
  (java_super_init GameCommandCanvas self cmdListener label backgroundBasicColor foregroundBasicColor)
  (CustomTextBox._init_fields self)
  (var stringUtil (StringUtil.getInstance))
  (var textFieldItem (ABTextFieldItem.new self (TextItemVisitor.new) stringUtil.EMPTY_STRING stringUtil.EMPTY_STRING maxSize 0 stringUtil.EMPTY_STRING font backgroundBasicColor foregroundBasicColor))
  (textFieldItem:setString text)
  (set self.textFieldItem textFieldItem)
  (self:setTitle label)
  self)
(fn CustomTextBox.new [...]
  (var self (setmetatable {} CustomTextBox))
  (CustomTextBox._jinit self ...)
  self)
(fn CustomTextBox.submit [self] nil)
(java_overload CustomTextBox "submit" 0)
(fn CustomTextBox.onEventRaw [self keyCode deviceId repeated]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.commonStrings.START) "appendint" keyCode)) self "onEvent")
  (self:keyPressedByDevice keyCode deviceId)
  (values))
(do
  (java_overload CustomTextBox "onEventRaw" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "boolean")))))
(fn CustomTextBox.keyPressed [self keyCode]
  (self:keyPressedByDevice keyCode 0)
  (values))
(do
  (java_overload CustomTextBox "keyPressed" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn CustomTextBox.keyReleased [self keyCode]
  (self:keyReleasedByDevice keyCode 0)
  (values))
(do
  (java_overload CustomTextBox "keyReleased" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn CustomTextBox.keyRepeated [self keyCode]
  (self:keyRepeatedByDevice keyCode 0)
  (values))
(do
  (java_overload CustomTextBox "keyRepeated" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn CustomTextBox.keyPressedByDevice [self keyCode deviceId]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (. (CommonSeps.getInstance) "SPACE")) "appendint" keyCode)) self self.gameInputStrings.KEY_PRESSED)
      (var platformKeyFactory (PlatformKeyFactory.getInstance))
      (var input (self.inputFactory:getInstanceById keyCode))
      (if (platformKeyFactory:isSubmission input)
        (do
          (self:submit))
        (do
          (self.textFieldItem:keyPressed keyCode))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.gameInputStrings.KEY_PRESSED e))))
(do
  (java_overload CustomTextBox "keyPressedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn CustomTextBox.keyReleasedByDevice [self keyCode deviceId] nil)
(do
  (java_overload CustomTextBox "keyReleasedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn CustomTextBox.paint [self graphics]
  (graphics:setColor self.backgroundColor)
  (graphics:fillRect 0 0 (self.displayInfo:getLastWidth) (self.displayInfo:getLastHeight))
  (graphics:setColor self.foregroundColor)
  (if (not (pick-values 1 (J2MEUtil.isJ2ME)))
    (do
      (graphics:drawString (self:getTitle) 8 1 0)))
  (self:paintXY graphics 8 (+ (: (graphics:getFont) "getHeight") 2))
  ((java_super GameCommandCanvas "paint" 1) self graphics)
  (values))
(do
  (java_overload CustomTextBox "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn CustomTextBox.paintXY [self graphics x y]
  (self.textFieldItem:paintXY graphics x y)
  (values))
(do
  (java_overload CustomTextBox "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn CustomTextBox.getTextFieldItem [self]
  self.textFieldItem)
(java_overload CustomTextBox "getTextFieldItem" 0)
CustomTextBox

