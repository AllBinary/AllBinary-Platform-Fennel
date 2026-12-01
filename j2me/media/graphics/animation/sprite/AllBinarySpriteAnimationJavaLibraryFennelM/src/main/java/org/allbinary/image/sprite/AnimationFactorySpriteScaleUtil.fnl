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
;; package org.allbinary.image.sprite
(var AnimationFactorySpriteScaleUtil {})
(tset package.loaded "org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil" AnimationFactorySpriteScaleUtil)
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
(var SpriteFactory (java_lazy "org.allbinary.game.layer.SpriteFactory"))
(var OpenGLUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLUtil"))
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var ImageCacheFactory (java_lazy "org.allbinary.image.ImageCacheFactory"))
(var OpenGLESImageExclusionUtil (java_lazy "org.allbinary.image.opengles.OpenGLESImageExclusionUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var J2SEMath (java_lazy "org.allbinary.logic.math.J2SEMath"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ImageScaleUtil (java_lazy "org.allbinary.media.image.ImageScaleUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set AnimationFactorySpriteScaleUtil.__index AnimationFactorySpriteScaleUtil)
(set AnimationFactorySpriteScaleUtil.className "AnimationFactorySpriteScaleUtil")
(set AnimationFactorySpriteScaleUtil.javaClassName "org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil")
(fn AnimationFactorySpriteScaleUtil._init_fields [self]
  (set self.imageCache (ImageCacheFactory.getInstance))
  (set self.imageScaleUtil (ImageScaleUtil.getInstance))
  (set self.openGLUtil (OpenGLUtil.getInstance))
  (set self.j2seMath (J2SEMath.getInstance))
  (set self.openGLESImageExclusionUtil (OpenGLESImageExclusionUtil.getInstance)))
(fn AnimationFactorySpriteScaleUtil._jinit [self]
  (AnimationFactorySpriteScaleUtil._init_fields self)
  self)
(fn AnimationFactorySpriteScaleUtil.new []
  (AnimationFactorySpriteScaleUtil._jinit (setmetatable {} AnimationFactorySpriteScaleUtil)))
(fn AnimationFactorySpriteScaleUtil.getInstance []
  AnimationFactorySpriteScaleUtil.instance_f)
(fn AnimationFactorySpriteScaleUtil.createImage [self image width height scaleWidth scaleHeight]
  (var spriteFactory (SpriteFactory.getInstance))
  (var sprite nil)
  (var scaledImage nil)
  (if (and (not (rawequal scaleWidth 0)) (not (rawequal scaleHeight 0)))
    (do
      (var scaleX (/ (+ scaleWidth 0.0) (+ width 0.0)))
      (var scaleY (/ (+ scaleHeight 0.0) (+ height 0.0)))
      (if (or (and (rawequal scaleX 1.0) (rawequal scaleY 1.0)) (or (rawequal scaleX 0.0) (rawequal scaleY 0.0)))
        (do
          (set scaledImage (self.openGLUtil:addImage image))
          (set sprite (spriteFactory:createSprite scaledImage width height)))
        (do
          (if (self.openGLESImageExclusionUtil:isCustomScaling image)
            (do
              (var width2 (self.j2seMath:round (- (+ scaleWidth 0.0) 0.5)))
              (var height2 (self.j2seMath:round (- (+ scaleHeight 0.0) 0.5)))
              (var multiplesOf16Width (java_idiv width2 16))
              (var by16Width (* multiplesOf16Width 16))
              (set scaleX (/ (+ by16Width 0.0) (+ width 0.0)))
              (var multiplesOf16Height (java_idiv height2 16))
              (var by16Height (* multiplesOf16Height 16))
              (set scaleY (/ (+ by16Height 0.0) (+ height 0.0)))
              (if (< scaleWidth width)
                (do
                  (set scaleX (* scaleX 2.35))))
              (if (< scaleHeight height)
                (do
                  (set scaleY (* scaleY 2.35))))))
          (set scaledImage (self.imageScaleUtil:createImage2 self.imageCache image scaleX 1.0 scaleY 1.0 true))
          (set sprite (spriteFactory:createSprite scaledImage (java_int (* (+ width 0.0) scaleX)) (java_int (* (+ height 0.0) scaleY)))))))
    (do
      (set scaledImage (self.openGLUtil:addImage image))
      (set sprite (spriteFactory:createSprite scaledImage width height))))
  sprite)
(set AnimationFactorySpriteScaleUtil.instance_f (AnimationFactorySpriteScaleUtil.new))
AnimationFactorySpriteScaleUtil

