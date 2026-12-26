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
;; package org.allbinary.image
(var AnimationFactoryImageScaleUtil {})
(tset package.loaded "org.allbinary.image.AnimationFactoryImageScaleUtil" AnimationFactoryImageScaleUtil)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var AnimationFactoryInitializationVisitor (java_lazy "org.allbinary.animation.image.AnimationFactoryInitializationVisitor"))
(var BaseImageAnimationFactory (java_lazy "org.allbinary.animation.image.BaseImageAnimationFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var ImageJ2MEScaleUtil (java_lazy "org.allbinary.media.image.ImageJ2MEScaleUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set AnimationFactoryImageScaleUtil.__index AnimationFactoryImageScaleUtil)
(set AnimationFactoryImageScaleUtil.className "AnimationFactoryImageScaleUtil")
(set AnimationFactoryImageScaleUtil.javaClassName "org.allbinary.image.AnimationFactoryImageScaleUtil")
(fn AnimationFactoryImageScaleUtil._init_fields [self]
  (set self.imageScaleUtil_pAnimationFactoryImageScaleUtil (ImageJ2MEScaleUtil.getInstance)))
(fn AnimationFactoryImageScaleUtil._jinit [self]
  (AnimationFactoryImageScaleUtil._init_fields self)
  self)
(fn AnimationFactoryImageScaleUtil.new []
  (AnimationFactoryImageScaleUtil._jinit (setmetatable {} AnimationFactoryImageScaleUtil)))
(fn AnimationFactoryImageScaleUtil.getInstance []
  AnimationFactoryImageScaleUtil.instance_f)
(fn AnimationFactoryImageScaleUtil.createImage [self image width height scaleWidth scaleHeight]
  (var scaledImage nil)
  (if (and (not (rawequal scaleWidth 0)) (not (rawequal scaleHeight 0)))
    (do
      (var scaleX (/ (+ scaleWidth 0.0) (+ width 0.0)))
      (var scaleY (/ (+ scaleHeight 0.0) (+ height 0.0)))
      (if (or (and (rawequal scaleX 1.0) (rawequal scaleY 1.0)) (or (rawequal scaleX 0.0) (rawequal scaleY 0.0)))
        (do
          (set scaledImage image))
        (do
          (var scaledWidth (java_int (* scaleX (+ width 0.0))))
          (var scaledHeight (java_int (* scaleY (+ height 0.0))))
          (set scaledImage (self.imageScaleUtil_pAnimationFactoryImageScaleUtil:scale image scaledWidth scaledHeight)))))
    (do
      (set scaledImage image)))
  scaledImage)
(fn AnimationFactoryImageScaleUtil.processAdjust [self baseImageAnimationFactory]
  (var scaleProperties (baseImageAnimationFactory:getScalePropertiesP))
  (if (and (not (rawequal scaleProperties.scaleWidth 0)) (not (rawequal scaleProperties.scaleHeight 0)))
    (do
      (var animationFactoryInitializationVisitor (baseImageAnimationFactory:getAnimationFactoryInitializationVisitorP))
      (var scaleX (/ (+ scaleProperties.scaleWidth 0.0) (+ animationFactoryInitializationVisitor.width 0.0)))
      (var scaleY (/ (+ scaleProperties.scaleHeight 0.0) (+ animationFactoryInitializationVisitor.height 0.0)))
      (if (or (and (rawequal scaleX 1.0) (rawequal scaleY 1.0)) (or (rawequal scaleX 0.0) (rawequal scaleY 0.0)))
        nil
        (do
          (set animationFactoryInitializationVisitor.dx (java_int (* (+ animationFactoryInitializationVisitor.originalDx 0.0) scaleX)))
          (set animationFactoryInitializationVisitor.dy (java_int (* (+ animationFactoryInitializationVisitor.originalDy 0.0) scaleY))))))))
(set AnimationFactoryImageScaleUtil.instance_f (AnimationFactoryImageScaleUtil.new))
AnimationFactoryImageScaleUtil

