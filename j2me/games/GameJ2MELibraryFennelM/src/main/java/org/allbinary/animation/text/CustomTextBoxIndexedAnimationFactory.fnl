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
(var CustomTextBoxIndexedAnimationFactory {})
(tset package.loaded "org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory" CustomTextBoxIndexedAnimationFactory)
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
(var TextField (java_lazy "javax.microedition.lcdui.TextField"))
(var CustomTextBox (java_lazy "org.allbinary.graphics.form.item.CustomTextBox"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var ABToGBUtil (java_lazy "org.allbinary.game.canvas.ABToGBUtil"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var CustomTextBox2 (java_lazy "org.allbinary.animation.text.CustomTextBox2"))
(var CustomTextBoxIndexedAnimation (java_lazy "org.allbinary.animation.text.CustomTextBoxIndexedAnimation"))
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
(set CustomTextBoxIndexedAnimationFactory.__index CustomTextBoxIndexedAnimationFactory)
(set CustomTextBoxIndexedAnimationFactory.className "CustomTextBoxIndexedAnimationFactory")
(set CustomTextBoxIndexedAnimationFactory.javaClassName "org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory")
(set CustomTextBoxIndexedAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set CustomTextBoxIndexedAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn CustomTextBoxIndexedAnimationFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.scaleProperties nil)
    (do
      (set self.scaleProperties nil)))
  (if (= self.maxLength nil)
    (do
      (set self.maxLength 0))))
(fn CustomTextBoxIndexedAnimationFactory._jinit [self fontSize maxLength]
  (CustomTextBoxIndexedAnimationFactory._init_fields self)
  (set self.scaleProperties (ScaleProperties.new))
  (set self.scaleProperties.scaleHeight fontSize)
  (set self.maxLength maxLength)
  self)
(fn CustomTextBoxIndexedAnimationFactory.new [...]
  (var self (setmetatable {} CustomTextBoxIndexedAnimationFactory))
  (CustomTextBoxIndexedAnimationFactory._jinit self ...)
  self)
(fn CustomTextBoxIndexedAnimationFactory.getInstance [self instanceId]
  (var abToGBUtil (ABToGBUtil.getInstance))
  (var abCanvas abToGBUtil.abCanvas)
  (var font (Font.getFont Font.FACE_SYSTEM Font.STYLE_PLAIN self.scaleProperties.scaleHeight))
  (var customTextBox (CustomTextBox2.new (abCanvas:getCustomCommandListener) (. (StringUtil.getInstance) "EMPTY_STRING") (. (StringUtil.getInstance) "EMPTY_STRING") self.maxLength TextField.ANY font (: (abCanvas:getLayerManager) "getBackgroundBasicColor") (: (abCanvas:getLayerManager) "getForegroundBasicColor")))
  (CustomTextBoxIndexedAnimation.new customTextBox))
(fn CustomTextBoxIndexedAnimationFactory.setInitialScale [self scaleProperties]
  (var fontSize self.scaleProperties.scaleHeight)
  (set self.scaleProperties scaleProperties)
  (if (< self.scaleProperties.scaleHeight 6)
    (do
      (set self.scaleProperties.scaleHeight fontSize))))
CustomTextBoxIndexedAnimationFactory

