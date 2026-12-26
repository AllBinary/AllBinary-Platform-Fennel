;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var CustomTextAnimationFactory {})
(tset package.loaded "org.allbinary.animation.text.CustomTextAnimationFactory" CustomTextAnimationFactory)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var AdjustCustomTextAnimation (java_lazy "org.allbinary.animation.text.AdjustCustomTextAnimation"))
(var CustomTextAnimation (java_lazy "org.allbinary.animation.text.CustomTextAnimation"))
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
(set CustomTextAnimationFactory.__index CustomTextAnimationFactory)
(set CustomTextAnimationFactory.className "CustomTextAnimationFactory")
(set CustomTextAnimationFactory.javaClassName "org.allbinary.animation.text.CustomTextAnimationFactory")
(set CustomTextAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set CustomTextAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn CustomTextAnimationFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.animationBehaviorFactory_pCustomTextAnimationFactory nil)
    (do
      (set self.animationBehaviorFactory_pCustomTextAnimationFactory nil)))
  (set self.basicColor (. (BasicColorFactory.getInstance) "BLACK"))
  (if (= self.text_pCustomTextAnimationFactory nil)
    (do
      (set self.text_pCustomTextAnimationFactory nil)))
  (if (= self.initScaleHeight_pCustomTextAnimationFactory nil)
    (do
      (set self.initScaleHeight_pCustomTextAnimationFactory 0)))
  (set self.dx 0)
  (set self.dy 0)
  (if (= self.font nil)
    (do
      (set self.font nil)))
  (if (= self.scaleProperties nil)
    (do
      (set self.scaleProperties nil))))
(fn CustomTextAnimationFactory.createDXY [text fontSize dx dy animationBehaviorFactory]
  (var customTextAnimationFactory (CustomTextAnimationFactory.new text fontSize animationBehaviorFactory))
  (set customTextAnimationFactory.dx dx)
  (set customTextAnimationFactory.dy dy)
  customTextAnimationFactory)
(fn CustomTextAnimationFactory._jinit [self text fontSize animationBehaviorFactory]
  (CustomTextAnimationFactory._init_fields self)
  (set self.scaleProperties (ScaleProperties.new))
  (set self.text_pCustomTextAnimationFactory text)
  (set self.scaleProperties.scaleHeight (- (band (+ (- fontSize (pick-values 1 (java_idiv fontSize 4))) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.initScaleHeight_pCustomTextAnimationFactory self.scaleProperties.scaleHeight)
  (set self.animationBehaviorFactory_pCustomTextAnimationFactory animationBehaviorFactory)
  (set self.font (Font.getFont Font.FACE_SYSTEM Font.STYLE_PLAIN self.initScaleHeight_pCustomTextAnimationFactory))
  self)
(fn CustomTextAnimationFactory.new [...]
  (var self (setmetatable {} CustomTextAnimationFactory))
  (CustomTextAnimationFactory._jinit self ...)
  self)
(fn CustomTextAnimationFactory.getInstance [self instanceId]
  (var customTextAnimation nil)
  (if (or (not (rawequal self.dx 0)) (not (rawequal self.dy 0)))
    (do
      (set customTextAnimation (AdjustCustomTextAnimation.new self.text_pCustomTextAnimationFactory self.scaleProperties.scaleHeight self.dx self.dy (self.animationBehaviorFactory_pCustomTextAnimationFactory:getOrCreateInstance))))
    (do
      (set customTextAnimation (CustomTextAnimation.new self.text_pCustomTextAnimationFactory self.scaleProperties.scaleHeight (self.animationBehaviorFactory_pCustomTextAnimationFactory:getOrCreateInstance)))))
  (customTextAnimation:setBasicColorP self.basicColor)
  customTextAnimation)
(fn CustomTextAnimationFactory.setInitialScale [self scaleProperties] nil)
(fn CustomTextAnimationFactory.getWidth [self]
  (self.font:stringWidth self.text_pCustomTextAnimationFactory))
(fn CustomTextAnimationFactory.getHeight [self]
  (self.font:getHeight))
CustomTextAnimationFactory

