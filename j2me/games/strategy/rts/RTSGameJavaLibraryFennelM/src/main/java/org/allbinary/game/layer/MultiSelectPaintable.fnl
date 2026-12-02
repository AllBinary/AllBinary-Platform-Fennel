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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MultiSelectPaintable {})
(tset package.loaded "org.allbinary.game.layer.MultiSelectPaintable" MultiSelectPaintable)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var SelectionHudPaintable (require "org.allbinary.game.layer.SelectionHudPaintable"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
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
(set MultiSelectPaintable.__index MultiSelectPaintable)
(set MultiSelectPaintable.className "MultiSelectPaintable")
(set MultiSelectPaintable.javaClassName "org.allbinary.game.layer.MultiSelectPaintable")
(setmetatable MultiSelectPaintable {"__index" SelectionHudPaintable})
(fn MultiSelectPaintable._init_fields [self]
  (set self.rootNameList (BasicArrayListD.new))
  (set self.totalCharArray (. (NullUtil.getInstance) "NULL_CHAR_ARRAY"))
  (set self.rootNamesString (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.TOTAL "Total Selected: ")
  (set self.backgroundColor ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "GREY") "intValue"))
  (if (= self.totalWidth nil)
    (do
      (set self.totalWidth 0)))
  (if (= self.textLine2Y nil)
    (do
      (set self.textLine2Y 0))))
(fn MultiSelectPaintable._jinit [self]
  (java_super_init SelectionHudPaintable self)
  (MultiSelectPaintable._init_fields self)
  self)
(fn MultiSelectPaintable.new [...]
  (var self (setmetatable {} MultiSelectPaintable))
  (MultiSelectPaintable._jinit self ...)
  self)
(fn MultiSelectPaintable.updateMeasurement [self graphics]
  ((java_super SelectionHudPaintable "updateMeasurement" 1) self graphics)
  (var font (graphics:getFont))
  (set self.totalWidth (font:stringWidth self.TOTAL))
  (set self.textLine2Y (+ self.y (font:getHeight))))
(do
  (java_overload MultiSelectPaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn MultiSelectPaintable.update [self list_jf]
  (self:clear)
  (var size (list_jf:size))
  (set self.totalCharArray (: (self:getPrimitiveLongUtil) "getCharArray" size))
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (var rtsLayer (list_jf:get index))
    (if (not (pick-values 1 (self.rootNameList:contains (rtsLayer:getRootName))))
      (do
        (self.rootNameList:add (rtsLayer:getRootName)))))
  (var COMMA_SEP (. (CommonSeps.getInstance) "COMMA_SEP"))
  (var stringBuffer (StringMaker.new))
  (for [index (- (self.rootNameList:size) 1) 0 (- 1)]
    (var rootName (self.rootNameList:get index))
    (stringBuffer:append rootName)
    (if (not (rawequal index 0))
      (do
        (stringBuffer:append COMMA_SEP))))
  (set self.rootNamesString (tostring stringBuffer)))
(do
  (java_overload MultiSelectPaintable "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn MultiSelectPaintable.clear [self]
  (self.rootNameList:clear)
  (values))
(java_overload MultiSelectPaintable "clear" 0)
(fn MultiSelectPaintable.paint [self graphics]
  (graphics:setColor self.backgroundColor)
  (graphics:drawRect (self:getX) self.y (self:getWidth) (self:getHeight))
  (graphics:setColor (self:getColor))
  (graphics:drawString self.TOTAL self.textX self.y 0)
  (graphics:drawChars self.totalCharArray 0 (: (self:getPrimitiveLongUtil) "getCurrentTotalDigits") (+ self.textX self.totalWidth) self.y 0)
  (graphics:drawString self.rootNamesString self.textX self.textLine2Y 0)
  (values))
(do
  (java_overload MultiSelectPaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
MultiSelectPaintable

