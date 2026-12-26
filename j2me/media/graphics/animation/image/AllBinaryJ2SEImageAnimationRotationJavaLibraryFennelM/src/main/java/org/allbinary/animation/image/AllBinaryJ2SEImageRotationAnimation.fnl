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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_24 false)
      (while (and (not jf_brk_24) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_24 true)))
        (when (not jf_brk_24)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set AllBinaryJ2SEImageRotationAnimation.__index AllBinaryJ2SEImageRotationAnimation)
(set AllBinaryJ2SEImageRotationAnimation.className "AllBinaryJ2SEImageRotationAnimation")
(set AllBinaryJ2SEImageRotationAnimation.javaClassName "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation")
(setmetatable AllBinaryJ2SEImageRotationAnimation {"__index" ImageBaseRotationAnimation})
(fn AllBinaryJ2SEImageRotationAnimation._init_fields [self]
  (set self.imageRotationUtil_pAllBinaryJ2SEImageRotationAnimation (ImageRotationUtil.getInstance))
  (set self.imageModifierUtil_pAllBinaryJ2SEImageRotationAnimation (ImageModifierUtil.getInstanceOrCreate))
  (if (= self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation nil)
    (do
      (set self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation nil)))
  (set self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation (java_new_array nil 1))
  (set self.twoImages_pAllBinaryJ2SEImageRotationAnimation (java_new_array nil 2))
  (if (= self.imageToShow_pAllBinaryJ2SEImageRotationAnimation nil)
    (do
      (set self.imageToShow_pAllBinaryJ2SEImageRotationAnimation nil)))
  (if (= self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation nil)
    (do
      (set self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation 0)))
  (set self.lastScaleX_pAllBinaryJ2SEImageRotationAnimation 1.0)
  (set self.lastScaleY_pAllBinaryJ2SEImageRotationAnimation 1.0)
  (set self.scaleX_pAllBinaryJ2SEImageRotationAnimation 1.0)
  (set self.scaleY_pAllBinaryJ2SEImageRotationAnimation 1.0)
  (if (= self.maxScaleX_pAllBinaryJ2SEImageRotationAnimation nil)
    (do
      (set self.maxScaleX_pAllBinaryJ2SEImageRotationAnimation 0.0)))
  (if (= self.maxScaleY_pAllBinaryJ2SEImageRotationAnimation nil)
    (do
      (set self.maxScaleY_pAllBinaryJ2SEImageRotationAnimation 0.0)))
  (set self.alphaProcessor_pAllBinaryJ2SEImageRotationAnimation (ModifierBaseProcessor.getInstance))
  (set self.setColorProcessor_pAllBinaryJ2SEImageRotationAnimation (ModifierBaseProcessor.getInstance))
  (set self.changeColorProcessor_pAllBinaryJ2SEImageRotationAnimation (ModifierBaseProcessor.getInstance))
  (set self.scaleProcessor_pAllBinaryJ2SEImageRotationAnimation (ScaleProcessor.getInstance)))
(fn AllBinaryJ2SEImageRotationAnimation._jinit [self originalImage image angleInfo totalAngle animationBehavior]
  (java_super_init ImageBaseRotationAnimation self image angleInfo totalAngle animationBehavior)
  (AllBinaryJ2SEImageRotationAnimation._init_fields self)
  (set self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation originalImage)
  (tset self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation 1 originalImage)
  (set self.imageToShow_pAllBinaryJ2SEImageRotationAnimation image)
  (tset self.twoImages_pAllBinaryJ2SEImageRotationAnimation 1 image)
  (tset self.twoImages_pAllBinaryJ2SEImageRotationAnimation 2 (: (ImageCopyUtil.getInstance) "createImageForRotation" image))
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
      (set self.setColorProcessor_pAllBinaryJ2SEImageRotationAnimation (SetColorProcessor.getInstance))
      (self:updateImage))))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "setBasicColorP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor")))) "ClassOrInterfaceType:BasicColor"))
(fn AllBinaryJ2SEImageRotationAnimation.changeBasicColor [self basicColor]
  (var changed false)
  (if (or (rawequal (self:getChangeBasicColor) nil) (not (rawequal ((. (require "allbinary_java") "number_value") (self:getChangeBasicColor) "intValue") ((. (require "allbinary_java") "number_value") basicColor "intValue"))))
    (do
      (set changed true)))
  ((java_super ImageBaseRotationAnimation "changeBasicColor" 1) self basicColor)
  (if changed
    (do
      (set self.changeColorProcessor_pAllBinaryJ2SEImageRotationAnimation (ChangeColorProcessor.getInstance))
      (self:updateImage))))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "changeBasicColor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor")))) "ClassOrInterfaceType:BasicColor"))
