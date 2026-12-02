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
(var AllBinaryJ2SEImageRotationAnimation {})
(tset package.loaded "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation" AllBinaryJ2SEImageRotationAnimation)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var DisposalUtil (java_lazy "org.allbinary.DisposalUtil"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var ImageCopyUtil (java_lazy "org.allbinary.media.image.ImageCopyUtil"))
(var ImageModifierUtil (java_lazy "org.allbinary.media.image.ImageModifierUtil"))
(var ImageRotationUtil (java_lazy "org.allbinary.media.image.ImageRotationUtil"))
(var ImageBaseRotationAnimation (require "org.allbinary.animation.image.ImageBaseRotationAnimation"))
(var AlphaProcessor (java_lazy "org.allbinary.animation.image.AlphaProcessor"))
(var ChangeColorProcessor (java_lazy "org.allbinary.animation.image.ChangeColorProcessor"))
(var ModifierBaseProcessor (java_lazy "org.allbinary.animation.image.ModifierBaseProcessor"))
(var ScaleBaseProcessor (java_lazy "org.allbinary.animation.image.ScaleBaseProcessor"))
(var ScaleProcessor (java_lazy "org.allbinary.animation.image.ScaleProcessor"))
(var SetColorProcessor (java_lazy "org.allbinary.animation.image.SetColorProcessor"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(fn java_super [class name count]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_20) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_20 true) (set jf_val_20 method)))
    (when (not jf_ret_20)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_20 true) (set jf_val_20 method)))
      (when (not jf_ret_20)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_20 jf_val_20
    (do
    (. class name))))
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
(set AllBinaryJ2SEImageRotationAnimation.__index AllBinaryJ2SEImageRotationAnimation)
(set AllBinaryJ2SEImageRotationAnimation.className "AllBinaryJ2SEImageRotationAnimation")
(set AllBinaryJ2SEImageRotationAnimation.javaClassName "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation")
(setmetatable AllBinaryJ2SEImageRotationAnimation {"__index" ImageBaseRotationAnimation})
(fn AllBinaryJ2SEImageRotationAnimation._init_fields [self]
  (set self.imageRotationUtil (ImageRotationUtil.getInstance))
  (set self.imageModifierUtil (ImageModifierUtil.getInstanceOrCreate))
  (if (= self.realOriginalImage nil)
    (do
      (set self.realOriginalImage nil)))
  (set self.originalImageArray (java_new_array nil 1))
  (set self.twoImages (java_new_array nil 2))
  (if (= self.imageToShow nil)
    (do
      (set self.imageToShow nil)))
  (if (= self.bufferedImageIndex nil)
    (do
      (set self.bufferedImageIndex 0)))
  (set self.lastScaleX 1.0)
  (set self.lastScaleY 1.0)
  (set self.scaleX 1.0)
  (set self.scaleY 1.0)
  (if (= self.maxScaleX nil)
    (do
      (set self.maxScaleX 0.0)))
  (if (= self.maxScaleY nil)
    (do
      (set self.maxScaleY 0.0)))
  (set self.alphaProcessor (ModifierBaseProcessor.getInstance))
  (set self.setColorProcessor (ModifierBaseProcessor.getInstance))
  (set self.changeColorProcessor (ModifierBaseProcessor.getInstance))
  (set self.scaleProcessor (ScaleProcessor.getInstance)))
(fn AllBinaryJ2SEImageRotationAnimation._jinit [self originalImage image angleInfo totalAngle animationBehavior]
  (java_super_init ImageBaseRotationAnimation self image angleInfo totalAngle animationBehavior)
  (AllBinaryJ2SEImageRotationAnimation._init_fields self)
  (set self.realOriginalImage originalImage)
  (tset self.originalImageArray 1 originalImage)
  (set self.imageToShow image)
  (tset self.twoImages 1 image)
  (tset self.twoImages 2 (: (ImageCopyUtil.getInstance) "createImageForRotation" image))
  self)
(fn AllBinaryJ2SEImageRotationAnimation.new [...]
  (var self (setmetatable {} AllBinaryJ2SEImageRotationAnimation))
  (AllBinaryJ2SEImageRotationAnimation._jinit self ...)
  self)
