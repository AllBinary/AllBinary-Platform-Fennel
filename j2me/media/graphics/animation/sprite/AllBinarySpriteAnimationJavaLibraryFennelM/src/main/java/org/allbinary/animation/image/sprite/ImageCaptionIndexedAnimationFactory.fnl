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
;; package org.allbinary.animation.image.sprite
(var ImageCaptionIndexedAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.sprite.ImageCaptionIndexedAnimationFactory" ImageCaptionIndexedAnimationFactory)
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
(var Sprite (java_lazy "javax.microedition.lcdui.game.Sprite"))
(var Player (java_lazy "javax.microedition.media.Player"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var CaptionIndexedAnimation (java_lazy "org.allbinary.animation.caption.CaptionIndexedAnimation"))
(var ImageAnimation (java_lazy "org.allbinary.animation.image.ImageAnimation"))
(var BasicColorUtil (java_lazy "org.allbinary.graphics.color.BasicColorUtil"))
(var AnimationFactoryImageScaleUtil (java_lazy "org.allbinary.image.AnimationFactoryImageScaleUtil"))
(var AnimationFactorySpriteScaleUtil (java_lazy "org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var SpriteIndexedAnimation (java_lazy "org.allbinary.animation.image.sprite.SpriteIndexedAnimation"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set ImageCaptionIndexedAnimationFactory.__index ImageCaptionIndexedAnimationFactory)
(set ImageCaptionIndexedAnimationFactory.className "ImageCaptionIndexedAnimationFactory")
(set ImageCaptionIndexedAnimationFactory.javaClassName "org.allbinary.animation.image.sprite.ImageCaptionIndexedAnimationFactory")
(set ImageCaptionIndexedAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set ImageCaptionIndexedAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn ImageCaptionIndexedAnimationFactory._init_fields [self]
  (set self.animationFactoryImageScaleUtil (AnimationFactoryImageScaleUtil.getInstance))
  (set self.animationFactorySpriteScaleUtil_pImageCaptionIndexedAnimationFactory (AnimationFactorySpriteScaleUtil.getInstance))
  (if (= self.captionImage_pImageCaptionIndexedAnimationFactory nil)
    (do
      (set self.captionImage_pImageCaptionIndexedAnimationFactory nil)))
  (if (= self.spriteMovieImage_pImageCaptionIndexedAnimationFactory nil)
    (do
      (set self.spriteMovieImage_pImageCaptionIndexedAnimationFactory nil)))
  (if (= self.frameWidth_pImageCaptionIndexedAnimationFactory nil)
    (do
      (set self.frameWidth_pImageCaptionIndexedAnimationFactory 0)))
  (if (= self.frameHeight_pImageCaptionIndexedAnimationFactory nil)
    (do
      (set self.frameHeight_pImageCaptionIndexedAnimationFactory 0)))
  (if (= self.captionDx_pImageCaptionIndexedAnimationFactory nil)
    (do
      (set self.captionDx_pImageCaptionIndexedAnimationFactory 0)))
  (if (= self.captionDy_pImageCaptionIndexedAnimationFactory nil)
    (do
      (set self.captionDy_pImageCaptionIndexedAnimationFactory 0)))
  (if (= self.dx_pImageCaptionIndexedAnimationFactory nil)
    (do
      (set self.dx_pImageCaptionIndexedAnimationFactory 0)))
  (if (= self.dy_pImageCaptionIndexedAnimationFactory nil)
    (do
      (set self.dy_pImageCaptionIndexedAnimationFactory 0)))
  (if (= self.time_pImageCaptionIndexedAnimationFactory nil)
    (do
      (set self.time_pImageCaptionIndexedAnimationFactory 0)))
  (if (= self.soundInterface_pImageCaptionIndexedAnimationFactory nil)
    (do
      (set self.soundInterface_pImageCaptionIndexedAnimationFactory nil)))
  (set self.scaleProperties ScaleProperties.instance_f)
  (if (= self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory nil)
    (do
      (set self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory nil))))
(fn ImageCaptionIndexedAnimationFactory._jinit [self captionImage spriteMovieImage soundInterface frameWidth frameHeight captionDx captionDy dx dy time animationBehaviorFactory]
  (ImageCaptionIndexedAnimationFactory._init_fields self)
  (if (rawequal animationBehaviorFactory (AnimationBehaviorFactory.getInstance))
    (do
      (ForcedLogUtil.log "Using default AnimationBehaviorFactory with IndexedAnimationFactory" self)))
  (set self.captionImage_pImageCaptionIndexedAnimationFactory captionImage)
  (set self.spriteMovieImage_pImageCaptionIndexedAnimationFactory spriteMovieImage)
  (set self.frameWidth_pImageCaptionIndexedAnimationFactory frameWidth)
  (set self.frameHeight_pImageCaptionIndexedAnimationFactory frameHeight)
  (set self.captionDx_pImageCaptionIndexedAnimationFactory captionDx)
  (set self.captionDy_pImageCaptionIndexedAnimationFactory captionDy)
  (set self.dx_pImageCaptionIndexedAnimationFactory dx)
  (set self.dy_pImageCaptionIndexedAnimationFactory dy)
  (set self.time_pImageCaptionIndexedAnimationFactory time)
  (set self.soundInterface_pImageCaptionIndexedAnimationFactory soundInterface)
  (set self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory animationBehaviorFactory)
  self)
(fn ImageCaptionIndexedAnimationFactory.new [...]
  (var self (setmetatable {} ImageCaptionIndexedAnimationFactory))
  (ImageCaptionIndexedAnimationFactory._jinit self ...)
  self)
(fn ImageCaptionIndexedAnimationFactory.getInstance [self instanceId]
  (var scaledImage (self.animationFactoryImageScaleUtil:createImage self.captionImage_pImageCaptionIndexedAnimationFactory (self.captionImage_pImageCaptionIndexedAnimationFactory:getWidth) (self.captionImage_pImageCaptionIndexedAnimationFactory:getHeight) self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
  (var animationInterface (ImageAnimation.new scaledImage (self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory:getOrCreateInstance)))
  (var sprite (self.animationFactorySpriteScaleUtil_pImageCaptionIndexedAnimationFactory:createImage self.spriteMovieImage_pImageCaptionIndexedAnimationFactory self.frameWidth_pImageCaptionIndexedAnimationFactory self.frameHeight_pImageCaptionIndexedAnimationFactory self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
  (var movieIndexedAnimationInterface (SpriteIndexedAnimation.new sprite self.spriteMovieImage_pImageCaptionIndexedAnimationFactory (. (BasicColorUtil.getInstance) "ZERO_ARRAY") (self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory:getOrCreateInstance)))
  (var player (self.soundInterface_pImageCaptionIndexedAnimationFactory:getPlayerP))
  (if (rawequal player nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "Sound Was not Initialized") 0)))
  (CaptionIndexedAnimation.new animationInterface movieIndexedAnimationInterface player self.captionDx_pImageCaptionIndexedAnimationFactory self.captionDy_pImageCaptionIndexedAnimationFactory self.dx_pImageCaptionIndexedAnimationFactory self.dy_pImageCaptionIndexedAnimationFactory self.time_pImageCaptionIndexedAnimationFactory (self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory:getOrCreateInstance)))
(fn ImageCaptionIndexedAnimationFactory.setInitialScale [self scaleProperties]
  (set self.scaleProperties scaleProperties))
ImageCaptionIndexedAnimationFactory