(fn AllBinaryJ2SEImageRotationAnimation.setAlpha [self alpha]
  (var changed false)
  (if (not (rawequal self.alphaP alpha))
    (do
      (set changed true)))
  ((java_super ImageBaseRotationAnimation "setAlpha" 1) self alpha)
  (if changed
    (do
      (set self.alphaProcessor_pAllBinaryJ2SEImageRotationAnimation (AlphaProcessor.getInstance))
      (self:updateImage))))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "setAlpha" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn AllBinaryJ2SEImageRotationAnimation.setScale [self scaleX scaleY]
  (var scaleX scaleX)
  (var scaleY scaleY)
  (set scaleX (+ scaleX 0.0))
  (set scaleY (+ scaleY 0.0))
  (set self.scaleX_pAllBinaryJ2SEImageRotationAnimation scaleX)
  (set self.scaleY_pAllBinaryJ2SEImageRotationAnimation scaleY)
  (if (or (not (rawequal self.scaleX_pAllBinaryJ2SEImageRotationAnimation self.lastScaleX_pAllBinaryJ2SEImageRotationAnimation)) (not (rawequal self.scaleY_pAllBinaryJ2SEImageRotationAnimation self.lastScaleY_pAllBinaryJ2SEImageRotationAnimation)))
    (do
      (self.scaleProcessor_pAllBinaryJ2SEImageRotationAnimation:update self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation self.twoImages_pAllBinaryJ2SEImageRotationAnimation self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation self.scaleX_pAllBinaryJ2SEImageRotationAnimation self.scaleY_pAllBinaryJ2SEImageRotationAnimation self.maxScaleX_pAllBinaryJ2SEImageRotationAnimation self.maxScaleY_pAllBinaryJ2SEImageRotationAnimation)
      (self:updateImage)))
  (set self.lastScaleX_pAllBinaryJ2SEImageRotationAnimation self.scaleX_pAllBinaryJ2SEImageRotationAnimation)
  (set self.lastScaleY_pAllBinaryJ2SEImageRotationAnimation self.scaleY_pAllBinaryJ2SEImageRotationAnimation))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "setScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "FLOAT:,FLOAT:"))
(fn AllBinaryJ2SEImageRotationAnimation.setMaxScale [self maxScaleX maxScaleY]
  (var maxScaleX maxScaleX)
  (var maxScaleY maxScaleY)
  (set maxScaleX (+ maxScaleX 0.0))
  (set maxScaleY (+ maxScaleY 0.0))
  (set self.maxScaleX_pAllBinaryJ2SEImageRotationAnimation maxScaleX)
  (set self.maxScaleY_pAllBinaryJ2SEImageRotationAnimation maxScaleY)
  (self.scaleProcessor_pAllBinaryJ2SEImageRotationAnimation:update self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation self.twoImages_pAllBinaryJ2SEImageRotationAnimation self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation self.scaleX_pAllBinaryJ2SEImageRotationAnimation self.scaleY_pAllBinaryJ2SEImageRotationAnimation self.maxScaleX_pAllBinaryJ2SEImageRotationAnimation self.maxScaleY_pAllBinaryJ2SEImageRotationAnimation)
  (self:updateImage)
  (values))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "setMaxScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "FLOAT:,FLOAT:"))
(fn AllBinaryJ2SEImageRotationAnimation.nextRotation [self]
  ((java_super ImageBaseRotationAnimation "nextRotation" 0) self)
  (self:updateImage)
  (values))
(java_overload AllBinaryJ2SEImageRotationAnimation "nextRotation" 0 nil "")
(fn AllBinaryJ2SEImageRotationAnimation.previousRotation [self]
  ((java_super ImageBaseRotationAnimation "previousRotation" 0) self)
  (self:updateImage)
  (values))
