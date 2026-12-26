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
(set AnimationFactorySpriteScaleUtil.__index AnimationFactorySpriteScaleUtil)
(set AnimationFactorySpriteScaleUtil.className "AnimationFactorySpriteScaleUtil")
(set AnimationFactorySpriteScaleUtil.javaClassName "org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil")
(fn AnimationFactorySpriteScaleUtil._init_fields [self]
  (set self.imageCache_pAnimationFactorySpriteScaleUtil (ImageCacheFactory.getInstance))
  (set self.imageScaleUtil_pAnimationFactorySpriteScaleUtil (ImageScaleUtil.getInstance))
  (set self.openGLUtil_pAnimationFactorySpriteScaleUtil (OpenGLUtil.getInstance))
  (set self.j2seMath_pAnimationFactorySpriteScaleUtil (J2SEMath.getInstance))
  (set self.openGLESImageExclusionUtil_pAnimationFactorySpriteScaleUtil (OpenGLESImageExclusionUtil.getInstance)))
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
          (set scaledImage (self.openGLUtil_pAnimationFactorySpriteScaleUtil:addImage image))
          (set sprite (spriteFactory:createSprite scaledImage width height)))
        (do
          (if (self.openGLESImageExclusionUtil_pAnimationFactorySpriteScaleUtil:isCustomScaling image)
            (do
              (var width2 (self.j2seMath_pAnimationFactorySpriteScaleUtil:round (- (+ scaleWidth 0.0) 0.5)))
              (var height2 (self.j2seMath_pAnimationFactorySpriteScaleUtil:round (- (+ scaleHeight 0.0) 0.5)))
              (var multiplesOf16Width (java_idiv width2 16))
              (var by16Width (- (band (+ (* multiplesOf16Width 16) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (set scaleX (/ (+ by16Width 0.0) (+ width 0.0)))
              (var multiplesOf16Height (java_idiv height2 16))
              (var by16Height (- (band (+ (* multiplesOf16Height 16) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (set scaleY (/ (+ by16Height 0.0) (+ height 0.0)))
              (if (< scaleWidth width)
                (do
                  (set scaleX (* scaleX 2.35))))
              (if (< scaleHeight height)
                (do
                  (set scaleY (* scaleY 2.35))))))
          (set scaledImage (self.imageScaleUtil_pAnimationFactorySpriteScaleUtil:createImage2 self.imageCache_pAnimationFactorySpriteScaleUtil image scaleX 1.0 scaleY 1.0 true))
          (set sprite (spriteFactory:createSprite scaledImage (java_int (* (+ width 0.0) scaleX)) (java_int (* (+ height 0.0) scaleY)))))))
    (do
      (set scaledImage (self.openGLUtil_pAnimationFactorySpriteScaleUtil:addImage image))
      (set sprite (spriteFactory:createSprite scaledImage width height))))
  sprite)
(set AnimationFactorySpriteScaleUtil.instance_f (AnimationFactorySpriteScaleUtil.new))
AnimationFactorySpriteScaleUtil

