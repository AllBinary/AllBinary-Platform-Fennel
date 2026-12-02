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
(var OneRowSpriteIndexedAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory" OneRowSpriteIndexedAnimationFactory)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var BaseImageAnimationFactory (require "org.allbinary.animation.image.BaseImageAnimationFactory"))
(var BasicColorUtil (java_lazy "org.allbinary.graphics.color.BasicColorUtil"))
(var AnimationFactorySpriteScaleUtil (java_lazy "org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
(var AdjustedSpriteIndexedAnimation (java_lazy "org.allbinary.animation.image.sprite.AdjustedSpriteIndexedAnimation"))
(var SpriteIndexedAnimation (java_lazy "org.allbinary.animation.image.sprite.SpriteIndexedAnimation"))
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
(set OneRowSpriteIndexedAnimationFactory.__index OneRowSpriteIndexedAnimationFactory)
(set OneRowSpriteIndexedAnimationFactory.className "OneRowSpriteIndexedAnimationFactory")
(set OneRowSpriteIndexedAnimationFactory.javaClassName "org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory")
(setmetatable OneRowSpriteIndexedAnimationFactory {"__index" BaseImageAnimationFactory})
(fn OneRowSpriteIndexedAnimationFactory._init_fields [self]
  (set self.animationFactorySpriteScaleUtil (AnimationFactorySpriteScaleUtil.getInstance)))
(fn OneRowSpriteIndexedAnimationFactory.createFactoryDX [image dx animationBehaviorFactory]
  (var oneRowSpriteIndexedAnimationFactory (OneRowSpriteIndexedAnimationFactory.new image (PrimitiveIntUtil.getArrayInstance) (image:getHeight) (image:getHeight) 0 0 animationBehaviorFactory))
  (oneRowSpriteIndexedAnimationFactory:initW dx)
  oneRowSpriteIndexedAnimationFactory)
(fn OneRowSpriteIndexedAnimationFactory.createFactoryDXY [image dx dy animationBehaviorFactory]
  (var oneRowSpriteIndexedAnimationFactory (OneRowSpriteIndexedAnimationFactory.new image (PrimitiveIntUtil.getArrayInstance) (image:getHeight) (image:getHeight) 0 0 animationBehaviorFactory))
  (oneRowSpriteIndexedAnimationFactory:init dx dy)
  oneRowSpriteIndexedAnimationFactory)
(fn OneRowSpriteIndexedAnimationFactory.createFactoryWH [image width height animationBehaviorFactory]
  (OneRowSpriteIndexedAnimationFactory.new image (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory))
(fn OneRowSpriteIndexedAnimationFactory.createFactory [image animationBehaviorFactory]
  (OneRowSpriteIndexedAnimationFactory.new image (PrimitiveIntUtil.getArrayInstance) (image:getHeight) (image:getHeight) 0 0 animationBehaviorFactory))
(fn OneRowSpriteIndexedAnimationFactory._jinit [self image sequenceArray width height dx dy animationBehaviorFactory]
  (java_super_init BaseImageAnimationFactory self image sequenceArray width height dx dy animationBehaviorFactory)
  (OneRowSpriteIndexedAnimationFactory._init_fields self)
  self)
(fn OneRowSpriteIndexedAnimationFactory.new [...]
  (var self (setmetatable {} OneRowSpriteIndexedAnimationFactory))
  (OneRowSpriteIndexedAnimationFactory._jinit self ...)
  self)
(fn OneRowSpriteIndexedAnimationFactory.init [self dx dy]
  (set self.animationFactoryInitializationVisitor.dx dx)
  (set self.animationFactoryInitializationVisitor.dy dy))
(do
  (java_overload OneRowSpriteIndexedAnimationFactory "init" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn OneRowSpriteIndexedAnimationFactory.initW [self dx]
  (self:init dx 0)
  (set self.animationFactoryInitializationVisitor.dx (+ self.animationFactoryInitializationVisitor.dx (- (// self.animationFactoryInitializationVisitor.width (lshift 1 2))))))
(do
  (java_overload OneRowSpriteIndexedAnimationFactory "initW" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn OneRowSpriteIndexedAnimationFactory.getInstance [self instanceId]
  (var sprite (self.animationFactorySpriteScaleUtil:createImage (self:getImage) self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
  (if (or (not (rawequal self.animationFactoryInitializationVisitor.dx 0)) (not (rawequal self.animationFactoryInitializationVisitor.dy 0)))
    (do
      (AdjustedSpriteIndexedAnimation.new sprite (self:getImage) (. (BasicColorUtil.getInstance) "ZERO_ARRAY") self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory:getOrCreateInstance)))
    (do
      (SpriteIndexedAnimation.new sprite (self:getImage) (. (BasicColorUtil.getInstance) "ZERO_ARRAY") (self.animationBehaviorFactory:getOrCreateInstance)))))
(do
  (java_overload OneRowSpriteIndexedAnimationFactory "getInstance" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
OneRowSpriteIndexedAnimationFactory

