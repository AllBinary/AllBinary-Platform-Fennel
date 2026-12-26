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
(var ImageArrayAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.ImageArrayAnimationFactory" ImageArrayAnimationFactory)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var AdjustedImageArrayAnimation (java_lazy "org.allbinary.animation.image.AdjustedImageArrayAnimation"))
(var ImageArrayAnimation (java_lazy "org.allbinary.animation.image.ImageArrayAnimation"))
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
(set ImageArrayAnimationFactory.__index ImageArrayAnimationFactory)
(set ImageArrayAnimationFactory.className "ImageArrayAnimationFactory")
(set ImageArrayAnimationFactory.javaClassName "org.allbinary.animation.image.ImageArrayAnimationFactory")
(set ImageArrayAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set ImageArrayAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn ImageArrayAnimationFactory._init_fields [self]
  (set self.dx_pImageArrayAnimationFactory 0)
  (set self.dy_pImageArrayAnimationFactory 0)
  (if (= self.imageArray_pImageArrayAnimationFactory nil)
    (do
      (set self.imageArray_pImageArrayAnimationFactory nil)))
  (if (= self.animationBehaviorFactory_pImageArrayAnimationFactory nil)
    (do
      (set self.animationBehaviorFactory_pImageArrayAnimationFactory nil))))
(fn ImageArrayAnimationFactory._jinit [self imageArray dx dy animationBehaviorFactory]
  (ImageArrayAnimationFactory._init_fields self)
  (set self.imageArray_pImageArrayAnimationFactory imageArray)
  (set self.animationBehaviorFactory_pImageArrayAnimationFactory animationBehaviorFactory)
  (set self.dx_pImageArrayAnimationFactory dx)
  (set self.dy_pImageArrayAnimationFactory dy)
  self)
(fn ImageArrayAnimationFactory.new [...]
  (var self (setmetatable {} ImageArrayAnimationFactory))
  (ImageArrayAnimationFactory._jinit self ...)
  self)
(fn ImageArrayAnimationFactory.getInstance [self instanceId]
  (if (or (not (rawequal self.dx_pImageArrayAnimationFactory 0)) (not (rawequal self.dy_pImageArrayAnimationFactory 0)))
    (do
      (AdjustedImageArrayAnimation.new self.imageArray_pImageArrayAnimationFactory self.dx_pImageArrayAnimationFactory self.dy_pImageArrayAnimationFactory (self.animationBehaviorFactory_pImageArrayAnimationFactory:getOrCreateInstance)))
    (do
      (ImageArrayAnimation.new self.imageArray_pImageArrayAnimationFactory (AnimationBehavior.getInstance)))))
(fn ImageArrayAnimationFactory.setInitialScale [self scaleProperties] nil)
ImageArrayAnimationFactory

