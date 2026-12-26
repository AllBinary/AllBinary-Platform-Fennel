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
;; package org.allbinary.animation.image
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var LazyImageRotationAnimation {})
(tset package.loaded "org.allbinary.animation.image.LazyImageRotationAnimation" LazyImageRotationAnimation)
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
(var GL (java_lazy "javax.microedition.khronos.opengles.GL"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var NullRotationAnimationFactory (java_lazy "org.allbinary.animation.NullRotationAnimationFactory"))
(var RotationAnimation (require "org.allbinary.animation.RotationAnimation"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var ImageCacheFactory (java_lazy "org.allbinary.image.ImageCacheFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var CircularIndexUtil (java_lazy "org.allbinary.util.CircularIndexUtil"))
(var BaseImageAnimationFactory (java_lazy "org.allbinary.animation.image.BaseImageAnimationFactory"))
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
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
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
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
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
(set LazyImageRotationAnimation.__index LazyImageRotationAnimation)
(set LazyImageRotationAnimation.className "LazyImageRotationAnimation")
(set LazyImageRotationAnimation.javaClassName "org.allbinary.animation.image.LazyImageRotationAnimation")
(setmetatable LazyImageRotationAnimation {"__index" RotationAnimation})
(fn LazyImageRotationAnimation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.layoutIndex nil)
    (do
      (set self.layoutIndex 0)))
  (if (= self.instanceId nil)
    (do
      (set self.instanceId 0)))
  (if (= self.animationInterfaceFactoryInterface nil)
    (do
      (set self.animationInterfaceFactoryInterface nil)))
  (if (= self.NULL_INDEX_ANIMATION_pLazyImageRotationAnimation nil)
    (do
      (set self.NULL_INDEX_ANIMATION_pLazyImageRotationAnimation nil)))
  (if (= self.animation_pLazyImageRotationAnimation nil)
    (do
      (set self.animation_pLazyImageRotationAnimation nil)))
  (set self.scaleProperties ScaleProperties.instance_f))
(fn LazyImageRotationAnimation._jinit [self layoutIndex instanceId scaleProperties animationInterfaceFactoryInterface animationBehavior]
  (java_super_init RotationAnimation self (AngleInfo.getInstance (. (AngleFactory.getInstance) "QUARTER_TOTAL_ANGLE")) (CircularIndexUtil.createInstance 4) animationBehavior)
  (LazyImageRotationAnimation._init_fields self)
  (set self.layoutIndex layoutIndex)
  (set self.instanceId instanceId)
  (set self.animationInterfaceFactoryInterface animationInterfaceFactoryInterface)
  (var imageCache (ImageCacheFactory.getInstance))
  (imageCache:add self)
  (set self.scaleProperties scaleProperties)
  (set self.NULL_INDEX_ANIMATION_pLazyImageRotationAnimation (: (NullRotationAnimationFactory.getFactoryInstance) "getInstance" 0))
  (var ActualRotationAnimation {})
  (set ActualRotationAnimation.__index ActualRotationAnimation)
  (set ActualRotationAnimation.className "ActualRotationAnimation")
  (set ActualRotationAnimation.javaClassName "org.allbinary.animation.image.LazyImageRotationAnimation$ActualRotationAnimation")
  (setmetatable ActualRotationAnimation {"__index" RotationAnimation})
  (fn ActualRotationAnimation._init_fields [self]
    (if (= self.lazyImageRotationAnimation_pActualRotationAnimation nil)
      (do
        (set self.lazyImageRotationAnimation_pActualRotationAnimation nil)))
    (if (= self.index_pActualRotationAnimation nil)
      (do
        (set self.index_pActualRotationAnimation 0))))
  (fn ActualRotationAnimation._jinit [self lazyImageRotationAnimation]
    (java_super_init RotationAnimation self (AngleInfo.getInstance (. (AngleFactory.getInstance) "QUARTER_TOTAL_ANGLE")) (CircularIndexUtil.createInstance 4) animationBehavior)
    (ActualRotationAnimation._init_fields self)
    (set self.lazyImageRotationAnimation_pActualRotationAnimation lazyImageRotationAnimation)
    self)
  (fn ActualRotationAnimation.new [...]
    (var self (setmetatable {} ActualRotationAnimation))
    (ActualRotationAnimation._jinit self ...)
    self)
  (fn ActualRotationAnimation.newEnclosed [outer ...]
    (var self (setmetatable {"__javaOuter" outer} ActualRotationAnimation))
    (ActualRotationAnimation._jinit self ...)
    self)
  (fn ActualRotationAnimation.setFrame [self index]
    (set self.index_pActualRotationAnimation index))
  (java_overload ActualRotationAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:")
  (fn ActualRotationAnimation.getFrame [self]
    self.index_pActualRotationAnimation)
  (java_overload ActualRotationAnimation "getFrame" 0 nil "")
  (fn ActualRotationAnimation.paintXY [self graphics x y]
    (var (try_ok try_error try_value) (pcall (fn []
      (: (ImageCacheFactory.getInstance) "insertFirst" self.__javaOuter)
      (set self.lazyImageRotationAnimation_pActualRotationAnimation.animation_pLazyImageRotationAnimation self.lazyImageRotationAnimation_pActualRotationAnimation.NULL_INDEX_ANIMATION_pLazyImageRotationAnimation))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (var logUtil (LogUtil.getInstance))
            (logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))))
    (if (not try_ok)
      (do
        (error try_error 0))))
  (java_overload ActualRotationAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:")
  (fn ActualRotationAnimation.paintThreedXYZ [self graphics x y z]
    (var (try_ok try_error try_value) (pcall (fn []
      (: (ImageCacheFactory.getInstance) "insertFirst" self.__javaOuter)
      (set self.lazyImageRotationAnimation_pActualRotationAnimation.animation_pLazyImageRotationAnimation self.lazyImageRotationAnimation_pActualRotationAnimation.NULL_INDEX_ANIMATION_pLazyImageRotationAnimation))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (var logUtil (LogUtil.getInstance))
            (logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))))
    (if (not try_ok)
      (do
        (error try_error 0))))
  (java_overload ActualRotationAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:,INT:")
  (set self.animation_pLazyImageRotationAnimation (ActualRotationAnimation.newEnclosed self self))
  self)
(fn LazyImageRotationAnimation.new [...]
  (var self (setmetatable {} LazyImageRotationAnimation))
  (LazyImageRotationAnimation._jinit self ...)
  self)
(fn LazyImageRotationAnimation.setRealAnimation [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var animation self.animation_pLazyImageRotationAnimation)
      (self.animationInterfaceFactoryInterface:setInitialScale self.scaleProperties)
      (var loaded (self.animationInterfaceFactoryInterface:getInstance self.instanceId))
      (var frame (animation:getFrame))
      (var size (loaded:getSize))
      (if (and (> size 0) (>= frame size))
        (do
          (loaded:setFrame (java_irem frame size))
          (loaded:setDx (animation:getDx))
          (loaded:setDy (animation:getDy)))
        (do
          (loaded:setState animation)))
      (set self.animation_pLazyImageRotationAnimation loaded))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self LazyImageRotationAnimation.SET_REAL_ANIMATION e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload LazyImageRotationAnimation "setRealAnimation" 0 nil "")
(fn LazyImageRotationAnimation.setScale [self scaleX scaleY]
  (var scaleX scaleX)
  (var scaleY scaleY)
  (set scaleX (+ scaleX 0.0))
  (set scaleY (+ scaleY 0.0))
  (self.animation_pLazyImageRotationAnimation:setScale scaleX scaleY)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "FLOAT:,FLOAT:"))
(fn LazyImageRotationAnimation.getAnimationBehavior [self]
  (self.animation_pLazyImageRotationAnimation:getAnimationBehavior))
(java_overload LazyImageRotationAnimation "getAnimationBehavior" 0 nil "")
(tset LazyImageRotationAnimation "set" (fn [self gl]
  (: self.animation_pLazyImageRotationAnimation "set" gl)
  (values)))
(do
  (java_overload LazyImageRotationAnimation "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL")))) "ClassOrInterfaceType:GL"))
