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
(var ScrollSelectionForm {})
(tset package.loaded "org.allbinary.graphics.form.ScrollSelectionForm" ScrollSelectionForm)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var RectangleCollisionUtil (java_lazy "org.allbinary.math.RectangleCollisionUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var PaintableForm (require "org.allbinary.graphics.form.PaintableForm"))
(var FormType (java_lazy "org.allbinary.graphics.form.FormType"))
(var FormTypeFactory (java_lazy "org.allbinary.graphics.form.FormTypeFactory"))
(var ItemIndexDx (java_lazy "org.allbinary.graphics.form.ItemIndexDx"))
(var ItemIndexPaintable (java_lazy "org.allbinary.graphics.form.ItemIndexPaintable"))
(var ItemPaintable (java_lazy "org.allbinary.graphics.form.ItemPaintable"))
(var ItemPaintableFactory (java_lazy "org.allbinary.graphics.form.ItemPaintableFactory"))
(var ScrollSelectionFormHorizontalDx (java_lazy "org.allbinary.graphics.form.ScrollSelectionFormHorizontalDx"))
(var ScrollSelectionFormHorizontalPaintable (java_lazy "org.allbinary.graphics.form.ScrollSelectionFormHorizontalPaintable"))
(var ScrollSelectionFormTempHorizontalDx (java_lazy "org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalDx"))
(var ScrollSelectionFormTempHorizontalPaintable (java_lazy "org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable"))
(var ScrollSelectionFormVericalDx (java_lazy "org.allbinary.graphics.form.ScrollSelectionFormVericalDx"))
(var ScrollSelectionFormVerticalPaintable (java_lazy "org.allbinary.graphics.form.ScrollSelectionFormVerticalPaintable"))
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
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
  (if jf_ret_17 jf_val_17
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
        (var jf_ret_24 false)
        (var jf_val_24 nil)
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
                (var jf_brk_25 false)
                (while (and (not (or jf_brk_25 jf_ret_24)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_24 true) (set jf_val_24 false)))
                      (when (not jf_ret_24)
                        (set jf_brk_25 true))))
                  (when (not (or jf_brk_25 jf_ret_24))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_24 jf_val_24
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
      (var jf_brk_29 false)
      (while (and (not jf_brk_29) (= (type current) "table"))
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
            (set jf_brk_29 true)))
        (when (not jf_brk_29)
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
(set ScrollSelectionForm.__index ScrollSelectionForm)
(set ScrollSelectionForm.className "ScrollSelectionForm")
(set ScrollSelectionForm.javaClassName "org.allbinary.graphics.form.ScrollSelectionForm")
(setmetatable ScrollSelectionForm {"__index" PaintableForm})
(fn ScrollSelectionForm._init_fields [self]
  (set self.rectangleCollisionUtil_pScrollSelectionForm (RectangleCollisionUtil.getInstance))
  (if (= self.border nil)
    (do
      (set self.border 0)))
  (if (= self.halfBorder nil)
    (do
      (set self.halfBorder 0)))
  (if (= self.buttonBasicColor_pScrollSelectionForm nil)
    (do
      (set self.buttonBasicColor_pScrollSelectionForm nil)))
  (set self.scrollSelectionFormFormTypeItemIndexPaintable (ItemIndexPaintable.getInstance))
  (set self.formTypeItemIndexDx_pScrollSelectionForm (ItemIndexDx.getInstance))
  (set self.paintable (ItemPaintableFactory.getInstance))
  (if (= self.adjustedExtraBorder_pScrollSelectionForm nil)
    (do
      (set self.adjustedExtraBorder_pScrollSelectionForm 0))))
(fn ScrollSelectionForm.createForm [title items formPaintableFactory border backgroundBasicColor foregroundBasicColor]
  (var jf_ret_40 false)
  (var jf_pack_40 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal formPaintableFactory (ItemPaintableFactory.getInstance))
        (do
          (do
            (values "__jreturn" (ScrollSelectionForm.new title items formPaintableFactory border (- 3) backgroundBasicColor foregroundBasicColor))))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (var logUtil (LogUtil.getInstance))
          (logUtil:putF commonStrings.EXCEPTION logUtil commonStrings.EXCEPTION)
          (do
            (values "__jreturn" (PaintableForm.getNullPaintableForm))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (var logUtil (LogUtil.getInstance))
          (logUtil:put commonStrings.EXCEPTION logUtil commonStrings.EXCEPTION e)
          (set jf_ret_40 true) (set jf_pack_40 (table.pack (PaintableForm.getNullPaintableForm)))))))
  (if jf_ret_40 (if jf_pack_40 (table.unpack jf_pack_40 1 jf_pack_40.n))
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn ScrollSelectionForm.getNullScrollSelectionForm []
  (if (rawequal ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM (ScrollSelectionForm.createForm (. (StringUtil.getInstance) "EMPTY_STRING") (java_new_array nil 0) (ItemPaintableFactory.getInstance) 0 (. (BasicColorFactory.getInstance) "BLACK") (. (BasicColorFactory.getInstance) "WHITE")))))
  ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM)
