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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AllBinaryAndroidImageRotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory" AllBinaryAndroidImageRotationAnimationFactory)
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(set AllBinaryAndroidImageRotationAnimationFactory.__index AllBinaryAndroidImageRotationAnimationFactory)
(set AllBinaryAndroidImageRotationAnimationFactory.className "AllBinaryAndroidImageRotationAnimationFactory")
(set AllBinaryAndroidImageRotationAnimationFactory.javaClassName "org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory")
(setmetatable AllBinaryAndroidImageRotationAnimationFactory {"__index" BaseImageAnimationFactory})
(fn AllBinaryAndroidImageRotationAnimationFactory._init_fields [self]
  (if (= self.angleIncrement_pAllBinaryAndroidImageRotationAnimationFactory nil)
    (do
      (set self.angleIncrement_pAllBinaryAndroidImageRotationAnimationFactory 0)))
  (if (= self.resizeCanvasForRotation_pAllBinaryAndroidImageRotationAnimationFactory nil)
    (do
      (set self.resizeCanvasForRotation_pAllBinaryAndroidImageRotationAnimationFactory false))))
(fn AllBinaryAndroidImageRotationAnimationFactory.createFactory [image width height animationBehaviorFactory]
  (AllBinaryAndroidImageRotationAnimationFactory.new image width height (- (band (+ (pick-values 1 (java_idiv (. (AngleFactory.getInstance) "TOTAL_ANGLE") (: (GameConfigurationCentral.getInstance) "getGameControlFidelity"))) 0x8000) 0xFFFF) 0x8000) animationBehaviorFactory false))
(fn AllBinaryAndroidImageRotationAnimationFactory.createFactoryA [image width height angleIncrement animationBehaviorFactory]
  (AllBinaryAndroidImageRotationAnimationFactory.new image width height angleIncrement animationBehaviorFactory false))
(fn AllBinaryAndroidImageRotationAnimationFactory.createFactoryU [image animationBehaviorFactory]
  (var androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory.new image (image:getWidth) (image:getHeight) (- (band (+ (pick-values 1 (java_idiv (. (AngleFactory.getInstance) "TOTAL_ANGLE") (: (GameConfigurationCentral.getInstance) "getGameControlFidelity"))) 0x8000) 0xFFFF) 0x8000) animationBehaviorFactory false))
  (androidImageRotationAnimationFactory:init (- (// (pick-values 1 (image:getWidth)) (lshift 1 (band 2 31)))) (- (// (pick-values 1 (image:getHeight)) (lshift 1 (band 2 31)))))
  androidImageRotationAnimationFactory)
(fn AllBinaryAndroidImageRotationAnimationFactory.createFactoryDXYU [image dx dy animationBehaviorFactory]
  (var androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory.new image (image:getWidth) (image:getHeight) (- (band (+ (pick-values 1 (java_idiv (. (AngleFactory.getInstance) "TOTAL_ANGLE") (: (GameConfigurationCentral.getInstance) "getGameControlFidelity"))) 0x8000) 0xFFFF) 0x8000) animationBehaviorFactory false))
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
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn AllBinaryAndroidImageRotationAnimationFactory._jinit [self image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation]
  (java_super_init BaseImageAnimationFactory self image (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory)
  (AllBinaryAndroidImageRotationAnimationFactory._init_fields self)
  (set self.angleIncrement_pAllBinaryAndroidImageRotationAnimationFactory angleIncrement)
  (set self.resizeCanvasForRotation_pAllBinaryAndroidImageRotationAnimationFactory resizeCanvasForRotation)
  self)
(fn AllBinaryAndroidImageRotationAnimationFactory.new [...]
  (var self (setmetatable {} AllBinaryAndroidImageRotationAnimationFactory))
  (AllBinaryAndroidImageRotationAnimationFactory._jinit self ...)
  self)
(fn AllBinaryAndroidImageRotationAnimationFactory.getInstance [self instanceId]
  (var sprite (self.animationFactoryImageScaleUtil:createImage (self:getImage) self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
  (var canvas nil)
  (if (and self.resizeCanvasForRotation_pAllBinaryAndroidImageRotationAnimationFactory (not (pick-values 1 (: (Features.getInstance) "isDefault" (. (OpenGLFeatureFactory.getInstance) "OPENGL")))))
    (do
      (set canvas (: (ImageCopyUtil.getInstance) "createImageScale" sprite 1.44 false)))
    (do
      (set canvas sprite)))
  (var copy (: (ImageCopyUtil.getInstance) "createImage" canvas))
  (if (or (not (rawequal self.animationFactoryInitializationVisitor.dx 0)) (not (rawequal self.animationFactoryInitializationVisitor.dy 0)))
    (do
      (self.animationFactoryImageScaleUtil:processAdjust self)))
  (var dx (- (band (+ (- self.animationFactoryInitializationVisitor.dx (java_idiv (- (band (+ (- (canvas:getWidth) (sprite:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) 2)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var dy (- (band (+ (- self.animationFactoryInitializationVisitor.dy (java_idiv (- (band (+ (- (canvas:getHeight) (sprite:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000) 2)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (or (not (rawequal dx 0)) (not (rawequal dy 0)))
    (do
      (AllBinaryAdjustedAndroidImageRotationAnimation.new canvas copy (AngleInfo.getInstance self.angleIncrement_pAllBinaryAndroidImageRotationAnimationFactory) (. (AngleFactory.getInstance) "TOTAL_ANGLE") dx dy (self.animationBehaviorFactory:getOrCreateInstance)))
    (do
      (AllBinaryFlickerAndroidImageRotationAnimation.new canvas copy (AngleInfo.getInstance self.angleIncrement_pAllBinaryAndroidImageRotationAnimationFactory) (. (AngleFactory.getInstance) "TOTAL_ANGLE") (self.animationBehaviorFactory:getOrCreateInstance)))))
(do
  (java_overload AllBinaryAndroidImageRotationAnimationFactory "getInstance" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
AllBinaryAndroidImageRotationAnimationFactory

