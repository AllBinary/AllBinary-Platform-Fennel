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
;; package org.allbinary.graphics.form
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ScrollCurrentSelectionForm {})
(tset package.loaded "org.allbinary.graphics.form.ScrollCurrentSelectionForm" ScrollCurrentSelectionForm)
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
(var Processor (java_lazy "org.allbinary.canvas.Processor"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var ScrollSelectionForm (require "org.allbinary.graphics.form.ScrollSelectionForm"))
(var FormType (java_lazy "org.allbinary.graphics.form.FormType"))
(var FormTypeFactory (java_lazy "org.allbinary.graphics.form.FormTypeFactory"))
(var HorizontalFormProcessor (java_lazy "org.allbinary.graphics.form.HorizontalFormProcessor"))
(var HorizontalItemIndexDx (java_lazy "org.allbinary.graphics.form.HorizontalItemIndexDx"))
(var ItemIndexDx (java_lazy "org.allbinary.graphics.form.ItemIndexDx"))
(var ItemPaintableFactory (java_lazy "org.allbinary.graphics.form.ItemPaintableFactory"))
(var TempHorizontalFormProcessor (java_lazy "org.allbinary.graphics.form.TempHorizontalFormProcessor"))
(var TempHorizontalItemIndexDx (java_lazy "org.allbinary.graphics.form.TempHorizontalItemIndexDx"))
(var VerticalFormProcessor (java_lazy "org.allbinary.graphics.form.VerticalFormProcessor"))
(var VerticalItemIndexDx (java_lazy "org.allbinary.graphics.form.VerticalItemIndexDx"))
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
(set ScrollCurrentSelectionForm.__index ScrollCurrentSelectionForm)
(set ScrollCurrentSelectionForm.className "ScrollCurrentSelectionForm")
(set ScrollCurrentSelectionForm.javaClassName "org.allbinary.graphics.form.ScrollCurrentSelectionForm")
(setmetatable ScrollCurrentSelectionForm {"__index" ScrollSelectionForm})
(set ScrollCurrentSelectionForm.java_implements " UpdateMyFontInterface ")
(do
  (set ScrollCurrentSelectionForm.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn ScrollCurrentSelectionForm._init_fields [self]
  (if (= self.moveForSmallScreen_pScrollCurrentSelectionForm nil)
    (do
      (set self.moveForSmallScreen_pScrollCurrentSelectionForm false)))
  (set self.updateMyFontProcessor (UpdateMyFontProcessor.new self))
  (set self.myFontProcessor self.updateMyFontProcessor)
  (set self.processor (Processor.getInstance))
  (set self.preItemIndexDx_pScrollCurrentSelectionForm (ItemIndexDx.getInstance))
  (if (= self.dx_pScrollCurrentSelectionForm nil)
    (do
      (set self.dx_pScrollCurrentSelectionForm 0)))
  (if (= self.dy_pScrollCurrentSelectionForm nil)
    (do
      (set self.dy_pScrollCurrentSelectionForm 0)))
  (set self.maxWidth_pScrollCurrentSelectionForm 0))
(fn ScrollCurrentSelectionForm._jinit [self title items formPaintableFactory border adjustedExtraBorder moveForSmallScreen backgroundBasicColor foregroundBasicColor]
  (java_super_init ScrollSelectionForm self title items formPaintableFactory border adjustedExtraBorder backgroundBasicColor foregroundBasicColor)
  (ScrollCurrentSelectionForm._init_fields self)
  (set self.moveForSmallScreen_pScrollCurrentSelectionForm moveForSmallScreen)
  self)
(fn ScrollCurrentSelectionForm.new [...]
  (var self (setmetatable {} ScrollCurrentSelectionForm))
  (ScrollCurrentSelectionForm._jinit self ...)
  self)
(fn ScrollCurrentSelectionForm.init [self rectangle formType]
  ((java_super ScrollSelectionForm "init" 2) self rectangle formType)
  (var formTypeFactory (FormTypeFactory.getInstance))
  (if (rawequal formType formTypeFactory.TEMP_HORIZONTAL_FORM)
    (do
      (set self.processor (TempHorizontalFormProcessor.new self))
      (set self.preItemIndexDx_pScrollCurrentSelectionForm (TempHorizontalItemIndexDx.new self))) (rawequal formType formTypeFactory.HORIZONTAL_FORM)
    (do
      (set self.processor (HorizontalFormProcessor.new self))
      (set self.preItemIndexDx_pScrollCurrentSelectionForm (HorizontalItemIndexDx.new self))) (rawequal formType formTypeFactory.VERTICAL_CENTER_FORM)
    (do
      (set self.processor (VerticalFormProcessor.new self))
      (set self.preItemIndexDx_pScrollCurrentSelectionForm (VerticalItemIndexDx.new self))) (rawequal formType formTypeFactory.NULL_FORM_TYPE)
    nil
    (do
      (self.logUtil:putF formTypeFactory.UNK self self.commonStrings.INIT)))
  (set self.myFontProcessor self.updateMyFontProcessor))
(do
  (java_overload ScrollCurrentSelectionForm "init" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Rectangle"))) (or (= java_a2 nil) (java_is java_a2 "FormType")))) "ClassOrInterfaceType:Rectangle,ClassOrInterfaceType:FormType"))
(fn ScrollCurrentSelectionForm.updateMeasurement [self graphics]
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(do
  (java_overload ScrollCurrentSelectionForm "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn ScrollCurrentSelectionForm.processTempHorizontalForm [self]
  (set self.dx_pScrollCurrentSelectionForm (- (band (+ (+ (- self.x 30) (// (pick-values 1 (self.rectangle:getWidth)) (lshift 1 (band 1 31)))) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.dy_pScrollCurrentSelectionForm self.y))
(java_overload ScrollCurrentSelectionForm "processTempHorizontalForm" 0 nil "")
(fn ScrollCurrentSelectionForm.processHorizontalForm [self]
  (var size (self:size))
  (var totalWidth 0)
  (var item nil)
  (for [index 0 (- size 1)]
    (set item (self:get index))
    (set totalWidth (java_int (+ totalWidth (+ (item:getMinimumWidth) self.border)))))
  (set self.dx_pScrollCurrentSelectionForm (- (band (+ (- (+ self.x (// (pick-values 1 (self.rectangle:getWidth)) (lshift 1 (band 1 31)))) (// totalWidth (lshift 1 (band 1 31)))) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.dy_pScrollCurrentSelectionForm (- (band (+ (+ self.y (// (pick-values 1 (self.rectangle:getHeight)) (lshift 1 (band 1 31)))) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if self.moveForSmallScreen_pScrollCurrentSelectionForm
    (do
      (var maxTitleHeight 175)
      (if (< self.dy_pScrollCurrentSelectionForm maxTitleHeight)
        (do
          (set self.dy_pScrollCurrentSelectionForm maxTitleHeight))))))
(java_overload ScrollCurrentSelectionForm "processHorizontalForm" 0 nil "")
(fn ScrollCurrentSelectionForm.processVerticalForm [self]
  (var totalHeight 0)
  (var size (self:size))
  (var item2 nil)
  (for [index 0 (- size 1)]
    (set item2 (self:get index))
    (if (< self.maxWidth_pScrollCurrentSelectionForm (item2:getMinimumWidth))
      (do
        (set self.maxWidth_pScrollCurrentSelectionForm (item2:getMinimumWidth))))
    (set totalHeight (java_int (+ totalHeight (+ (item2:getMinimumHeight) self.border)))))
  (set self.dx_pScrollCurrentSelectionForm (pick-values 1 (java_idiv (- (band (+ (- (self.rectangle:getWidth) self.maxWidth_pScrollCurrentSelectionForm) 0x80000000) 0xFFFFFFFF) 0x80000000) 2)))
  (if (> (self:size) 0)
    (do
      (set self.dy_pScrollCurrentSelectionForm (- (band (+ (+ self.y (pick-values 1 (java_idiv (- (band (+ (- (self.rectangle:getHeight) totalHeight) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if self.moveForSmallScreen_pScrollCurrentSelectionForm
        (do
          (var maxTitleHeight 175)
          (if (< self.dy_pScrollCurrentSelectionForm maxTitleHeight)
            (do
              (set self.dy_pScrollCurrentSelectionForm maxTitleHeight))))))
    (do
      (set self.dy_pScrollCurrentSelectionForm self.y))))
(java_overload ScrollCurrentSelectionForm "processVerticalForm" 0 nil "")
(fn ScrollCurrentSelectionForm.getXTempHorizontalForm [self index item dx dy]
  (self:getDiffX item))
(do
  (java_overload ScrollCurrentSelectionForm "getXTempHorizontalForm" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn ScrollCurrentSelectionForm.getXHorizontalForm [self index item dx dy]
  0)
(do
  (java_overload ScrollCurrentSelectionForm "getXHorizontalForm" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn ScrollCurrentSelectionForm.getXVerticalForm [self index item dx dy]
  (- (band (+ (+ (self:getDiffX item) self.halfBorder) 0x80000000) 0xFFFFFFFF) 0x80000000))
(do
  (java_overload ScrollCurrentSelectionForm "getXVerticalForm" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn ScrollCurrentSelectionForm.getDiffX [self item]
  (// (- (band (+ (- self.maxWidth_pScrollCurrentSelectionForm (item:getMinimumWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band 1 31))))
(do
  (java_overload ScrollCurrentSelectionForm "getDiffX" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABCustomItem")))) "ClassOrInterfaceType:ABCustomItem"))
(fn ScrollCurrentSelectionForm.getDx [self]
  self.dx_pScrollCurrentSelectionForm)
(java_overload ScrollCurrentSelectionForm "getDx" 0 nil "")
(fn ScrollCurrentSelectionForm.getDy [self]
  self.dy_pScrollCurrentSelectionForm)
(java_overload ScrollCurrentSelectionForm "getDy" 0 nil "")
(fn ScrollCurrentSelectionForm.paint [self graphics]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.processor:process)
      (var delta 0)
      (var deltaX (self:getDx))
      (var deltaY (self:getDy))
      (var size (self:size))
      (var formTypeFactory (FormTypeFactory.getInstance))
      (var item nil)
      (for [index 0 (- size 1)]
        (set item (self:get index))
        (var diffX (self.preItemIndexDx_pScrollCurrentSelectionForm:getDx index item self.dx_pScrollCurrentSelectionForm self.dy_pScrollCurrentSelectionForm))
        (if (rawequal index (self:getSelectedIndex))
          (do
            (set delta (self:paintItem graphics index item (- (band (+ (+ deltaX diffX) 0x80000000) 0xFFFFFFFF) 0x80000000) deltaY))
            (self.paintable:paint graphics index (- (band (+ (+ deltaX diffX) 0x80000000) 0xFFFFFFFF) 0x80000000) deltaY))
          (do
            (set delta (self:paintUnselectedItem graphics index item (- (band (+ (+ deltaX diffX) 0x80000000) 0xFFFFFFFF) 0x80000000) deltaY))
            (self.paintable:paint graphics index (- (band (+ (+ deltaX diffX) 0x80000000) 0xFFFFFFFF) 0x80000000) deltaY)))
        (if (rawequal self.formType formTypeFactory.TEMP_HORIZONTAL_FORM)
          nil (rawequal self.formType formTypeFactory.HORIZONTAL_FORM)
          (do
            (set deltaX delta)) (rawequal self.formType formTypeFactory.VERTICAL_CENTER_FORM)
          (do
            (set deltaY delta))
          (do
            (error ((. (require "java.lang.Exception") "new") formTypeFactory.UNK) 0)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.canvasStrings.PAINT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ScrollCurrentSelectionForm "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
ScrollCurrentSelectionForm

