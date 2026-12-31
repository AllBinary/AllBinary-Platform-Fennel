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
(var CommandCurrentSelectionForm {})
(tset package.loaded "org.allbinary.graphics.form.CommandCurrentSelectionForm" CommandCurrentSelectionForm)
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
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var RectangleAdjustedAnimation (java_lazy "org.allbinary.animation.vector.RectangleAdjustedAnimation"))
(var RectangleFilledAdjustedAnimation (java_lazy "org.allbinary.animation.vector.RectangleFilledAdjustedAnimation"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var CommandTextItem (java_lazy "org.allbinary.graphics.form.item.CommandTextItem"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var ScrollCurrentSelectionForm (require "org.allbinary.graphics.form.ScrollCurrentSelectionForm"))
(var CommandFormColors (java_lazy "org.allbinary.graphics.form.CommandFormColors"))
(var ItemPaintableFactory (java_lazy "org.allbinary.graphics.form.ItemPaintableFactory"))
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
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
      (var jf_brk_24 false)
      (while (and (not jf_brk_24) (= (type current) "table"))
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
            (set jf_brk_24 true)))
        (when (not jf_brk_24)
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
(set CommandCurrentSelectionForm.__index CommandCurrentSelectionForm)
(set CommandCurrentSelectionForm.className "CommandCurrentSelectionForm")
(set CommandCurrentSelectionForm.javaClassName "org.allbinary.graphics.form.CommandCurrentSelectionForm")
(setmetatable CommandCurrentSelectionForm {"__index" ScrollCurrentSelectionForm})
(set CommandCurrentSelectionForm.java_implements " UpdateMyFontInterface ")
(do
  (set CommandCurrentSelectionForm.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn CommandCurrentSelectionForm._init_fields [self]
  (set self.commandFormColors_pCommandCurrentSelectionForm (CommandFormColors.getInstance))
  (set self.selectedAnimationArray (java_new_array nil 16))
  (set self.unSelectedAnimationArray (java_new_array nil 16)))
(fn CommandCurrentSelectionForm.centeredLeft [self width]
  (java_idiv (- (band (+ (- (self.rectangle:getMaxX) width) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
(do
  (java_overload CommandCurrentSelectionForm "centeredLeft" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CommandCurrentSelectionForm.getXVerticalForm [self index item dx dy]
  (var buttonWidth (- (band (+ (- (+ (item:getMinimumWidth) self.border) CommandCurrentSelectionForm.BUTTON_GAP) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (- (band (+ (+ (+ (- (self:centeredLeft buttonWidth) dx) self.halfBorder) CommandCurrentSelectionForm.BUTTON_GAP) 0x80000000) 0xFFFFFFFF) 0x80000000))
(do
  (java_overload CommandCurrentSelectionForm "getXVerticalForm" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn CommandCurrentSelectionForm.getSelectedIndexForPointVerticalDx [self index item dx dy]
  (self:centeredLeft (+ (item:getMinimumWidth) self.border)))
(do
  (java_overload CommandCurrentSelectionForm "getSelectedIndexForPointVerticalDx" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem"))) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn CommandCurrentSelectionForm._jinit [self title items border moveForSmallScreen backgroundBasicColor foregroundBasicColor]
  (java_super_init ScrollCurrentSelectionForm self title items (ItemPaintableFactory.getInstance) border (- 3) moveForSmallScreen backgroundBasicColor foregroundBasicColor)
  (CommandCurrentSelectionForm._init_fields self)
  (self:initAnimations)
  (self:addAll items)
  self)
(fn CommandCurrentSelectionForm.new [...]
  (var self (setmetatable {} CommandCurrentSelectionForm))
  (CommandCurrentSelectionForm._jinit self ...)
  self)
(fn CommandCurrentSelectionForm.updateMeasurement [self graphics]
  (self:updateAll graphics (self:getAllitems))
  ((java_super ScrollCurrentSelectionForm "updateMeasurement" 1) self graphics)
  (values))
(do
  (java_overload CommandCurrentSelectionForm "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn CommandCurrentSelectionForm.initAnimations [self]
  (var nullAnimation (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
  (do
    (var index (or self.selectedAnimationArray.n (length self.selectedAnimationArray)))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (tset self.selectedAnimationArray (+ index 1) nullAnimation)))
  (do
    (var index (or self.unSelectedAnimationArray.n (length self.unSelectedAnimationArray)))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (tset self.unSelectedAnimationArray (+ index 1) nullAnimation))))
(java_overload CommandCurrentSelectionForm "initAnimations" 0 nil "")
(fn CommandCurrentSelectionForm.addAll [self items]
  (do
    (var index (or items.n (length items)))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (self:addAt index (. items (+ index 1))))))
(do
  (java_overload CommandCurrentSelectionForm "addAll" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))) "ArrayType:[ClassOrInterfaceType:ABCustomItem"))
(fn CommandCurrentSelectionForm.addAt [self index item]
  (var basicColorFactory (BasicColorFactory.getInstance))
  (var buttonColor basicColorFactory.TRANSPARENT_GREY)
  (var selectedButtonColor basicColorFactory.TRANSPARENT_RED)
  (var width (item:getMinimumWidth))
  (var height (item:getMinimumHeight))
  (var adjustedBorder CommandCurrentSelectionForm.BUTTON_GAP)
  (var offset (- (band (+ (- (+ self.halfBorder adjustedBorder)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var rectWidth (- (band (+ (- (+ width self.border) adjustedBorder) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var rectHeight (- (band (+ (- (+ height self.border) adjustedBorder) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (or (J2MEUtil.isJ2ME) (J2MEUtil.isHTML))
    (do
      (tset self.selectedAnimationArray (+ index 1) (RectangleAdjustedAnimation.new rectWidth rectHeight offset offset selectedButtonColor)))
    (do
      (tset self.selectedAnimationArray (+ index 1) (RectangleFilledAdjustedAnimation.new rectWidth rectHeight offset offset selectedButtonColor))))
  (set adjustedBorder 4)
  (if (or (J2MEUtil.isJ2ME) (J2MEUtil.isHTML))
    (do
      (tset self.unSelectedAnimationArray (+ index 1) (RectangleAdjustedAnimation.new rectWidth rectHeight offset offset buttonColor)))
    (do
      (tset self.unSelectedAnimationArray (+ index 1) (RectangleFilledAdjustedAnimation.new rectWidth rectHeight offset offset buttonColor)))))
(do
  (java_overload CommandCurrentSelectionForm "addAt" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem")))) "INT:,ClassOrInterfaceType:ABCustomItem"))
(fn CommandCurrentSelectionForm.updateAll [self graphics items]
  (do
    (var index (or items.n (length items)))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (: (. items (+ index 1)) "preMeasurement" graphics)
      (self:updateAt index (. items (+ index 1))))))
(do
  (java_overload CommandCurrentSelectionForm "updateAll" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "table")))))) "ClassOrInterfaceType:Graphics,ArrayType:[ClassOrInterfaceType:ABCustomItem"))
(fn CommandCurrentSelectionForm.updateAt [self index item]
  (var basicColorFactory (BasicColorFactory.getInstance))
  (var buttonColor basicColorFactory.TRANSPARENT_GREY)
  (var selectedButtonColor basicColorFactory.TRANSPARENT_RED)
  (var width (item:getMinimumWidth))
  (var height (item:getMinimumHeight))
  (var adjustedBorder CommandCurrentSelectionForm.BUTTON_GAP)
  (var offset (- (band (+ (- (+ self.halfBorder adjustedBorder)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var rectWidth (- (band (+ (- (+ width self.border) adjustedBorder) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var rectHeight (- (band (+ (- (+ height self.border) adjustedBorder) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (or (J2MEUtil.isJ2ME) (J2MEUtil.isHTML))
    (do
      (var rectangleAdjustedAnimation (. self.selectedAnimationArray (+ index 1)))
      (rectangleAdjustedAnimation:setWidth rectWidth)
      (rectangleAdjustedAnimation:setHeight rectHeight)
      (rectangleAdjustedAnimation:setOffsetX offset)
      (rectangleAdjustedAnimation:setOffsetY offset)
      (rectangleAdjustedAnimation:setBasicColorP selectedButtonColor))
    (do
      (var rectangleAdjustedAnimation (. self.selectedAnimationArray (+ index 1)))
      (rectangleAdjustedAnimation:setWidth rectWidth)
      (rectangleAdjustedAnimation:setHeight rectHeight)
      (rectangleAdjustedAnimation:setOffsetX offset)
      (rectangleAdjustedAnimation:setOffsetY offset)
      (rectangleAdjustedAnimation:setBasicColorP selectedButtonColor)))
  (set adjustedBorder 4)
  (if (or (J2MEUtil.isJ2ME) (J2MEUtil.isHTML))
    (do
      (var rectangleAdjustedAnimation (. self.unSelectedAnimationArray (+ index 1)))
      (rectangleAdjustedAnimation:setWidth rectWidth)
      (rectangleAdjustedAnimation:setHeight rectHeight)
      (rectangleAdjustedAnimation:setOffsetX offset)
      (rectangleAdjustedAnimation:setOffsetY offset)
      (rectangleAdjustedAnimation:setBasicColorP buttonColor))
    (do
      (var rectangleAdjustedAnimation (. self.unSelectedAnimationArray (+ index 1)))
      (rectangleAdjustedAnimation:setWidth rectWidth)
      (rectangleAdjustedAnimation:setHeight rectHeight)
      (rectangleAdjustedAnimation:setOffsetX offset)
      (rectangleAdjustedAnimation:setOffsetY offset)
      (rectangleAdjustedAnimation:setBasicColorP buttonColor))))
(do
  (java_overload CommandCurrentSelectionForm "updateAt" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem")))) "INT:,ClassOrInterfaceType:ABCustomItem"))
(fn CommandCurrentSelectionForm.getSelectedCommand [self]
  (var index ((java_super ScrollCurrentSelectionForm "getSelectedIndex" 0) self))
  (var commandTextItem (self:get index))
  (commandTextItem:getCommand))
(java_overload CommandCurrentSelectionForm "getSelectedCommand" 0 nil "")
(fn CommandCurrentSelectionForm.append [self item]
  (var result ((java_super ScrollCurrentSelectionForm "append" 1) self item))
  (self:addAt result item)
  result)
(do
  (java_overload CommandCurrentSelectionForm "append" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABCustomItem")))) "ClassOrInterfaceType:ABCustomItem"))
(fn CommandCurrentSelectionForm.delete [self itemNum]
  ((java_super ScrollCurrentSelectionForm "delete" 1) self itemNum)
  (values))
(do
  (java_overload CommandCurrentSelectionForm "delete" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CommandCurrentSelectionForm.deleteAll [self]
  (self:initAnimations)
  ((java_super ScrollCurrentSelectionForm "deleteAll" 0) self)
  (values))
(java_overload CommandCurrentSelectionForm "deleteAll" 0 nil "")
(fn CommandCurrentSelectionForm.insert [self itemNum item]
  ((java_super ScrollCurrentSelectionForm "insert" 2) self itemNum item)
  (values))
(do
  (java_overload CommandCurrentSelectionForm "insert" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem")))) "INT:,ClassOrInterfaceType:ABCustomItem"))
(tset CommandCurrentSelectionForm "set" (fn [self itemNum item]
  ((java_super ScrollCurrentSelectionForm "set" 2) self itemNum item)
  (values)))
(do
  (java_overload CommandCurrentSelectionForm "set" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "ABCustomItem")))) "INT:,ClassOrInterfaceType:ABCustomItem"))
(fn CommandCurrentSelectionForm.paint [self graphics]
  (self.myFontProcessor:process graphics)
  ((java_super ScrollCurrentSelectionForm "paint" 1) self graphics)
  (values))
(do
  (java_overload CommandCurrentSelectionForm "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn CommandCurrentSelectionForm.paintButton [self graphics index item x y buttonBasicColor]
  (var offset (- (band (+ (+ self.halfBorder CommandCurrentSelectionForm.BUTTON_GAP) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var width (- (band (+ (- (+ (item:getMinimumWidth) self.border) CommandCurrentSelectionForm.BUTTON_GAP) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var height (- (band (+ (- (+ (item:getMinimumHeight) self.border) CommandCurrentSelectionForm.BUTTON_GAP) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (graphics:setColor ((. (require "allbinary_java") "number_value") buttonBasicColor "intValue"))
  (graphics:fillRect (- (band (+ (- x offset) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- y offset) 0x80000000) 0xFFFFFFFF) 0x80000000) width height)
  (graphics:setColor ((. (require "allbinary_java") "number_value") (self.commandFormColors_pCommandCurrentSelectionForm:getTextBasicColor) "intValue"))
  (graphics:drawRect (- (band (+ (- x offset) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- y offset) 0x80000000) 0xFFFFFFFF) 0x80000000) width height)
  (item:paintUnselected graphics (- (band (+ (+ (- x offset) (// (- (band (+ (- width (: (graphics:getFont) "stringWidth" (item:getLabel))) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band 1 31)))) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (- y offset) (// (- (band (+ (- height (item:getMinimumHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band 1 31)))) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self.scrollSelectionFormFormTypeItemIndexPaintable:paint graphics index item x y))
(do
  (java_overload CommandCurrentSelectionForm "paintButton" 6 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6]
      (and (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number")) (or (= java_a6 nil) (java_is java_a6 "BasicColor")))) "ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:,ClassOrInterfaceType:BasicColor"))
(fn CommandCurrentSelectionForm.paintItem [self graphics index item x y]
  (if (self.commandFormColors_pCommandCurrentSelectionForm:isSet)
    (do
      (self:paintButton graphics index item x y (self.commandFormColors_pCommandCurrentSelectionForm:getSelectedButtonBasicColor)))
    (do
      (: (. self.selectedAnimationArray (+ index 1)) "paintXY" graphics x y)
      ((java_super ScrollCurrentSelectionForm "paintItem" 5) self graphics index item x y))))
(do
  (java_overload CommandCurrentSelectionForm "paintItem" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number"))) "ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(fn CommandCurrentSelectionForm.paintUnselectedItem [self graphics index item x y]
  (if (self.commandFormColors_pCommandCurrentSelectionForm:isSet)
    (do
      (self:paintButton graphics index item x y (self.commandFormColors_pCommandCurrentSelectionForm:getButtonBasicColor)))
    (do
      (: (. self.unSelectedAnimationArray (+ index 1)) "paintXY" graphics x y)
      ((java_super ScrollCurrentSelectionForm "paintUnselectedItem" 5) self graphics index item x y))))
(do
  (java_overload CommandCurrentSelectionForm "paintUnselectedItem" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number")) (= (type java_a5) "number"))) "ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:"))
(set CommandCurrentSelectionForm.BUTTON_GAP 3)
CommandCurrentSelectionForm