(fn AllBinaryJ2SEImageRotationAnimation.setBasicColorP [self basicColor]
  (var changed false)
  (if (or (rawequal (self:getBasicColorP) nil) (not (rawequal ((. (require "allbinary_java") "number_value") (self:getBasicColorP) "intValue") ((. (require "allbinary_java") "number_value") basicColor "intValue"))))
    (do
      (set changed true)))
  ((java_super ImageBaseRotationAnimation "setBasicColorP" 1) self basicColor)
  (if changed
    (do
      (set self.setColorProcessor (SetColorProcessor.getInstance))
      (self:updateImage))))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "setBasicColorP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn AllBinaryJ2SEImageRotationAnimation.changeBasicColor [self basicColor]
  (var changed false)
  (if (or (rawequal (self:getChangeBasicColor) nil) (not (rawequal ((. (require "allbinary_java") "number_value") (self:getChangeBasicColor) "intValue") ((. (require "allbinary_java") "number_value") basicColor "intValue"))))
    (do
      (set changed true)))
  ((java_super ImageBaseRotationAnimation "changeBasicColor" 1) self basicColor)
  (if changed
    (do
      (set self.changeColorProcessor (ChangeColorProcessor.getInstance))
      (self:updateImage))))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "changeBasicColor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn AllBinaryJ2SEImageRotationAnimation.setAlpha [self alpha]
  (var changed false)
  (if (not (rawequal self.alphaP alpha))
    (do
      (set changed true)))
  ((java_super ImageBaseRotationAnimation "setAlpha" 1) self alpha)
  (if changed
    (do
      (set self.alphaProcessor (AlphaProcessor.getInstance))
      (self:updateImage))))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "setAlpha" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AllBinaryJ2SEImageRotationAnimation.setScale [self scaleX scaleY]
  (set self.scaleX scaleX)
  (set self.scaleY scaleY)
  (if (or (not (rawequal self.scaleX self.lastScaleX)) (not (rawequal self.scaleY self.lastScaleY)))
    (do
      (self.scaleProcessor:update self.realOriginalImage self.originalImageArray self.twoImages self.bufferedImageIndex self.scaleX self.scaleY self.maxScaleX self.maxScaleY)
      (self:updateImage)))
  (set self.lastScaleX self.scaleX)
  (set self.lastScaleY self.scaleY))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "setScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn AllBinaryJ2SEImageRotationAnimation.setMaxScale [self maxScaleX maxScaleY]
  (set self.maxScaleX maxScaleX)
  (set self.maxScaleY maxScaleY)
  (self.scaleProcessor:update self.realOriginalImage self.originalImageArray self.twoImages self.bufferedImageIndex self.scaleX self.scaleY self.maxScaleX self.maxScaleY)
  (self:updateImage)
  (values))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "setMaxScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn AllBinaryJ2SEImageRotationAnimation.nextRotation [self]
  ((java_super ImageBaseRotationAnimation "nextRotation" 0) self)
  (self:updateImage)
  (values))
(java_overload AllBinaryJ2SEImageRotationAnimation "nextRotation" 0)
(fn AllBinaryJ2SEImageRotationAnimation.previousRotation [self]
  ((java_super ImageBaseRotationAnimation "previousRotation" 0) self)
  (self:updateImage)
  (values))
(java_overload AllBinaryJ2SEImageRotationAnimation "previousRotation" 0)
(fn AllBinaryJ2SEImageRotationAnimation.updateImage [self]
  (self.imageRotationUtil:rotateImage (. self.originalImageArray 1) (. self.twoImages (+ self.bufferedImageIndex 1)) (+ (self.angleInfo:getAngle) 90))
  (self.alphaProcessor:updateAlpha self.imageModifierUtil NullImage.NULL_IMAGE (. self.twoImages (+ self.bufferedImageIndex 1)) 0 self.alphaP)
  (self.setColorProcessor:updateColor self.imageModifierUtil NullImage.NULL_IMAGE (. self.twoImages (+ self.bufferedImageIndex 1)) 0 self.basicColor)
  (self.changeColorProcessor:updateColor self.imageModifierUtil NullImage.NULL_IMAGE (. self.twoImages (+ self.bufferedImageIndex 1)) 0 self.changeBasicColorP)
  (self:swap)
  (values))
(java_overload AllBinaryJ2SEImageRotationAnimation "updateImage" 0)
(fn AllBinaryJ2SEImageRotationAnimation.setFrame [self index]
  ((java_super ImageBaseRotationAnimation "setFrame" 1) self index)
  (self:updateImage)
  (values))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AllBinaryJ2SEImageRotationAnimation.swap [self]
  (set self.imageToShow (. self.twoImages (+ self.bufferedImageIndex 1)))
  (if (rawequal self.bufferedImageIndex 0)
    (do
      (set self.bufferedImageIndex 1))
    (do
      (set self.bufferedImageIndex 0))))
(java_overload AllBinaryJ2SEImageRotationAnimation "swap" 0)
(fn AllBinaryJ2SEImageRotationAnimation.paintXY [self graphics x y]
  (graphics:drawImage self.imageToShow x y self.anchor)
  (values))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn AllBinaryJ2SEImageRotationAnimation.close [self]
  ((java_super ImageBaseRotationAnimation "close" 0) self)
  (var disposalUtil (DisposalUtil.getInstance))
  (var size2 (or self.twoImages.n (length self.twoImages)))
  (for [index 0 (- size2 1)]
    (disposalUtil:disposeImage (. self.twoImages (+ index 1))))
  (var size (or self.originalImageArray.n (length self.originalImageArray)))
  (for [index 0 (- size 1)]
    (disposalUtil:disposeImage (. self.originalImageArray (+ index 1))))
  (disposalUtil:disposeImage self.realOriginalImage)
  (disposalUtil:disposeImage self.imageToShow)
  (values))
(java_overload AllBinaryJ2SEImageRotationAnimation "close" 0)
(fn AllBinaryJ2SEImageRotationAnimation.finalize [self]
  ((java_super ImageBaseRotationAnimation "finalize" 0) self)
  (var disposalUtil (DisposalUtil.getInstance))
  (var size2 (or self.twoImages.n (length self.twoImages)))
  (for [index 0 (- size2 1)]
    (disposalUtil:disposeImage (. self.twoImages (+ index 1))))
  (var size (or self.originalImageArray.n (length self.originalImageArray)))
  (for [index 0 (- size 1)]
    (disposalUtil:disposeImage (. self.originalImageArray (+ index 1))))
  (disposalUtil:disposeImage self.realOriginalImage)
  (disposalUtil:disposeImage self.imageToShow)
  (values))
(java_overload AllBinaryJ2SEImageRotationAnimation "finalize" 0)
AllBinaryJ2SEImageRotationAnimation

