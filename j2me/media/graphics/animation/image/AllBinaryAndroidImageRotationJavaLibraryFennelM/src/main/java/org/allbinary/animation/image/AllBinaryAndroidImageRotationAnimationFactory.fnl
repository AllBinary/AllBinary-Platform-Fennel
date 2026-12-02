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
(var AllBinaryAndroidImageRotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory" AllBinaryAndroidImageRotationAnimationFactory)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
(var ImageCopyUtil (java_lazy "org.allbinary.media.image.ImageCopyUtil"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var BaseImageAnimationFactory (require "org.allbinary.animation.image.BaseImageAnimationFactory"))
(var AllBinaryAdjustedAndroidImageRotationAnimation (java_lazy "org.allbinary.animation.image.AllBinaryAdjustedAndroidImageRotationAnimation"))
(var AllBinaryFlickerAndroidImageRotationAnimation (java_lazy "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set AllBinaryAndroidImageRotationAnimationFactory.__index AllBinaryAndroidImageRotationAnimationFactory)
(set AllBinaryAndroidImageRotationAnimationFactory.className "AllBinaryAndroidImageRotationAnimationFactory")
(set AllBinaryAndroidImageRotationAnimationFactory.javaClassName "org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory")
(setmetatable AllBinaryAndroidImageRotationAnimationFactory {"__index" BaseImageAnimationFactory})
(fn AllBinaryAndroidImageRotationAnimationFactory._init_fields [self]
  (if (= self.angleIncrement nil)
    (do
      (set self.angleIncrement 0)))
  (if (= self.resizeCanvasForRotation nil)
    (do
      (set self.resizeCanvasForRotation false))))
(fn AllBinaryAndroidImageRotationAnimationFactory.createFactory [image width height animationBehaviorFactory]
  (AllBinaryAndroidImageRotationAnimationFactory.new image width height (java_int (/ (. (AngleFactory.getInstance) "TOTAL_ANGLE") (: (GameConfigurationCentral.getInstance) "getGameControlFidelity"))) animationBehaviorFactory false))
(fn AllBinaryAndroidImageRotationAnimationFactory.createFactoryA [image width height angleIncrement animationBehaviorFactory]
  (AllBinaryAndroidImageRotationAnimationFactory.new image width height angleIncrement animationBehaviorFactory false))
(fn AllBinaryAndroidImageRotationAnimationFactory.createFactoryU [image animationBehaviorFactory]
  (var androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory.new image (image:getWidth) (image:getHeight) (java_int (/ (. (AngleFactory.getInstance) "TOTAL_ANGLE") (: (GameConfigurationCentral.getInstance) "getGameControlFidelity"))) animationBehaviorFactory false))
  (androidImageRotationAnimationFactory:init (- (// (pick-values 1 (image:getWidth)) (lshift 1 2))) (- (// (pick-values 1 (image:getHeight)) (lshift 1 2))))
  androidImageRotationAnimationFactory)
(fn AllBinaryAndroidImageRotationAnimationFactory.createFactoryDXYU [image dx dy animationBehaviorFactory]
  (var androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory.new image (image:getWidth) (image:getHeight) (java_int (/ (. (AngleFactory.getInstance) "TOTAL_ANGLE") (: (GameConfigurationCentral.getInstance) "getGameControlFidelity"))) animationBehaviorFactory false))
  (androidImageRotationAnimationFactory:init dx dy)
  androidImageRotationAnimationFactory)
(fn AllBinaryAndroidImageRotationAnimationFactory.createFactoryADXY [image width height dx dy angleIncrement animationBehaviorFactory resizeCanvasForRotation]
  (var androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory.new image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation))
  (androidImageRotationAnimationFactory:init dx dy)
  androidImageRotationAnimationFactory)
(fn AllBinaryAndroidImageRotationAnimationFactory.init [self dx dy]
  (set self.animationFactoryInitializationVisitor.dx dx)
  (set self.animationFactoryInitializationVisitor.dy dy)
  (set self.animationFactoryInitializationVisitor.originalDx dx)
  (set self.animationFactoryInitializationVisitor.originalDy dy))
(do
  (java_overload AllBinaryAndroidImageRotationAnimationFactory "init" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn AllBinaryAndroidImageRotationAnimationFactory._jinit [self image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation]
  (java_super_init BaseImageAnimationFactory self image (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory)
  (AllBinaryAndroidImageRotationAnimationFactory._init_fields self)
  (set self.angleIncrement angleIncrement)
  (set self.resizeCanvasForRotation resizeCanvasForRotation)
  self)
(fn AllBinaryAndroidImageRotationAnimationFactory.new [...]
  (var self (setmetatable {} AllBinaryAndroidImageRotationAnimationFactory))
  (AllBinaryAndroidImageRotationAnimationFactory._jinit self ...)
  self)
(fn AllBinaryAndroidImageRotationAnimationFactory.getCanvasImage [self]
  (var features (Features.getInstance))
  (if (and self.resizeCanvasForRotation (not (pick-values 1 (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL")))))
    (do
      (: (ImageCopyUtil.getInstance) "createImageScale" (self:getImage) 1.44 false))
    (do
      (self:getImage))))
(java_overload AllBinaryAndroidImageRotationAnimationFactory "getCanvasImage" 0)
(fn AllBinaryAndroidImageRotationAnimationFactory.getInstance [self instanceId]
  (var canvasImage (self:getCanvasImage))
  (var scaledImage (self.animationFactoryImageScaleUtil:createImage canvasImage self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
  (var copyOfScaledImage (: (ImageCopyUtil.getInstance) "createImage" scaledImage))
  (if (or (not (rawequal self.animationFactoryInitializationVisitor.dx 0)) (not (rawequal self.animationFactoryInitializationVisitor.dy 0)))
    (do
      (self.animationFactoryImageScaleUtil:processAdjust self)
      (AllBinaryAdjustedAndroidImageRotationAnimation.new scaledImage copyOfScaledImage (AngleInfo.getInstance self.angleIncrement) (. (AngleFactory.getInstance) "TOTAL_ANGLE") self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory:getOrCreateInstance)))
    (do
      (AllBinaryFlickerAndroidImageRotationAnimation.new scaledImage copyOfScaledImage (AngleInfo.getInstance self.angleIncrement) (. (AngleFactory.getInstance) "TOTAL_ANGLE") (self.animationBehaviorFactory:getOrCreateInstance)))))
(do
  (java_overload AllBinaryAndroidImageRotationAnimationFactory "getInstance" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
AllBinaryAndroidImageRotationAnimationFactory

