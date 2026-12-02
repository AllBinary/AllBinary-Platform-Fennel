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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var AdjustCustomTextAnimation (java_lazy "org.allbinary.animation.text.AdjustCustomTextAnimation"))
(var CustomTextAnimation (java_lazy "org.allbinary.animation.text.CustomTextAnimation"))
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
(set CustomTextAnimationFactory.__index CustomTextAnimationFactory)
(set CustomTextAnimationFactory.className "CustomTextAnimationFactory")
(set CustomTextAnimationFactory.javaClassName "org.allbinary.animation.text.CustomTextAnimationFactory")
(set CustomTextAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set CustomTextAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn CustomTextAnimationFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil)))
  (set self.basicColor (. (BasicColorFactory.getInstance) "BLACK"))
  (if (= self.text nil)
    (do
      (set self.text nil)))
  (if (= self.initScaleHeight nil)
    (do
      (set self.initScaleHeight 0)))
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
  (set self.text text)
  (set self.scaleProperties.scaleHeight (- fontSize (pick-values 1 (java_idiv fontSize 4))))
  (set self.initScaleHeight self.scaleProperties.scaleHeight)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  (set self.font (Font.getFont Font.FACE_SYSTEM Font.STYLE_PLAIN self.initScaleHeight))
  self)
(fn CustomTextAnimationFactory.new [...]
  (var self (setmetatable {} CustomTextAnimationFactory))
  (CustomTextAnimationFactory._jinit self ...)
  self)
(fn CustomTextAnimationFactory.getInstance [self instanceId]
  (var customTextAnimation nil)
  (if (or (not (rawequal self.dx 0)) (not (rawequal self.dy 0)))
    (do
      (set customTextAnimation (AdjustCustomTextAnimation.new self.text self.scaleProperties.scaleHeight self.dx self.dy (self.animationBehaviorFactory:getOrCreateInstance))))
    (do
      (set customTextAnimation (CustomTextAnimation.new self.text self.scaleProperties.scaleHeight (self.animationBehaviorFactory:getOrCreateInstance)))))
  (customTextAnimation:setBasicColorP self.basicColor)
  customTextAnimation)
(fn CustomTextAnimationFactory.setInitialScale [self scaleProperties] nil)
(fn CustomTextAnimationFactory.getWidth [self]
  (self.font:stringWidth self.text))
(fn CustomTextAnimationFactory.getHeight [self]
  (self.font:getHeight))
CustomTextAnimationFactory

