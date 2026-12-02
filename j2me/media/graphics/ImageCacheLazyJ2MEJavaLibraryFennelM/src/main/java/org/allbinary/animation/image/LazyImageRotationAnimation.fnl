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
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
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
  (if (= self.NULL_INDEX_ANIMATION nil)
    (do
      (set self.NULL_INDEX_ANIMATION nil)))
  (if (= self.animation nil)
    (do
      (set self.animation nil)))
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
  (set self.NULL_INDEX_ANIMATION (: (NullRotationAnimationFactory.getFactoryInstance) "getInstance" 0))
  (var ActualRotationAnimation {})
  (set ActualRotationAnimation.__index ActualRotationAnimation)
  (set ActualRotationAnimation.className "ActualRotationAnimation")
  (set ActualRotationAnimation.javaClassName "org.allbinary.animation.image.LazyImageRotationAnimation$ActualRotationAnimation")
  (setmetatable ActualRotationAnimation {"__index" RotationAnimation})
  (fn ActualRotationAnimation._init_fields [self]
    (if (= self.lazyImageRotationAnimation nil)
      (do
        (set self.lazyImageRotationAnimation nil)))
    (if (= self.index nil)
      (do
        (set self.index 0))))
  (fn ActualRotationAnimation._jinit [self lazyImageRotationAnimation]
    (java_super_init RotationAnimation self (AngleInfo.getInstance (. (AngleFactory.getInstance) "QUARTER_TOTAL_ANGLE")) (CircularIndexUtil.createInstance 4) self.animationBehavior)
    (ActualRotationAnimation._init_fields self)
    (set self.lazyImageRotationAnimation lazyImageRotationAnimation)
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
    (set self.index index))
  (java_overload ActualRotationAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))))
  (fn ActualRotationAnimation.getFrame [self]
    self.index)
  (java_overload ActualRotationAnimation "getFrame" 0)
  (fn ActualRotationAnimation.paintXY [self graphics x y]
    (var (try_ok try_error try_value) (pcall (fn []
      (: (ImageCacheFactory.getInstance) "insertFirst" self)
      (set self.lazyImageRotationAnimation.animation self.lazyImageRotationAnimation.NULL_INDEX_ANIMATION))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (var logUtil (LogUtil.getInstance))
        (logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))))
  (java_overload ActualRotationAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number"))))
  (fn ActualRotationAnimation.paintThreedXYZ [self graphics x y z]
    (var (try_ok try_error try_value) (pcall (fn []
      (: (ImageCacheFactory.getInstance) "insertFirst" self)
      (set self.lazyImageRotationAnimation.animation self.lazyImageRotationAnimation.NULL_INDEX_ANIMATION))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (var logUtil (LogUtil.getInstance))
        (logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))))
  (java_overload ActualRotationAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))))
  (set self.animation (ActualRotationAnimation.newEnclosed self self))
  self)
(fn LazyImageRotationAnimation.new [...]
  (var self (setmetatable {} LazyImageRotationAnimation))
  (LazyImageRotationAnimation._jinit self ...)
  self)
(fn LazyImageRotationAnimation.setRealAnimation [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var animation self.animation)
      (self.animationInterfaceFactoryInterface:setInitialScale self.scaleProperties)
      (set self.animation (self.animationInterfaceFactoryInterface:getInstance self.instanceId))
      (self.animation:setState animation)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self LazyImageRotationAnimation.SET_REAL_ANIMATION e))))
(java_overload LazyImageRotationAnimation "setRealAnimation" 0)
(fn LazyImageRotationAnimation.setScale [self scaleX scaleY]
  (self.animation:setScale scaleX scaleY)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn LazyImageRotationAnimation.getAnimationBehavior [self]
  (self.animation:getAnimationBehavior))
(java_overload LazyImageRotationAnimation "getAnimationBehavior" 0)
(tset LazyImageRotationAnimation "set" (fn [self gl]
  (: self.animation "set" gl)
  (values)))
(do
  (java_overload LazyImageRotationAnimation "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL"))))))
(fn LazyImageRotationAnimation.setAlpha [self alpha]
  (self.animation:setAlpha alpha)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setAlpha" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn LazyImageRotationAnimation.setDx [self dx]
  (self.animation:setDx dx)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setDx" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn LazyImageRotationAnimation.setDy [self dy]
  (self.animation:setDy dy)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setDy" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn LazyImageRotationAnimation.setMaxScale [self maxScaleX maxScaleY]
  (self.animation:setMaxScale maxScaleX maxScaleY)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setMaxScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn LazyImageRotationAnimation.nextRotation [self]
  (var rotationAnimation self.animation)
  (rotationAnimation:nextRotation)
  (values))
(java_overload LazyImageRotationAnimation "nextRotation" 0)
(fn LazyImageRotationAnimation.previousRotation [self]
  (var rotationAnimation self.animation)
  (rotationAnimation:previousRotation)
  (values))
(java_overload LazyImageRotationAnimation "previousRotation" 0)
(fn LazyImageRotationAnimation.nextRotationX [self]
  (var rotationAnimation self.animation)
  (rotationAnimation:nextRotationX)
  (values))