(fn LazyImageRotationAnimation.setAlpha [self alpha]
  (self.animation_pLazyImageRotationAnimation:setAlpha alpha)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setAlpha" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn LazyImageRotationAnimation.setDx [self dx]
  (self.animation_pLazyImageRotationAnimation:setDx dx)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setDx" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn LazyImageRotationAnimation.setDy [self dy]
  (self.animation_pLazyImageRotationAnimation:setDy dy)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setDy" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn LazyImageRotationAnimation.setMaxScale [self maxScaleX maxScaleY]
  (var maxScaleX maxScaleX)
  (var maxScaleY maxScaleY)
  (set maxScaleX (+ maxScaleX 0.0))
  (set maxScaleY (+ maxScaleY 0.0))
  (self.animation_pLazyImageRotationAnimation:setMaxScale maxScaleX maxScaleY)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setMaxScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "FLOAT:,FLOAT:"))
(fn LazyImageRotationAnimation.nextRotation [self]
  (var rotationAnimation self.animation_pLazyImageRotationAnimation)
  (rotationAnimation:nextRotation)
  (values))
(java_overload LazyImageRotationAnimation "nextRotation" 0 nil "")
(fn LazyImageRotationAnimation.previousRotation [self]
  (var rotationAnimation self.animation_pLazyImageRotationAnimation)
  (rotationAnimation:previousRotation)
  (values))
