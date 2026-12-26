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
  (if (= self.maxLength_pCustomTextBoxIndexedAnimationFactory nil)
    (do
      (set self.maxLength_pCustomTextBoxIndexedAnimationFactory 0))))
(fn CustomTextBoxIndexedAnimationFactory._jinit [self fontSize maxLength]
  (CustomTextBoxIndexedAnimationFactory._init_fields self)
  (set self.scaleProperties (ScaleProperties.new))
  (set self.scaleProperties.scaleHeight fontSize)
  (set self.maxLength_pCustomTextBoxIndexedAnimationFactory maxLength)
  self)
(fn CustomTextBoxIndexedAnimationFactory.new [...]
  (var self (setmetatable {} CustomTextBoxIndexedAnimationFactory))
  (CustomTextBoxIndexedAnimationFactory._jinit self ...)
  self)
(fn CustomTextBoxIndexedAnimationFactory.getInstance [self instanceId]
  (var abToGBUtil (ABToGBUtil.getInstance))
  (var abCanvas abToGBUtil.abCanvas)
  (var font (Font.getFont Font.FACE_SYSTEM Font.STYLE_PLAIN self.scaleProperties.scaleHeight))
  (var customTextBox (CustomTextBox2.new (abCanvas:getCustomCommandListener) (. (StringUtil.getInstance) "EMPTY_STRING") (. (StringUtil.getInstance) "EMPTY_STRING") self.maxLength_pCustomTextBoxIndexedAnimationFactory TextField.ANY font (: (abCanvas:getLayerManager) "getBackgroundBasicColor") (: (abCanvas:getLayerManager) "getForegroundBasicColor")))
  (CustomTextBoxIndexedAnimation.new customTextBox))
(fn CustomTextBoxIndexedAnimationFactory.setInitialScale [self scaleProperties]
  (var fontSize self.scaleProperties.scaleHeight)
  (set self.scaleProperties scaleProperties)
  (if (< self.scaleProperties.scaleHeight 6)
    (do
      (set self.scaleProperties.scaleHeight fontSize))))
CustomTextBoxIndexedAnimationFactory

