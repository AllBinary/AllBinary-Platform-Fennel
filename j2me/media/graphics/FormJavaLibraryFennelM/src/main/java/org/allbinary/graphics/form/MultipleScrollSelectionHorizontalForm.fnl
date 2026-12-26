;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MultipleScrollSelectionHorizontalForm {})
(tset package.loaded "org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm" MultipleScrollSelectionHorizontalForm)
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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_25 false)
      (while (and (not jf_brk_25) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_25 true)))
        (when (not jf_brk_25)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set MultipleScrollSelectionHorizontalForm.__index MultipleScrollSelectionHorizontalForm)
(set MultipleScrollSelectionHorizontalForm.className "MultipleScrollSelectionHorizontalForm")
(set MultipleScrollSelectionHorizontalForm.javaClassName "org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm")
(setmetatable MultipleScrollSelectionHorizontalForm {"__index" ScrollSelectionForm})
(set MultipleScrollSelectionHorizontalForm.java_implements " UpdateMyFontInterface ")
(do
  (set MultipleScrollSelectionHorizontalForm.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn MultipleScrollSelectionHorizontalForm._init_fields [self]
  (set self.rectPaintable_pMultipleScrollSelectionHorizontalForm (NullPaintable.getInstance))
  (set self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_pMultipleScrollSelectionHorizontalForm (ItemIndexPaintable.getInstance))
  (set self.backgroundColor_pMultipleScrollSelectionHorizontalForm ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "TRANSPARENT_GREY") "intValue"))
  (set self.myFontProcessor_pMultipleScrollSelectionHorizontalForm (UpdateMyFontProcessor.new self))
  (set self.logged_pMultipleScrollSelectionHorizontalForm false)
  (set self.fontHeight_pMultipleScrollSelectionHorizontalForm 0))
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
      (set self.rectPaintable_pMultipleScrollSelectionHorizontalForm (MultipleScrollSelectionFormRectPaintable.new self))))
  self)
(fn MultipleScrollSelectionHorizontalForm.new [...]
  (var self (setmetatable {} MultipleScrollSelectionHorizontalForm))
  (MultipleScrollSelectionHorizontalForm._jinit self ...)
  self)
(fn MultipleScrollSelectionHorizontalForm.fillRect [self graphics]
  (graphics:setColor self.backgroundColor_pMultipleScrollSelectionHorizontalForm)
  (graphics:fillRect self.x self.y (self.rectangle:getWidth) (self.rectangle:getHeight))
  (values))
(do
  (java_overload MultipleScrollSelectionHorizontalForm "fillRect" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn MultipleScrollSelectionHorizontalForm.init [self rectangle formType]
  ((java_super ScrollSelectionForm "init" 2) self rectangle formType)
  (var formTypeFactory (FormTypeFactory.getInstance))
  (if (rawequal formType formTypeFactory.HORIZONTAL_FORM)
    (do
      (set self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_pMultipleScrollSelectionHorizontalForm (MultipleScrollSelectionFormHorizontalPaintable.new self))) (rawequal formType formTypeFactory.VERTICAL_CENTER_FORM)
    (do
      (set self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_pMultipleScrollSelectionHorizontalForm (MultipleScrollSelectionFormVerticalPaintable.new self))) (rawequal formType formTypeFactory.NULL_FORM_TYPE)
    nil
    (do
      (error ((. (require "java.lang.Exception") "new") formTypeFactory.UNK) 0))))
(do
  (java_overload MultipleScrollSelectionHorizontalForm "init" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Rectangle"))) (or (= java_a2 nil) (java_is java_a2 "FormType")))) "ClassOrInterfaceType:Rectangle,ClassOrInterfaceType:FormType"))
(fn MultipleScrollSelectionHorizontalForm.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.fontHeight_pMultipleScrollSelectionHorizontalForm (font:getHeight))
  (set self.myFontProcessor_pMultipleScrollSelectionHorizontalForm (MyFontProcessor.getInstance)))
(do
  (java_overload MultipleScrollSelectionHorizontalForm "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn MultipleScrollSelectionHorizontalForm.paintHorizontal [self graphics index item dx dy]
  (var dx dx)
  (var dx2 (- (band (+ (+ (self:paintItem graphics index item dx dy) self.border) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self.paintable:paint graphics index dx dy)
  (set dx dx2)
  dx)
(do
  (java_overload MultipleScrollSelectionHorizontalForm "paintHorizontal" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number"))) "ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn MultipleScrollSelectionHorizontalForm.paintVertical [self graphics index item dx dy]
  (self:paintItem graphics index item dx dy)
  (self.paintable:paint graphics index dx dy)
  dx)
(do
  (java_overload MultipleScrollSelectionHorizontalForm "paintVertical" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number"))) "ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn MultipleScrollSelectionHorizontalForm.getStartIndex [self]
  (self:getSelectedIndex))
(java_overload MultipleScrollSelectionHorizontalForm "getStartIndex" 0 nil "")
(fn MultipleScrollSelectionHorizontalForm.paint [self graphics]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.myFontProcessor_pMultipleScrollSelectionHorizontalForm:process graphics)
      (var start (self:getStartIndex))
      (var size (self:size))
      (var dx self.x)
      (var dy self.y)
      (self.rectPaintable_pMultipleScrollSelectionHorizontalForm:paint graphics)
      (graphics:drawString (self:getTitle) self.x (- (band (+ (- self.y self.fontHeight_pMultipleScrollSelectionHorizontalForm) 0x80000000) 0xFFFFFFFF) 0x80000000) 0)
      (var item nil)
      (for [index start (- size 1)]
        (set item (self:get index))
        (if (>= dx (self.rectangle:getMaxX))
          (do
            (if self.logged_pMultipleScrollSelectionHorizontalForm
              nil
              (do
                (set self.logged_pMultipleScrollSelectionHorizontalForm true)
                (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "painting beyond maxx: ") "appendint" (self.rectangle:getMaxX))) self self.canvasStrings.PAINT)))))
        (set dx (self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_pMultipleScrollSelectionHorizontalForm:paint graphics index item dx dy))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.put self.commonStrings.EXCEPTION self self.canvasStrings.PAINT)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload MultipleScrollSelectionHorizontalForm "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
MultipleScrollSelectionHorizontalForm

