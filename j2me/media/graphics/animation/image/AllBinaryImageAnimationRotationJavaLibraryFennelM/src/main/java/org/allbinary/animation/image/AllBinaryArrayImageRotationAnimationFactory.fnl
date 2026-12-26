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
(var AllBinaryArrayImageRotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.AllBinaryArrayImageRotationAnimationFactory" AllBinaryArrayImageRotationAnimationFactory)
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
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var ImageToRotationImageArrayUtil (java_lazy "org.allbinary.media.image.ImageToRotationImageArrayUtil"))
(var BaseImageAnimationFactory (require "org.allbinary.animation.image.BaseImageAnimationFactory"))
(var AdjustedImageArrayRotationAnimation (java_lazy "org.allbinary.animation.image.AdjustedImageArrayRotationAnimation"))
(var ImageArrayRotationAnimation (java_lazy "org.allbinary.animation.image.ImageArrayRotationAnimation"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
(set AllBinaryArrayImageRotationAnimationFactory.__index AllBinaryArrayImageRotationAnimationFactory)
(set AllBinaryArrayImageRotationAnimationFactory.className "AllBinaryArrayImageRotationAnimationFactory")
(set AllBinaryArrayImageRotationAnimationFactory.javaClassName "org.allbinary.animation.image.AllBinaryArrayImageRotationAnimationFactory")
(setmetatable AllBinaryArrayImageRotationAnimationFactory {"__index" BaseImageAnimationFactory})
(fn AllBinaryArrayImageRotationAnimationFactory._init_fields [self]
  (set self.imageArray_pAllBinaryArrayImageRotationAnimationFactory NullImage.NULL_IMAGE_ARRAY)
  (if (= self.angleIncrement_pAllBinaryArrayImageRotationAnimationFactory nil)
    (do
      (set self.angleIncrement_pAllBinaryArrayImageRotationAnimationFactory 0))))
(fn AllBinaryArrayImageRotationAnimationFactory.createFactory [image dx dy]
  (var arrayImageRotationAnimationFactory (AllBinaryArrayImageRotationAnimationFactory.new image (image:getWidth) (image:getHeight) (java_idiv (. (AngleFactory.getInstance) "TOTAL_ANGLE") (: (GameConfigurationCentral.getInstance) "getGameControlFidelity")) (AnimationBehaviorFactory.getInstance)))
  (arrayImageRotationAnimationFactory:initDXY dx dy)
  arrayImageRotationAnimationFactory)
(fn AllBinaryArrayImageRotationAnimationFactory.createFactoryA [image dx dy angleIncrement]
  (var arrayImageRotationAnimationFactory (AllBinaryArrayImageRotationAnimationFactory.new image (image:getWidth) (image:getHeight) angleIncrement (AnimationBehaviorFactory.getInstance)))
  (arrayImageRotationAnimationFactory:initDXY dx dy)
  arrayImageRotationAnimationFactory)
(fn AllBinaryArrayImageRotationAnimationFactory._jinit [self image width height angleIncrement animationBehaviorFactory]
  (java_super_init BaseImageAnimationFactory self image (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory)
  (AllBinaryArrayImageRotationAnimationFactory._init_fields self)
  (set self.angleIncrement_pAllBinaryArrayImageRotationAnimationFactory angleIncrement)
  (self:init)
  self)
(fn AllBinaryArrayImageRotationAnimationFactory.new [...]
  (var self (setmetatable {} AllBinaryArrayImageRotationAnimationFactory))
  (AllBinaryArrayImageRotationAnimationFactory._jinit self ...)
  self)
(fn AllBinaryArrayImageRotationAnimationFactory.init [self]
  (self:setImageArray (: (ImageToRotationImageArrayUtil.getInstance) "generate" (self:getImage) (self:getAngleIncrement) (. (AngleFactory.getInstance) "TOTAL_ANGLE")))
  (values))
(java_overload AllBinaryArrayImageRotationAnimationFactory "init" 0 nil "")
(fn AllBinaryArrayImageRotationAnimationFactory.initDXY [self dx dy]
  (set self.animationFactoryInitializationVisitor.dx dx)
  (set self.animationFactoryInitializationVisitor.dy dy)
  (set self.animationFactoryInitializationVisitor.originalDx dx)
  (set self.animationFactoryInitializationVisitor.originalDy dy))
(do
  (java_overload AllBinaryArrayImageRotationAnimationFactory "initDXY" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn AllBinaryArrayImageRotationAnimationFactory.getInstance [self instanceId]
  (var scaledImageArray (java_new_array nil (or self.imageArray_pAllBinaryArrayImageRotationAnimationFactory.n (length self.imageArray_pAllBinaryArrayImageRotationAnimationFactory))))
  (var size (or scaledImageArray.n (length scaledImageArray)))
  (var image (self:getImage))
  (for [index 0 (- size 1)]
    (tset scaledImageArray (+ index 1) (self.animationFactoryImageScaleUtil:createImage image (image:getWidth) (image:getHeight) self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight)))
  (if (or (not (rawequal self.animationFactoryInitializationVisitor.dx 0)) (not (rawequal self.animationFactoryInitializationVisitor.dy 0)))
    (do
      (self.animationFactoryImageScaleUtil:processAdjust self)
      (AdjustedImageArrayRotationAnimation.new scaledImageArray (AngleInfo.getInstance (- (band (+ (pick-values 1 (self:getAngleIncrement)) 0x8000) 0xFFFF) 0x8000)) (. (AngleFactory.getInstance) "TOTAL_ANGLE") self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory:getOrCreateInstance)))
    (do
      (ImageArrayRotationAnimation.new scaledImageArray (AngleInfo.getInstance (- (band (+ (pick-values 1 (self:getAngleIncrement)) 0x8000) 0xFFFF) 0x8000)) (. (AngleFactory.getInstance) "TOTAL_ANGLE") (self.animationBehaviorFactory:getOrCreateInstance)))))
(do
  (java_overload AllBinaryArrayImageRotationAnimationFactory "getInstance" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn AllBinaryArrayImageRotationAnimationFactory.setImageArray [self imageArray]
  (set self.imageArray_pAllBinaryArrayImageRotationAnimationFactory imageArray))
(do
  (java_overload AllBinaryArrayImageRotationAnimationFactory "setImageArray" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))) "ArrayType:[ClassOrInterfaceType:Image"))
(fn AllBinaryArrayImageRotationAnimationFactory.getAngleIncrement [self]
  self.angleIncrement_pAllBinaryArrayImageRotationAnimationFactory)
(java_overload AllBinaryArrayImageRotationAnimationFactory "getAngleIncrement" 0 nil "")
AllBinaryArrayImageRotationAnimationFactory

