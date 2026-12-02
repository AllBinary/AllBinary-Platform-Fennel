;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MultipleScrollSelectionHorizontalForm {})
(tset package.loaded "org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm" MultipleScrollSelectionHorizontalForm)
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
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ScrollSelectionForm (require "org.allbinary.graphics.form.ScrollSelectionForm"))
(var FormType (java_lazy "org.allbinary.graphics.form.FormType"))
(var FormTypeFactory (java_lazy "org.allbinary.graphics.form.FormTypeFactory"))
(var ItemIndexPaintable (java_lazy "org.allbinary.graphics.form.ItemIndexPaintable"))
(var ItemPaintableFactory (java_lazy "org.allbinary.graphics.form.ItemPaintableFactory"))
(var MultipleScrollSelectionFormHorizontalPaintable (java_lazy "org.allbinary.graphics.form.MultipleScrollSelectionFormHorizontalPaintable"))
(var MultipleScrollSelectionFormRectPaintable (java_lazy "org.allbinary.graphics.form.MultipleScrollSelectionFormRectPaintable"))
(var MultipleScrollSelectionFormVerticalPaintable (java_lazy "org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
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
(set MultipleScrollSelectionHorizontalForm.__index MultipleScrollSelectionHorizontalForm)
(set MultipleScrollSelectionHorizontalForm.className "MultipleScrollSelectionHorizontalForm")
(set MultipleScrollSelectionHorizontalForm.javaClassName "org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm")
(setmetatable MultipleScrollSelectionHorizontalForm {"__index" ScrollSelectionForm})
(set MultipleScrollSelectionHorizontalForm.java_implements " UpdateMyFontInterface ")
(do
  (set MultipleScrollSelectionHorizontalForm.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn MultipleScrollSelectionHorizontalForm._init_fields [self]
  (set self.rectPaintable (NullPaintable.getInstance))
  (set self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable (ItemIndexPaintable.getInstance))
  (set self.backgroundColor ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "TRANSPARENT_GREY") "intValue"))
  (set self.myFontProcessor (UpdateMyFontProcessor.new self))
  (set self.logged false)
  (set self.fontHeight 0))
(fn MultipleScrollSelectionHorizontalForm.createForm [title items rectangle formType border backgroundBasicColor foregroundBasicColor]
  (var scrollSelectionForm (MultipleScrollSelectionHorizontalForm.new title items (ItemPaintableFactory.getInstance) border backgroundBasicColor foregroundBasicColor))
  (scrollSelectionForm:init rectangle formType)
  scrollSelectionForm)
(fn MultipleScrollSelectionHorizontalForm._jinit [self title items formPaintableFactory border backgroundBasicColor foregroundBasicColor]
  (java_super_init ScrollSelectionForm self title items formPaintableFactory border 3 backgroundBasicColor foregroundBasicColor)
  (MultipleScrollSelectionHorizontalForm._init_fields self)
  (if (or (J2MEUtil.isJ2ME) (J2MEUtil.isHTML))
    nil
    (do
      (set self.rectPaintable (MultipleScrollSelectionFormRectPaintable.new self))))
  self)
(fn MultipleScrollSelectionHorizontalForm.new [...]
  (var self (setmetatable {} MultipleScrollSelectionHorizontalForm))
  (MultipleScrollSelectionHorizontalForm._jinit self ...)
  self)
(fn MultipleScrollSelectionHorizontalForm.fillRect [self graphics]
  (graphics:setColor self.backgroundColor)
  (graphics:fillRect self.x self.y (self.rectangle:getWidth) (self.rectangle:getHeight))
  (values))
(do
  (java_overload MultipleScrollSelectionHorizontalForm "fillRect" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn MultipleScrollSelectionHorizontalForm.init [self rectangle formType]
  ((java_super ScrollSelectionForm "init" 2) self rectangle formType)
  (var formTypeFactory (FormTypeFactory.getInstance))
  (if (rawequal formType formTypeFactory.HORIZONTAL_FORM)
    (do
      (set self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable (MultipleScrollSelectionFormHorizontalPaintable.new self))) (rawequal formType formTypeFactory.VERTICAL_CENTER_FORM)
    (do
      (set self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable (MultipleScrollSelectionFormVerticalPaintable.new self))) (rawequal formType formTypeFactory.NULL_FORM_TYPE)
    nil
    (do
      (error ((. (require "java.lang.Exception") "new") formTypeFactory.UNK) 0))))
(do
  (java_overload MultipleScrollSelectionHorizontalForm "init" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Rectangle"))) (or (= java_a2 nil) (java_is java_a2 "FormType"))))))
(fn MultipleScrollSelectionHorizontalForm.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.fontHeight (font:getHeight))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(do
  (java_overload MultipleScrollSelectionHorizontalForm "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn MultipleScrollSelectionHorizontalForm.paintHorizontal [self graphics index item dx dy]
  (var dx dx)
  (var dx2 (+ (self:paintItem graphics index item dx dy) self.border))
  (self.paintable:paint graphics index dx dy)
  (set dx dx2)
  dx)
(do
  (java_overload MultipleScrollSelectionHorizontalForm "paintHorizontal" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number")))))
(fn MultipleScrollSelectionHorizontalForm.paintVertical [self graphics index item dx dy]
  (self:paintItem graphics index item dx dy)
  (self.paintable:paint graphics index dx dy)
  dx)
(do
  (java_overload MultipleScrollSelectionHorizontalForm "paintVertical" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number")))))
(fn MultipleScrollSelectionHorizontalForm.getStartIndex [self]
  (self:getSelectedIndex))
(java_overload MultipleScrollSelectionHorizontalForm "getStartIndex" 0)
(fn MultipleScrollSelectionHorizontalForm.paint [self graphics]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.myFontProcessor:process graphics)
      (var start (self:getStartIndex))
      (var size (self:size))
      (var dx self.x)
      (var dy self.y)
      (self.rectPaintable:paint graphics)
      (graphics:drawString (self:getTitle) self.x (- self.y self.fontHeight) 0)
      (var item nil)
      (for [index start (- size 1)]
        (set item (self:get index))
        (if (>= dx (self.rectangle:getMaxX))
          (do
            (if self.logged
              nil
              (do
                (set self.logged true)
                (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" "painting beyond maxx: ") "appendint" (java_int (self.rectangle:getMaxX)))) self self.canvasStrings.PAINT)))))
        (set dx (self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable:paint graphics index item dx dy))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.put self.commonStrings.EXCEPTION self self.canvasStrings.PAINT))))
(do
  (java_overload MultipleScrollSelectionHorizontalForm "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
MultipleScrollSelectionHorizontalForm

