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
;; package org.allbinary.animation.image
(var AllBinaryFlickerAndroidImageRotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimationFactory" AllBinaryFlickerAndroidImageRotationAnimationFactory)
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
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var ImageCopyUtil (java_lazy "org.allbinary.media.image.ImageCopyUtil"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var AllBinaryFlickerAndroidImageRotationAnimation (java_lazy "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation"))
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
(set AllBinaryFlickerAndroidImageRotationAnimationFactory.__index AllBinaryFlickerAndroidImageRotationAnimationFactory)
(set AllBinaryFlickerAndroidImageRotationAnimationFactory.className "AllBinaryFlickerAndroidImageRotationAnimationFactory")
(set AllBinaryFlickerAndroidImageRotationAnimationFactory.javaClassName "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimationFactory")
(set AllBinaryFlickerAndroidImageRotationAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set AllBinaryFlickerAndroidImageRotationAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory._init_fields [self]
  (set self.image_pAllBinaryFlickerAndroidImageRotationAnimationFactory NullImage.NULL_IMAGE)
  (if (= self.angleIncrement_pAllBinaryFlickerAndroidImageRotationAnimationFactory nil)
    (do
      (set self.angleIncrement_pAllBinaryFlickerAndroidImageRotationAnimationFactory 0)))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil))))
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory._jinit [self image width height angleIncrement animationBehaviorFactory]
  (AllBinaryFlickerAndroidImageRotationAnimationFactory._init_fields self)
  (self:setImage image)
  (set self.angleIncrement_pAllBinaryFlickerAndroidImageRotationAnimationFactory angleIncrement)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  self)
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.new [...]
  (var self (setmetatable {} AllBinaryFlickerAndroidImageRotationAnimationFactory))
  (AllBinaryFlickerAndroidImageRotationAnimationFactory._jinit self ...)
  self)
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.getInstance [self instanceId]
  (var image (: (ImageCopyUtil.getInstance) "createImage" (self:getImage)))
  (AllBinaryFlickerAndroidImageRotationAnimation.new (self:getImage) image (AngleInfo.getInstance self.angleIncrement_pAllBinaryFlickerAndroidImageRotationAnimationFactory) (. (AngleFactory.getInstance) "TOTAL_ANGLE") (self.animationBehaviorFactory:getOrCreateInstance)))
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.getAngleIncrement [self]
  self.angleIncrement_pAllBinaryFlickerAndroidImageRotationAnimationFactory)
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.setImage [self image]
  (set self.image_pAllBinaryFlickerAndroidImageRotationAnimationFactory image))
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.getImage [self]
  self.image_pAllBinaryFlickerAndroidImageRotationAnimationFactory)
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.setInitialScale [self scaleProperties] nil)
AllBinaryFlickerAndroidImageRotationAnimationFactory

