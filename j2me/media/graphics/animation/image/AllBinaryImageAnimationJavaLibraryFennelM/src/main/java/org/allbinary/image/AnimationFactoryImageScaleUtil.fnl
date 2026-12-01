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
(var AnimationFactoryInitializationVisitor (java_lazy "org.allbinary.animation.image.AnimationFactoryInitializationVisitor"))
(var BaseImageAnimationFactory (java_lazy "org.allbinary.animation.image.BaseImageAnimationFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var ImageJ2MEScaleUtil (java_lazy "org.allbinary.media.image.ImageJ2MEScaleUtil"))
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
(set AnimationFactoryImageScaleUtil.__index AnimationFactoryImageScaleUtil)
(set AnimationFactoryImageScaleUtil.className "AnimationFactoryImageScaleUtil")
(set AnimationFactoryImageScaleUtil.javaClassName "org.allbinary.image.AnimationFactoryImageScaleUtil")
(fn AnimationFactoryImageScaleUtil._init_fields [self]
  (set self.imageScaleUtil (ImageJ2MEScaleUtil.getInstance)))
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
          (set scaledImage (self.imageScaleUtil:scale image scaledWidth scaledHeight)))))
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
          (set animationFactoryInitializationVisitor.dx (java_int (* animationFactoryInitializationVisitor.originalDx scaleX)))
          (set animationFactoryInitializationVisitor.dy (java_int (* animationFactoryInitializationVisitor.originalDy scaleY))))))))
(set AnimationFactoryImageScaleUtil.instance_f (AnimationFactoryImageScaleUtil.new))
AnimationFactoryImageScaleUtil

