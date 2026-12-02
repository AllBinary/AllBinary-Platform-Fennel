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
(set ImageCaptionIndexedAnimationFactory.__index ImageCaptionIndexedAnimationFactory)
(set ImageCaptionIndexedAnimationFactory.className "ImageCaptionIndexedAnimationFactory")
(set ImageCaptionIndexedAnimationFactory.javaClassName "org.allbinary.animation.image.sprite.ImageCaptionIndexedAnimationFactory")
(set ImageCaptionIndexedAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set ImageCaptionIndexedAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn ImageCaptionIndexedAnimationFactory._init_fields [self]
  (set self.animationFactoryImageScaleUtil (AnimationFactoryImageScaleUtil.getInstance))
  (set self.animationFactorySpriteScaleUtil (AnimationFactorySpriteScaleUtil.getInstance))
  (if (= self.captionImage nil)
    (do
      (set self.captionImage nil)))
  (if (= self.spriteMovieImage nil)
    (do
      (set self.spriteMovieImage nil)))
  (if (= self.frameWidth nil)
    (do
      (set self.frameWidth 0)))
  (if (= self.frameHeight nil)
    (do
      (set self.frameHeight 0)))
  (if (= self.captionDx nil)
    (do
      (set self.captionDx 0)))
  (if (= self.captionDy nil)
    (do
      (set self.captionDy 0)))
  (if (= self.dx nil)
    (do
      (set self.dx 0)))
  (if (= self.dy nil)
    (do
      (set self.dy 0)))
  (if (= self.time nil)
    (do
      (set self.time 0)))
  (if (= self.soundInterface nil)
    (do
      (set self.soundInterface nil)))
  (set self.scaleProperties ScaleProperties.instance_f)
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil))))
(fn ImageCaptionIndexedAnimationFactory._jinit [self captionImage spriteMovieImage soundInterface frameWidth frameHeight captionDx captionDy dx dy time animationBehaviorFactory]
  (ImageCaptionIndexedAnimationFactory._init_fields self)
  (if (rawequal animationBehaviorFactory (AnimationBehaviorFactory.getInstance))
    (do
      (ForcedLogUtil.log "Using default AnimationBehaviorFactory with IndexedAnimationFactory" self)))
  (set self.captionImage captionImage)
  (set self.spriteMovieImage spriteMovieImage)
  (set self.frameWidth frameWidth)
  (set self.frameHeight frameHeight)
  (set self.captionDx captionDx)
  (set self.captionDy captionDy)
  (set self.dx dx)
  (set self.dy dy)
  (set self.time time)
  (set self.soundInterface soundInterface)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  self)
(fn ImageCaptionIndexedAnimationFactory.new [...]
  (var self (setmetatable {} ImageCaptionIndexedAnimationFactory))
  (ImageCaptionIndexedAnimationFactory._jinit self ...)
  self)
(fn ImageCaptionIndexedAnimationFactory.getInstance [self instanceId]
  (var scaledImage (self.animationFactoryImageScaleUtil:createImage self.captionImage (self.captionImage:getWidth) (self.captionImage:getHeight) self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
  (var animationInterface (ImageAnimation.new scaledImage (self.animationBehaviorFactory:getOrCreateInstance)))
  (var sprite (self.animationFactorySpriteScaleUtil:createImage self.spriteMovieImage self.frameWidth self.frameHeight self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
  (var movieIndexedAnimationInterface (SpriteIndexedAnimation.new sprite self.spriteMovieImage (. (BasicColorUtil.getInstance) "ZERO_ARRAY") (self.animationBehaviorFactory:getOrCreateInstance)))
  (var player (self.soundInterface:getPlayerP))
  (if (rawequal player nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "Sound Was not Initialized") 0)))
  (CaptionIndexedAnimation.new animationInterface movieIndexedAnimationInterface player self.captionDx self.captionDy self.dx self.dy self.time (self.animationBehaviorFactory:getOrCreateInstance)))
(fn ImageCaptionIndexedAnimationFactory.setInitialScale [self scaleProperties]
  (set self.scaleProperties scaleProperties))
ImageCaptionIndexedAnimationFactory

