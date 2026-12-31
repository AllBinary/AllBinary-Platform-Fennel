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
(var BasicPopupMenuPaintable {})
(tset package.loaded "org.allbinary.game.displayable.canvas.BasicPopupMenuPaintable" BasicPopupMenuPaintable)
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
(var AndroidUtil (java_lazy "org.allbinary.AndroidUtil"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var TextAnimation (java_lazy "org.allbinary.animation.text.TextAnimation"))
(var RectangleFilledAnimation (java_lazy "org.allbinary.animation.vector.RectangleFilledAnimation"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var SWTUtil (java_lazy "org.allbinary.game.layer.SWTUtil"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var BasicColorSetUtil (java_lazy "org.allbinary.graphics.color.BasicColorSetUtil"))
(var DrawVerticalStringUtil (java_lazy "org.allbinary.graphics.draw.DrawVerticalStringUtil"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var OpenGLFeatureUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureUtil"))
(var Paintable (require "org.allbinary.graphics.paint.Paintable"))
(var SWTJOGLProcessor (java_lazy "org.allbinary.graphics.threed.SWTJOGLProcessor"))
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
        (var jf_ret_15 false)
        (var jf_val_15 nil)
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
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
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
(set BasicPopupMenuPaintable.__index BasicPopupMenuPaintable)
(set BasicPopupMenuPaintable.className "BasicPopupMenuPaintable")
(set BasicPopupMenuPaintable.javaClassName "org.allbinary.game.displayable.canvas.BasicPopupMenuPaintable")
(setmetatable BasicPopupMenuPaintable {"__index" Paintable})
(set BasicPopupMenuPaintable.java_implements " UpdateMyFontInterface ")
(do
  (set BasicPopupMenuPaintable.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn BasicPopupMenuPaintable._init_fields [self]
  (set self.basicSetColorUtil (BasicColorSetUtil.getInstance))
  (set self.drawStringUtil_pBasicPopupMenuPaintable (DrawVerticalStringUtil.getInstance))
  (if (= self.label_pBasicPopupMenuPaintable nil)
    (do
      (set self.label_pBasicPopupMenuPaintable nil)))
  (if (= self.foregroundBasicColor_pBasicPopupMenuPaintable nil)
    (do
      (set self.foregroundBasicColor_pBasicPopupMenuPaintable nil)))
  (set self.myFontProcessor_pBasicPopupMenuPaintable (UpdateMyFontProcessor.new self))
  (if (= self.rectangle_pBasicPopupMenuPaintable nil)
    (do
      (set self.rectangle_pBasicPopupMenuPaintable nil)))
  (if (= self.BORDER_pBasicPopupMenuPaintable nil)
    (do
      (set self.BORDER_pBasicPopupMenuPaintable 0)))
  (if (= self.heightOffset_pBasicPopupMenuPaintable nil)
    (do
      (set self.heightOffset_pBasicPopupMenuPaintable 0)))
  (if (= self.offset_pBasicPopupMenuPaintable nil)
    (do
      (set self.offset_pBasicPopupMenuPaintable 0)))
  (if (= self.animationInterface_pBasicPopupMenuPaintable nil)
    (do
      (set self.animationInterface_pBasicPopupMenuPaintable nil))))
(fn BasicPopupMenuPaintable._jinit [self rectangle backgroundBasicColor foregroundBasicColor]
  (java_super_init Paintable self)
  (BasicPopupMenuPaintable._init_fields self)
  (set self.foregroundBasicColor_pBasicPopupMenuPaintable foregroundBasicColor)
  (set self.label_pBasicPopupMenuPaintable BasicPopupMenuPaintable.NAME)
  (set self.rectangle_pBasicPopupMenuPaintable rectangle)
  (if (or (J2MEUtil.isJ2ME) (J2MEUtil.isHTML))
    (do
      (set self.animationInterface_pBasicPopupMenuPaintable (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0)))
    (do
      (set self.animationInterface_pBasicPopupMenuPaintable (RectangleFilledAnimation.new (self.rectangle_pBasicPopupMenuPaintable:getWidth) (self.rectangle_pBasicPopupMenuPaintable:getHeight) (. (BasicColorFactory.getInstance) "TRANSPARENT_GREY")))))
  (self:init rectangle)
  self)
(fn BasicPopupMenuPaintable.new [...]
  (var self (setmetatable {} BasicPopupMenuPaintable))
  (BasicPopupMenuPaintable._jinit self ...)
  self)
(fn BasicPopupMenuPaintable.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (var features (Features.getInstance))
  (var isOpenGL (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL")))
  (self.drawStringUtil_pBasicPopupMenuPaintable:updateMeasurement graphics self.label_pBasicPopupMenuPaintable)
  (var BORDER 0)
  (if (or (or (J2MEUtil.isHTML) isOpenGL) (: (MyFontProcessor.getInstance) "isFontLoaded"))
    (do
      (set BORDER (java_idiv (MyFontProcessor.defaultCharWidth font) 2))) (or (or (AndroidUtil.isAndroid) (J2MEUtil.isJ2SE)) SWTUtil.isSWT)
    (do
      (set BORDER (MyFontProcessor.defaultCharWidth font)))
    (do
      (set BORDER (- (band (+ (* (MyFontProcessor.defaultCharWidth font) 2) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (set self.BORDER_pBasicPopupMenuPaintable BORDER)
  (set self.heightOffset_pBasicPopupMenuPaintable (- (band (+ (- (self.rectangle_pBasicPopupMenuPaintable:getHeight) (* (font:getHeight) (length BasicPopupMenuPaintable.NAME))) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (: (OpenGLFeatureUtil.getInstance) "isAnyThreed")
    (do
      (set self.heightOffset_pBasicPopupMenuPaintable (- (band (+ (- self.heightOffset_pBasicPopupMenuPaintable (+ (font:getHeight) 2)) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if (AndroidUtil.isAndroid)
        (do
          (set self.heightOffset_pBasicPopupMenuPaintable (font:getHeight)))
        (do
          (set self.heightOffset_pBasicPopupMenuPaintable (- (band (+ (- self.heightOffset_pBasicPopupMenuPaintable (+ (font:getHeight) 2)) 0x80000000) 0xFFFFFFFF) 0x80000000))))))
  (set self.offset_pBasicPopupMenuPaintable (+ (// self.heightOffset_pBasicPopupMenuPaintable (lshift 1 (band 1 31))) (pick-values 1 ((fn []
      (if (: (SWTJOGLProcessor.getInstance) "isJOGL")
        (do
          4)
        (do
          0)))))))
  (if (not (pick-values 1 (TextAnimation.isFontTextureOffset)))
    (do
      (set self.BORDER_pBasicPopupMenuPaintable (// (pick-values 1 (self.rectangle_pBasicPopupMenuPaintable:getWidth)) (lshift 1 (band 1 31))))
      (set self.offset_pBasicPopupMenuPaintable (// (- (band (+ (- (self.rectangle_pBasicPopupMenuPaintable:getHeight) (* (font:getHeight) (length self.label_pBasicPopupMenuPaintable))) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band 1 31))))))
  (set self.myFontProcessor_pBasicPopupMenuPaintable (MyFontProcessor.getInstance)))
(do
  (java_overload BasicPopupMenuPaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn BasicPopupMenuPaintable.init [self rectangle]
  (set self.rectangle_pBasicPopupMenuPaintable rectangle)
  (var width (self.rectangle_pBasicPopupMenuPaintable:getWidth))
  (var height (self.rectangle_pBasicPopupMenuPaintable:getHeight))
  (if (or (J2MEUtil.isJ2ME) (J2MEUtil.isHTML))
    nil
    (do
      (var rectangleFilledAnimation self.animationInterface_pBasicPopupMenuPaintable)
      (rectangleFilledAnimation:setWidth width)
      (rectangleFilledAnimation:setHeight height))))
(do
  (java_overload BasicPopupMenuPaintable "init" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Rectangle")))) "ClassOrInterfaceType:Rectangle"))
(fn BasicPopupMenuPaintable.paint [self graphics]
  (self.myFontProcessor_pBasicPopupMenuPaintable:process graphics)
  (var point (self.rectangle_pBasicPopupMenuPaintable:getPoint))
  (var x (point:getX))
  (var y (point:getY))
  (var width (self.rectangle_pBasicPopupMenuPaintable:getWidth))
  (var height (self.rectangle_pBasicPopupMenuPaintable:getHeight))
  (self.animationInterface_pBasicPopupMenuPaintable:paintXY graphics x y)
  (self.basicSetColorUtil:setBasicColorP graphics self.foregroundBasicColor_pBasicPopupMenuPaintable)
  (self.drawStringUtil_pBasicPopupMenuPaintable:paintVerticle graphics self.label_pBasicPopupMenuPaintable (- (band (+ (+ x self.BORDER_pBasicPopupMenuPaintable) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ y self.offset_pBasicPopupMenuPaintable) 0x80000000) 0xFFFFFFFF) 0x80000000) 0)
  (graphics:drawRect x y width height)
  (values))
(do
  (java_overload BasicPopupMenuPaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(set BasicPopupMenuPaintable.NAME "MENU")
BasicPopupMenuPaintable