(java_overload AllBinaryJ2SEImageRotationAnimation "previousRotation" 0 nil "")
(fn AllBinaryJ2SEImageRotationAnimation.updateImage [self]
  (self.imageRotationUtil_pAllBinaryJ2SEImageRotationAnimation:rotateImage (. self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation 1) (. self.twoImages_pAllBinaryJ2SEImageRotationAnimation (+ self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation 1)) (+ (self.angleInfo:getAngle) 90))
  (self.alphaProcessor_pAllBinaryJ2SEImageRotationAnimation:updateAlpha self.imageModifierUtil_pAllBinaryJ2SEImageRotationAnimation NullImage.NULL_IMAGE (. self.twoImages_pAllBinaryJ2SEImageRotationAnimation (+ self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation 1)) 0 self.alphaP)
  (self.setColorProcessor_pAllBinaryJ2SEImageRotationAnimation:updateColor self.imageModifierUtil_pAllBinaryJ2SEImageRotationAnimation NullImage.NULL_IMAGE (. self.twoImages_pAllBinaryJ2SEImageRotationAnimation (+ self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation 1)) 0 self.basicColor)
  (self.changeColorProcessor_pAllBinaryJ2SEImageRotationAnimation:updateColor self.imageModifierUtil_pAllBinaryJ2SEImageRotationAnimation NullImage.NULL_IMAGE (. self.twoImages_pAllBinaryJ2SEImageRotationAnimation (+ self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation 1)) 0 self.changeBasicColorP)
  (self:swap)
  (values))
(java_overload AllBinaryJ2SEImageRotationAnimation "updateImage" 0 nil "")
(fn AllBinaryJ2SEImageRotationAnimation.setFrame [self index]
  ((java_super ImageBaseRotationAnimation "setFrame" 1) self index)
  (self:updateImage)
  (values))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn AllBinaryJ2SEImageRotationAnimation.swap [self]
  (set self.imageToShow_pAllBinaryJ2SEImageRotationAnimation (. self.twoImages_pAllBinaryJ2SEImageRotationAnimation (+ self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation 1)))
  (if (rawequal self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation 0)
    (do
      (set self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation 1))
    (do
      (set self.bufferedImageIndex_pAllBinaryJ2SEImageRotationAnimation 0))))
(java_overload AllBinaryJ2SEImageRotationAnimation "swap" 0 nil "")
(fn AllBinaryJ2SEImageRotationAnimation.paintXY [self graphics x y]
  (graphics:drawImage self.imageToShow_pAllBinaryJ2SEImageRotationAnimation x y self.anchor)
  (values))
(do
  (java_overload AllBinaryJ2SEImageRotationAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:"))
(fn AllBinaryJ2SEImageRotationAnimation.close [self]
  ((java_super ImageBaseRotationAnimation "close" 0) self)
  (var disposalUtil (DisposalUtil.getInstance))
  (var size2 (or self.twoImages_pAllBinaryJ2SEImageRotationAnimation.n (length self.twoImages_pAllBinaryJ2SEImageRotationAnimation)))
  (for [index 0 (- size2 1)]
    (disposalUtil:disposeImage (. self.twoImages_pAllBinaryJ2SEImageRotationAnimation (+ index 1))))
  (var size (or self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation.n (length self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation)))
  (for [index 0 (- size 1)]
    (disposalUtil:disposeImage (. self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation (+ index 1))))
  (disposalUtil:disposeImage self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation)
  (disposalUtil:disposeImage self.imageToShow_pAllBinaryJ2SEImageRotationAnimation)
  (values))
(java_overload AllBinaryJ2SEImageRotationAnimation "close" 0 nil "")
(fn AllBinaryJ2SEImageRotationAnimation.finalize [self]
  ((java_super ImageBaseRotationAnimation "finalize" 0) self)
  (var disposalUtil (DisposalUtil.getInstance))
  (var size2 (or self.twoImages_pAllBinaryJ2SEImageRotationAnimation.n (length self.twoImages_pAllBinaryJ2SEImageRotationAnimation)))
  (for [index 0 (- size2 1)]
    (disposalUtil:disposeImage (. self.twoImages_pAllBinaryJ2SEImageRotationAnimation (+ index 1))))
  (var size (or self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation.n (length self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation)))
  (for [index 0 (- size 1)]
    (disposalUtil:disposeImage (. self.originalImageArray_pAllBinaryJ2SEImageRotationAnimation (+ index 1))))
  (disposalUtil:disposeImage self.realOriginalImage_pAllBinaryJ2SEImageRotationAnimation)
  (disposalUtil:disposeImage self.imageToShow_pAllBinaryJ2SEImageRotationAnimation)
  (values))
(java_overload AllBinaryJ2SEImageRotationAnimation "finalize" 0 nil "")
AllBinaryJ2SEImageRotationAnimation