(java_overload LazyImageRotationAnimation "previousRotation" 0 nil "")
(fn LazyImageRotationAnimation.nextRotationX [self]
  (var rotationAnimation self.animation_pLazyImageRotationAnimation)
  (rotationAnimation:nextRotationX)
  (values))
(java_overload LazyImageRotationAnimation "nextRotationX" 0 nil "")
(fn LazyImageRotationAnimation.previousRotationX [self]
  (var rotationAnimation self.animation_pLazyImageRotationAnimation)
  (rotationAnimation:previousRotationX)
  (values))
(java_overload LazyImageRotationAnimation "previousRotationX" 0 nil "")
(fn LazyImageRotationAnimation.nextRotationZ [self]
  (var rotationAnimation self.animation_pLazyImageRotationAnimation)
  (rotationAnimation:nextRotationZ)
  (values))
(java_overload LazyImageRotationAnimation "nextRotationZ" 0 nil "")
(fn LazyImageRotationAnimation.previousRotationZ [self]
  (var rotationAnimation self.animation_pLazyImageRotationAnimation)
  (rotationAnimation:previousRotationZ)
  (values))
(java_overload LazyImageRotationAnimation "previousRotationZ" 0 nil "")
(fn LazyImageRotationAnimation.changeBasicColor [self basicColor]
  (self.animation_pLazyImageRotationAnimation:changeBasicColor basicColor)
  (values))
(do
  (java_overload LazyImageRotationAnimation "changeBasicColor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor")))) "ClassOrInterfaceType:BasicColor"))
(fn LazyImageRotationAnimation.getBasicColorP [self]
  (self.animation_pLazyImageRotationAnimation:getBasicColorP))
(java_overload LazyImageRotationAnimation "getBasicColorP" 0 nil "")
(fn LazyImageRotationAnimation.getChangeBasicColor [self]
  (self.animation_pLazyImageRotationAnimation:getChangeBasicColor))
(java_overload LazyImageRotationAnimation "getChangeBasicColor" 0 nil "")
(fn LazyImageRotationAnimation.getChangeColor [self]
  (self.animation_pLazyImageRotationAnimation:getChangeColor))
(java_overload LazyImageRotationAnimation "getChangeColor" 0 nil "")
(fn LazyImageRotationAnimation.getColor [self]
  (self.animation_pLazyImageRotationAnimation:getColor))
