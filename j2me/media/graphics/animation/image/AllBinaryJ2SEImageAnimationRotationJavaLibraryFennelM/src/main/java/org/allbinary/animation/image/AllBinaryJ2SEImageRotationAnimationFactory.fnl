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
(var AllBinaryJ2SEImageRotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory" AllBinaryJ2SEImageRotationAnimationFactory)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var OpenGLUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLUtil"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var ImageCopyUtil (java_lazy "org.allbinary.media.image.ImageCopyUtil"))
(var BaseImageAnimationFactory (require "org.allbinary.animation.image.BaseImageAnimationFactory"))
(var AllBinaryAdjustedJ2SEImageRotationAnimation (java_lazy "org.allbinary.animation.image.AllBinaryAdjustedJ2SEImageRotationAnimation"))
(var AllBinaryJ2SEImageRotationAnimation (java_lazy "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation"))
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
(set AllBinaryJ2SEImageRotationAnimationFactory.__index AllBinaryJ2SEImageRotationAnimationFactory)
(set AllBinaryJ2SEImageRotationAnimationFactory.className "AllBinaryJ2SEImageRotationAnimationFactory")
(set AllBinaryJ2SEImageRotationAnimationFactory.javaClassName "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory")
(setmetatable AllBinaryJ2SEImageRotationAnimationFactory {"__index" BaseImageAnimationFactory})
(fn AllBinaryJ2SEImageRotationAnimationFactory._init_fields [self]
  (if (= self.angleIncrementP nil)
    (do
      (set self.angleIncrementP 0)))
  (if (= self.resizeCanvasForRotation nil)
    (do
      (set self.resizeCanvasForRotation false))))
(fn AllBinaryJ2SEImageRotationAnimationFactory.createDXY [image width height dx dy angleIncrement animationBehaviorFactory resizeCanvasForRotation]
  (var imageRotationAnimationFactory (AllBinaryJ2SEImageRotationAnimationFactory.new image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation))
  (set imageRotationAnimationFactory.animationFactoryInitializationVisitor.dx dx)
  (set imageRotationAnimationFactory.animationFactoryInitializationVisitor.dy dy)
  (set imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDx dx)
  (set imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDy dy)
  imageRotationAnimationFactory)
(fn AllBinaryJ2SEImageRotationAnimationFactory._jinit [self image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation]
  (java_super_init BaseImageAnimationFactory self image (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory)
  (AllBinaryJ2SEImageRotationAnimationFactory._init_fields self)
  (set self.angleIncrementP angleIncrement)
  (set self.resizeCanvasForRotation resizeCanvasForRotation)
  self)
(fn AllBinaryJ2SEImageRotationAnimationFactory.new [...]
  (var self (setmetatable {} AllBinaryJ2SEImageRotationAnimationFactory))
  (AllBinaryJ2SEImageRotationAnimationFactory._jinit self ...)
  self)
(fn AllBinaryJ2SEImageRotationAnimationFactory.getCanvasImage [self]
  (var features (Features.getInstance))
  (if (and self.resizeCanvasForRotation (not (pick-values 1 (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL")))))
    (do
      (: (ImageCopyUtil.getInstance) "createImageScale" (self:getImage) 1.44 false))
    (do
      (self:getImage))))
(java_overload AllBinaryJ2SEImageRotationAnimationFactory "getCanvasImage" 0)
(fn AllBinaryJ2SEImageRotationAnimationFactory.getInstance [self instanceId]
  (var imageCopyUtil (ImageCopyUtil.getInstance))
  (var canvasImage (self:getCanvasImage))
  (var scaledImage (self.animationFactoryImageScaleUtil:createImage canvasImage self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
  (var openGLUtil (OpenGLUtil.getInstance))
  (set scaledImage (openGLUtil:addImage scaledImage))
  (var copyOfScaledImage (imageCopyUtil:createImageForRotation scaledImage))
  (if (or (not (rawequal self.animationFactoryInitializationVisitor.dx 0)) (not (rawequal self.animationFactoryInitializationVisitor.dy 0)))
    (do
      (self.animationFactoryImageScaleUtil:processAdjust self)
      (AllBinaryAdjustedJ2SEImageRotationAnimation.new scaledImage copyOfScaledImage (AngleInfo.getInstance self.angleIncrementP) (. (AngleFactory.getInstance) "TOTAL_ANGLE") self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory:getOrCreateInstance)))
    (do
      (AllBinaryJ2SEImageRotationAnimation.new scaledImage copyOfScaledImage (AngleInfo.getInstance self.angleIncrementP) (. (AngleFactory.getInstance) "TOTAL_ANGLE") (self.animationBehaviorFactory:getOrCreateInstance)))))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimationFactory "getInstance" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AllBinaryJ2SEImageRotationAnimationFactory.getAngleIncrement [self]
  self.angleIncrementP)
(java_overload AllBinaryJ2SEImageRotationAnimationFactory "getAngleIncrement" 0)
AllBinaryJ2SEImageRotationAnimationFactory