(fn ScrollSelectionForm.getNullScrollSelectionFormHorizontal []
  (if (rawequal ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM (ScrollSelectionForm.createForm (. (StringUtil.getInstance) "EMPTY_STRING") (java_new_array nil 0) (ItemPaintableFactory.getInstance) 0 (. (BasicColorFactory.getInstance) "BLACK") (. (BasicColorFactory.getInstance) "WHITE")))))
  ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM)
(fn ScrollSelectionForm._jinit [self title items formPaintableFactory border adjustedExtraBorder backgroundBasicColor foregroundBasicColor]
  (java_super_init PaintableForm self title items backgroundBasicColor foregroundBasicColor)
  (ScrollSelectionForm._init_fields self)
  (set self.adjustedExtraBorder_pScrollSelectionForm adjustedExtraBorder)
  (set self.buttonBasicColor_pScrollSelectionForm foregroundBasicColor)
  (set self.border border)
  (set self.halfBorder (// border (lshift 1 (band 1 31))))
  (set self.paintable (formPaintableFactory:getInstanceItemPaintable self))
  self)
(fn ScrollSelectionForm.new [...]
  (var self (setmetatable {} ScrollSelectionForm))
  (ScrollSelectionForm._jinit self ...)
  self)
(fn ScrollSelectionForm.init [self rectangle formType]
  ((java_super PaintableForm "init" 2) self rectangle formType)
  (var formTypeFactory (FormTypeFactory.getInstance))
  (if (rawequal formType formTypeFactory.HORIZONTAL_FORM)
    (do
      (set self.scrollSelectionFormFormTypeItemIndexPaintable (ScrollSelectionFormHorizontalPaintable.new self))
      (set self.formTypeItemIndexDx_pScrollSelectionForm (ScrollSelectionFormHorizontalDx.new self))) (rawequal formType formTypeFactory.VERTICAL_CENTER_FORM)
    (do
      (set self.scrollSelectionFormFormTypeItemIndexPaintable (ScrollSelectionFormVerticalPaintable.new self))
      (set self.formTypeItemIndexDx_pScrollSelectionForm (ScrollSelectionFormVericalDx.new self))) (rawequal formType formTypeFactory.TEMP_HORIZONTAL_FORM)
    (do
      (set self.scrollSelectionFormFormTypeItemIndexPaintable (ScrollSelectionFormTempHorizontalPaintable.new self))
      (set self.formTypeItemIndexDx_pScrollSelectionForm (ScrollSelectionFormTempHorizontalDx.new self))) (rawequal formType formTypeFactory.NULL_FORM_TYPE)
    nil
    (do
      (error ((. (require "java.lang.Exception") "new") formTypeFactory.UNK) 0))))
(do
  (java_overload ScrollSelectionForm "init" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Rectangle"))) (or (= java_a2 nil) (java_is java_a2 "FormType")))) "ClassOrInterfaceType:Rectangle,ClassOrInterfaceType:FormType"))
(fn ScrollSelectionForm.paintItemHorizontal [self graphics index item x y]
  (var width (item:getMinimumWidth))
  (- (band (+ (+ (+ x width) self.border) 0x80000000) 0xFFFFFFFF) 0x80000000))
(do
  (java_overload ScrollSelectionForm "paintItemHorizontal" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number"))) "ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn ScrollSelectionForm.paintItemVertical [self graphics index item x y]
  (var height (item:getMinimumHeight))
  (- (band (+ (+ (+ y height) self.border) 0x80000000) 0xFFFFFFFF) 0x80000000))
(do
  (java_overload ScrollSelectionForm "paintItemVertical" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number"))) "ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn ScrollSelectionForm.paintItemTempHorizontal [self graphics index item x y]
  0)
(do
  (java_overload ScrollSelectionForm "paintItemTempHorizontal" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number"))) "ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn ScrollSelectionForm.getSelectedIndexForPointHorizontalDx [self index item dx dy]
  (- (band (+ (- dx self.halfBorder) 0x80000000) 0xFFFFFFFF) 0x80000000))
(do
  (java_overload ScrollSelectionForm "getSelectedIndexForPointHorizontalDx" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn ScrollSelectionForm.getSelectedIndexForPointVerticalDx [self index item dx dy]
  (- (band (+ (+ dx (self:getDiffX item)) 0x80000000) 0xFFFFFFFF) 0x80000000))
(do
  (java_overload ScrollSelectionForm "getSelectedIndexForPointVerticalDx" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn ScrollSelectionForm.getSelectedIndexForPointTempHorizontalDx [self index item dx dy]
  (- (band (+ (+ dx (self:getDiffX item)) 0x80000000) 0xFFFFFFFF) 0x80000000))
(do
  (java_overload ScrollSelectionForm "getSelectedIndexForPointTempHorizontalDx" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn ScrollSelectionForm.append [self item]
  ((java_super PaintableForm "append" 1) self item))
(do
  (java_overload ScrollSelectionForm "append" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABCustomItem")))) "ClassOrInterfaceType:ABCustomItem"))
(fn ScrollSelectionForm.getSelectedItem [self point]
  (var index (self:getSelectedIndexForPoint point))
  (if (not (rawequal index (- 1)))
    (do
      (self:get index))
    (do
      (ABCustomItem.getNullInstance))))
(do
  (java_overload ScrollSelectionForm "getSelectedItem" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GPoint")))) "ClassOrInterfaceType:GPoint"))
(fn ScrollSelectionForm.getItemIndex [self item]
  (var jf_ret_73 false)
  (var jf_val_73 nil)
  (var nextItem nil)
  (var size (self:size))
  (for [index 0 (- size 1) &until jf_ret_73]
    (set nextItem (self:get index))
    (if (rawequal nextItem item)
      (do
        (set jf_ret_73 true) (set jf_val_73 index))))
  (if jf_ret_73 jf_val_73
    (do
    (- 1))))
(do
  (java_overload ScrollSelectionForm "getItemIndex" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABCustomItem")))) "ClassOrInterfaceType:ABCustomItem"))
(fn ScrollSelectionForm.getStartIndex [self]
  0)
(java_overload ScrollSelectionForm "getStartIndex" 0 nil "")
(fn ScrollSelectionForm.getSelectedIndexForPoint [self point]
  (var jf_ret_78 false)
  (var jf_val_78 nil)
  (var start (self:getStartIndex))
  (var size (self:size))
  (var dx (self:getDx))
  (var dy (self:getDy))
  (var formTypeFactory (FormTypeFactory.getInstance))
  (var commonLabels (CommonLabels.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append commonLabels.START_LABEL)
  (stringBuffer:appendint start)
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append commonLabels.TOTAL_LABEL)
  (stringBuffer:appendint size)
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self ScrollSelectionForm.GET_SELECTED_INDEX)
  (var item nil)
  (var width 0)
  (var height 0)
  (var diffX 0)
  (var jf_brk_79 false)
  (for [index start (- size 1) &until (or jf_ret_78 jf_brk_79)]
    (set item (self:get index))
    (set width (item:getMinimumWidth))
    (set height (item:getMinimumHeight))
    (set diffX (self.formTypeItemIndexDx_pScrollSelectionForm:getDx index item dx dy))
    (if (self.rectangleCollisionUtil_pScrollSelectionForm:isInside diffX (- (band (+ (- dy self.halfBorder) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (+ diffX width) self.border) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (+ (+ dy height) self.halfBorder) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (point:getX) (point:getY))
      (do
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append commonLabels.ITEM_LABEL)
        (stringBuffer:append (item:getLabel))
        (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
        (stringBuffer:append commonLabels.INDEX_LABEL)
        (stringBuffer:appendint index)
        (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self ScrollSelectionForm.GET_SELECTED_INDEX)
        (set jf_ret_78 true) (set jf_val_78 index)))
    (when (not jf_ret_78)
      (if (rawequal self.formType formTypeFactory.HORIZONTAL_FORM)
        (do
          (set dx (- (band (+ (+ (+ dx width) self.border) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (> dx (self.rectangle:getMaxX))
            (do
              (set jf_brk_79 true)))) (rawequal self.formType formTypeFactory.VERTICAL_CENTER_FORM)
        (do
          (set dy (- (band (+ (+ (+ dy height) self.border) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (> dy (self.rectangle:getMaxY))
            (do
              (set jf_brk_79 true)))) (rawequal self.formType formTypeFactory.NULL_FORM_TYPE)
        nil
        (do
          (error ((. (require "java.lang.Exception") "new") formTypeFactory.UNK) 0)))))
  (if jf_ret_78 jf_val_78
    (do
    (- 1))))
(do
  (java_overload ScrollSelectionForm "getSelectedIndexForPoint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GPoint")))) "ClassOrInterfaceType:GPoint"))
(fn ScrollSelectionForm.processInputKey [self gameKeyCode]
  (var formTypeFactory (FormTypeFactory.getInstance))
  (if (rawequal (self:size) 0)
    (do
      (- 1))
    (do
      (var index (self:getSelectedIndex))
      (if (or (rawequal self.formType formTypeFactory.HORIZONTAL_FORM) (rawequal self.formType formTypeFactory.TEMP_HORIZONTAL_FORM))
        (do
          (if (rawequal gameKeyCode Canvas.RIGHT)
            (do
              (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))) (rawequal gameKeyCode Canvas.LEFT)
            (do
              (set index (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))) (rawequal self.formType formTypeFactory.VERTICAL_CENTER_FORM)
        (do
          (if (rawequal gameKeyCode Canvas.DOWN)
            (do
              (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))) (rawequal gameKeyCode Canvas.UP)
            (do
              (set index (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))) (rawequal self.formType formTypeFactory.NULL_FORM_TYPE)
        nil
        (do
          (error ((. (require "java.lang.Exception") "new") formTypeFactory.UNK) 0)))
      (var max (- (self:size) 1))
      (if (< index 0)
        (do
          (self:setSelectedIndex 0)) (> index max)
        (do
          (self:setSelectedIndex max))
        (do
          (self:setSelectedIndex index)))
      (- 1))))
(do
  (java_overload ScrollSelectionForm "processInputKey" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn ScrollSelectionForm.isInForm [self point]
  (if (self.rectangleCollisionUtil_pScrollSelectionForm:isInside self.x (- self.y self.halfBorder) (- (band (+ (+ (self.rectangle:getMaxX) self.border) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (self.rectangle:getMaxY) self.border) 0x80000000) 0xFFFFFFFF) 0x80000000) (point:getX) (point:getY))
    (do
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" (: (StringUtil.getInstance) "toString" point)) "append" ScrollSelectionForm.INSIDE_FORM)) self ScrollSelectionForm.IS_IN_FORM)
      true)
    (do
      false)))
(do
  (java_overload ScrollSelectionForm "isInForm" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GPoint")))) "ClassOrInterfaceType:GPoint"))
(fn ScrollSelectionForm.paintItem [self graphics index item x y]
  (item:paintXY graphics x y)
  (var width (item:getMinimumWidth))
  (var height (item:getMinimumHeight))
  (graphics:setColor ((. (require "allbinary_java") "number_value") (self:getButtonBasicColor) "intValue"))
  (var adjustedBorder 3)
  (graphics:drawRect (- (band (+ (- (- x self.halfBorder) adjustedBorder) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (- y self.halfBorder) adjustedBorder) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (+ width self.border) self.adjustedExtraBorder_pScrollSelectionForm) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (+ height self.border) self.adjustedExtraBorder_pScrollSelectionForm) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self.scrollSelectionFormFormTypeItemIndexPaintable:paint graphics index item x y))
(do
  (java_overload ScrollSelectionForm "paintItem" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number"))) "ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn ScrollSelectionForm.paintUnselectedItem [self graphics index item x y]
  (graphics:setColor ((. (require "allbinary_java") "number_value") (self:getButtonBasicColor) "intValue"))
  (item:paintUnselected graphics x y)
  (self.scrollSelectionFormFormTypeItemIndexPaintable:paint graphics index item x y))
(do
  (java_overload ScrollSelectionForm "paintUnselectedItem" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number"))) "ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn ScrollSelectionForm.getDiffX [self item]
  0)
(do
  (java_overload ScrollSelectionForm "getDiffX" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABCustomItem")))) "ClassOrInterfaceType:ABCustomItem"))
(fn ScrollSelectionForm.getDx [self]
  self.x)
(java_overload ScrollSelectionForm "getDx" 0 nil "")
(fn ScrollSelectionForm.getDy [self]
  self.y)
(java_overload ScrollSelectionForm "getDy" 0 nil "")
(fn ScrollSelectionForm.setButtonBasicColor [self buttonBasicColor]
  (set self.buttonBasicColor_pScrollSelectionForm buttonBasicColor))
(do
  (java_overload ScrollSelectionForm "setButtonBasicColor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor")))) "ClassOrInterfaceType:BasicColor"))
(fn ScrollSelectionForm.getButtonBasicColor [self]
  self.buttonBasicColor_pScrollSelectionForm)
(java_overload ScrollSelectionForm "getButtonBasicColor" 0 nil "")
(set ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM (. (NullUtil.getInstance) "NULL_OBJECT"))
(set ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM (. (NullUtil.getInstance) "NULL_OBJECT"))
(set ScrollSelectionForm.INSIDE_FORM " inside form")
(set ScrollSelectionForm.IS_IN_FORM "isInForm")
(set ScrollSelectionForm.GET_SELECTED_INDEX "getSelectedIndexForPoint")
ScrollSelectionForm