(java_overload LazyImageRotationAnimation "getColor" 0 nil "")
(fn LazyImageRotationAnimation.getDx [self]
  (self.animation_pLazyImageRotationAnimation:getDx))
(java_overload LazyImageRotationAnimation "getDx" 0 nil "")
(fn LazyImageRotationAnimation.getDy [self]
  (self.animation_pLazyImageRotationAnimation:getDy))
(java_overload LazyImageRotationAnimation "getDy" 0 nil "")
(fn LazyImageRotationAnimation.isThreed [self]
  (self.animation_pLazyImageRotationAnimation:isThreed))
(java_overload LazyImageRotationAnimation "isThreed" 0 nil "")
(fn LazyImageRotationAnimation.nextFrame [self]
  (self.animation_pLazyImageRotationAnimation:nextFrame)
  (values))
(java_overload LazyImageRotationAnimation "nextFrame" 0 nil "")
(fn LazyImageRotationAnimation.reset [self]
  (self.animation_pLazyImageRotationAnimation:reset)
  (values))
(java_overload LazyImageRotationAnimation "reset" 0 nil "")
(fn LazyImageRotationAnimation.setFrame [self index]
  (self.animation_pLazyImageRotationAnimation:setFrame index)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn LazyImageRotationAnimation.getFrame [self]
  (self.animation_pLazyImageRotationAnimation:getFrame))
(java_overload LazyImageRotationAnimation "getFrame" 0 nil "")
(fn LazyImageRotationAnimation.getAnimationSize [self]
  (self.animation_pLazyImageRotationAnimation:getAnimationSize))
(java_overload LazyImageRotationAnimation "getAnimationSize" 0 nil "")
(fn LazyImageRotationAnimation.getSize [self]
  (self.animation_pLazyImageRotationAnimation:getSize))
(java_overload LazyImageRotationAnimation "getSize" 0 nil "")
(fn LazyImageRotationAnimation.previousFrame [self]
  (self.animation_pLazyImageRotationAnimation:previousFrame)
  (values))
(java_overload LazyImageRotationAnimation "previousFrame" 0 nil "")
(fn LazyImageRotationAnimation.isLastFrame [self]
  (self.animation_pLazyImageRotationAnimation:isLastFrame))
(java_overload LazyImageRotationAnimation "isLastFrame" 0 nil "")
(fn LazyImageRotationAnimation.setSequence [self sequence_jf]
  (self.animation_pLazyImageRotationAnimation:setSequence sequence_jf)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer")))))) "ArrayType:[INT:"))
(fn LazyImageRotationAnimation.getSequence [self]
  (self.animation_pLazyImageRotationAnimation:getSequence))
(java_overload LazyImageRotationAnimation "getSequence" 0 nil "")
(fn LazyImageRotationAnimation.getWidth [self]
  (self.animation_pLazyImageRotationAnimation:getWidth))
(java_overload LazyImageRotationAnimation "getWidth" 0 nil "")
(fn LazyImageRotationAnimation.paintXY [self graphics x y]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.animation_pLazyImageRotationAnimation:paintXY graphics x y)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload LazyImageRotationAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:"))
(fn LazyImageRotationAnimation.paintThreedXYZ [self graphics x y z]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.animation_pLazyImageRotationAnimation:paintThreedXYZ graphics x y z)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload LazyImageRotationAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:,INT:"))
(fn LazyImageRotationAnimation.toString [self]
  (var commonSeps (CommonSeps.getInstance))
  (var image (self.animationInterfaceFactoryInterface:getImage))
  ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (: (StringMaker.new) "append" (tostring RotationAnimation)) "append" commonSeps.SPACE) "append" (image:getName)) "append" commonSeps.SPACE) "appendint" (image:getWidth)) "append" commonSeps.SPACE) "appendint" (image:getHeight))))
(java_overload LazyImageRotationAnimation "toString" 0 nil "")
(do
  (set LazyImageRotationAnimation.__tostring (fn [self]
      (self:toString))))
(set LazyImageRotationAnimation.SET_REAL_ANIMATION "setRealAnimation")
LazyImageRotationAnimation

