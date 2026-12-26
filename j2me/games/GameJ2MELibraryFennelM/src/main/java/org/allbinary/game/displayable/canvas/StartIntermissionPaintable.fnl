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
;; package org.allbinary.game.displayable.canvas
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var StartIntermissionPaintable {})
(tset package.loaded "org.allbinary.game.displayable.canvas.StartIntermissionPaintable" StartIntermissionPaintable)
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
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var BasicColorSetUtil (java_lazy "org.allbinary.graphics.color.BasicColorSetUtil"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var FontDebugFactory (java_lazy "org.allbinary.graphics.font.FontDebugFactory"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var InitUpdatePaintable (require "org.allbinary.graphics.paint.InitUpdatePaintable"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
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
(set StartIntermissionPaintable.__index StartIntermissionPaintable)
(set StartIntermissionPaintable.className "StartIntermissionPaintable")
(set StartIntermissionPaintable.javaClassName "org.allbinary.game.displayable.canvas.StartIntermissionPaintable")
(setmetatable StartIntermissionPaintable {"__index" InitUpdatePaintable})
(set StartIntermissionPaintable.java_implements " UpdateMyFontInterface ")
(do
  (set StartIntermissionPaintable.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn StartIntermissionPaintable._init_fields [self]
  (set self.fontDebugFactory (FontDebugFactory.getInstance))
  (set self.basicSetColorUtil (BasicColorSetUtil.getInstance))
  (if (= self.gameCanvas nil)
    (do
      (set self.gameCanvas nil)))
  (if (= self.stringArray nil)
    (do
      (set self.stringArray nil)))
  (if (= self.fontSize nil)
    (do
      (set self.fontSize 0)))
  (if (= self.font nil)
    (do
      (set self.font nil)))
  (if (= self.lastWidth nil)
    (do
      (set self.lastWidth nil)))
  (set self.updateMyFontProcessor_pStartIntermissionPaintable (UpdateMyFontProcessor.new self))
  (set self.myFontProcessor_pStartIntermissionPaintable self.updateMyFontProcessor_pStartIntermissionPaintable)
  (set self.basicColor_pStartIntermissionPaintable (. (BasicColorFactory.getInstance) "BLACK"))
  (if (= self.color_pStartIntermissionPaintable nil)
    (do
      (set self.color_pStartIntermissionPaintable 0)))
  (set self.lineYOffsetArray (. (NullUtil.getInstance) "NULL_INT_ARRAY"))
  (set self.hasChanged_pStartIntermissionPaintable true)
  (set self.anchor_pStartIntermissionPaintable Anchor.TOP_LEFT)
  (if (= self.fontHeightP nil)
    (do
      (set self.fontHeightP 0)))
  (set self.BEGIN_LEVEL_pStartIntermissionPaintable "Begin Level ")
  (set self.EMPTY_STRING_pStartIntermissionPaintable (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn StartIntermissionPaintable._jinit [self gameCanvas stringArray basicColor font]
  (java_super_init InitUpdatePaintable self)
  (StartIntermissionPaintable._init_fields self)
  (set self.gameCanvas gameCanvas)
  (set self.stringArray stringArray)
  (set self.lastWidth (java_typed_array "I" (java_new_array 0 (or self.stringArray.n (length self.stringArray)))))
  (self:setBasicColorP basicColor)
  (set self.color_pStartIntermissionPaintable ((. (require "allbinary_java") "number_value") basicColor "intValue"))
  (set self.fontSize (font:getSize))
  (set self.font font)
  self)
(fn StartIntermissionPaintable.new [...]
  (var self (setmetatable {} StartIntermissionPaintable))
  (StartIntermissionPaintable._jinit self ...)
  self)
(fn StartIntermissionPaintable.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.fontHeightP (font:getHeight))
  (set self.myFontProcessor_pStartIntermissionPaintable (MyFontProcessor.getInstance)))
(do
  (java_overload StartIntermissionPaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn StartIntermissionPaintable.paint [self graphics]
  (self.myFontProcessor_pStartIntermissionPaintable:process graphics)
  (var existingFont (graphics:getFont))
  (self.fontDebugFactory:setFont self.font graphics)
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (self.basicSetColorUtil:setBasicColorP3 graphics self.basicColor_pStartIntermissionPaintable self.color_pStartIntermissionPaintable)
  (var beginWidth 0)
  (for [index (- (or self.lineYOffsetArray.n (length self.lineYOffsetArray)) 1) 0 (- 1)]
    (if self.hasChanged_pStartIntermissionPaintable
      (do
        (tset self.lastWidth (+ index 1) (// (pick-values 1 (: (graphics:getFont) "stringWidth" (. self.stringArray (+ index 1)))) (lshift 1 (band 1 31))))))
    (set beginWidth (. self.lastWidth (+ index 1)))
    (graphics:drawString (. self.stringArray (+ index 1)) (- (band (+ (- (displayInfo:getLastHalfWidth) beginWidth) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (displayInfo:getLastHalfHeight) (. self.lineYOffsetArray (+ index 1))) 0x80000000) 0xFFFFFFFF) 0x80000000) self.anchor_pStartIntermissionPaintable))
  (set self.hasChanged_pStartIntermissionPaintable false)
  (self.fontDebugFactory:setFont existingFont graphics)
  (values))
(do
  (java_overload StartIntermissionPaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn StartIntermissionPaintable.update [self]
  (var level (: (: (self.gameCanvas:getLayerManager) "getGameInfo") "getCurrentLevel"))
  (tset self.stringArray 1 ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.BEGIN_LEVEL_pStartIntermissionPaintable) "appendint" level)))
  (for [index (- (or self.stringArray.n (length self.stringArray)) 1) 1 (- 1)]
    (tset self.stringArray (+ index 1) self.EMPTY_STRING_pStartIntermissionPaintable)))
(java_overload StartIntermissionPaintable "update" 0 nil "")
(fn StartIntermissionPaintable.setBasicColorP [self basicColor]
  (set self.basicColor_pStartIntermissionPaintable basicColor))
(do
  (java_overload StartIntermissionPaintable "setBasicColorP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor")))) "ClassOrInterfaceType:BasicColor"))
(fn StartIntermissionPaintable.getBasicColorP [self]
  self.basicColor_pStartIntermissionPaintable)
(java_overload StartIntermissionPaintable "getBasicColorP" 0 nil "")
StartIntermissionPaintable