(java_overload LazyImageRotationAnimation "nextRotationX" 0)
(fn LazyImageRotationAnimation.previousRotationX [self]
  (var rotationAnimation self.animation)
  (rotationAnimation:previousRotationX)
  (values))
(java_overload LazyImageRotationAnimation "previousRotationX" 0)
(fn LazyImageRotationAnimation.nextRotationZ [self]
  (var rotationAnimation self.animation)
  (rotationAnimation:nextRotationZ)
  (values))
(java_overload LazyImageRotationAnimation "nextRotationZ" 0)
(fn LazyImageRotationAnimation.previousRotationZ [self]
  (var rotationAnimation self.animation)
  (rotationAnimation:previousRotationZ)
  (values))
(java_overload LazyImageRotationAnimation "previousRotationZ" 0)
(fn LazyImageRotationAnimation.changeBasicColor [self basicColor]
  (self.animation:changeBasicColor basicColor)
  (values))
(do
  (java_overload LazyImageRotationAnimation "changeBasicColor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn LazyImageRotationAnimation.getBasicColorP [self]
  (self.animation:getBasicColorP))
(java_overload LazyImageRotationAnimation "getBasicColorP" 0)
(fn LazyImageRotationAnimation.getChangeBasicColor [self]
  (self.animation:getChangeBasicColor))
(java_overload LazyImageRotationAnimation "getChangeBasicColor" 0)
(fn LazyImageRotationAnimation.getChangeColor [self]
  (self.animation:getChangeColor))
(java_overload LazyImageRotationAnimation "getChangeColor" 0)
(fn LazyImageRotationAnimation.getColor [self]
  (self.animation:getColor))
(java_overload LazyImageRotationAnimation "getColor" 0)
(fn LazyImageRotationAnimation.getDx [self]
  (self.animation:getDx))
(java_overload LazyImageRotationAnimation "getDx" 0)
(fn LazyImageRotationAnimation.getDy [self]
  (self.animation:getDy))
(java_overload LazyImageRotationAnimation "getDy" 0)
(fn LazyImageRotationAnimation.isThreed [self]
  (self.animation:isThreed))
(java_overload LazyImageRotationAnimation "isThreed" 0)
(fn LazyImageRotationAnimation.nextFrame [self]
  (self.animation:nextFrame)
  (values))
(java_overload LazyImageRotationAnimation "nextFrame" 0)
(fn LazyImageRotationAnimation.reset [self]
  (self.animation:reset)
  (values))
(java_overload LazyImageRotationAnimation "reset" 0)
(fn LazyImageRotationAnimation.setFrame [self index]
  (self.animation:setFrame index)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn LazyImageRotationAnimation.getFrame [self]
  (self.animation:getFrame))
(java_overload LazyImageRotationAnimation "getFrame" 0)
(fn LazyImageRotationAnimation.getAnimationSize [self]
  (self.animation:getAnimationSize))
(java_overload LazyImageRotationAnimation "getAnimationSize" 0)
(fn LazyImageRotationAnimation.getSize [self]
  (self.animation:getSize))
(java_overload LazyImageRotationAnimation "getSize" 0)
(fn LazyImageRotationAnimation.previousFrame [self]
  (self.animation:previousFrame)
  (values))
(java_overload LazyImageRotationAnimation "previousFrame" 0)
(fn LazyImageRotationAnimation.isLastFrame [self]
  (self.animation:isLastFrame))
(java_overload LazyImageRotationAnimation "isLastFrame" 0)
(fn LazyImageRotationAnimation.setSequence [self sequence_jf]
  (self.animation:setSequence sequence_jf)
  (values))
(do
  (java_overload LazyImageRotationAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer"))))))))
(fn LazyImageRotationAnimation.getSequence [self]
  (self.animation:getSequence))
(java_overload LazyImageRotationAnimation "getSequence" 0)
(fn LazyImageRotationAnimation.getWidth [self]
  (self.animation:getWidth))
(java_overload LazyImageRotationAnimation "getWidth" 0)
(fn LazyImageRotationAnimation.paintXY [self graphics x y]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.animation:paintXY graphics x y)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))))
(do
  (java_overload LazyImageRotationAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn LazyImageRotationAnimation.paintThreedXYZ [self graphics x y z]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.animation:paintThreedXYZ graphics x y z)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))))
(do
  (java_overload LazyImageRotationAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(fn LazyImageRotationAnimation.toString [self]
  (var commonSeps (CommonSeps.getInstance))
  (var image (self.animationInterfaceFactoryInterface:getImage))
  (tostring (: (: (: (: (: (: (: (StringMaker.new) "append" (tostring RotationAnimation)) "append" commonSeps.SPACE) "append" (image:getName)) "append" commonSeps.SPACE) "appendint" (java_int (image:getWidth))) "append" commonSeps.SPACE) "appendint" (java_int (image:getHeight)))))
(java_overload LazyImageRotationAnimation "toString" 0)
(do
  (set LazyImageRotationAnimation.__tostring (fn [self]
      (self:toString))))
(set LazyImageRotationAnimation.SET_REAL_ANIMATION "setRealAnimation")
LazyImageRotationAnimation

