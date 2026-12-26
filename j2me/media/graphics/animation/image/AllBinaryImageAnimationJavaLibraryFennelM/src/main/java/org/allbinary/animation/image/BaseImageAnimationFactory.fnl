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
(var BaseImageAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.BaseImageAnimationFactory" BaseImageAnimationFactory)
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
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var AnimationFactoryImageScaleUtil (java_lazy "org.allbinary.image.AnimationFactoryImageScaleUtil"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var AnimationFactoryInitializationVisitor (java_lazy "org.allbinary.animation.image.AnimationFactoryInitializationVisitor"))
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
      (var jf_brk_7 false)
      (while (and (not jf_brk_7) (= (type current) "table"))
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
            (set jf_brk_7 true)))
        (when (not jf_brk_7)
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
(set BaseImageAnimationFactory.__index BaseImageAnimationFactory)
(set BaseImageAnimationFactory.className "BaseImageAnimationFactory")
(set BaseImageAnimationFactory.javaClassName "org.allbinary.animation.image.BaseImageAnimationFactory")
(set BaseImageAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set BaseImageAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn BaseImageAnimationFactory._init_fields [self]
  (set self.animationFactoryImageScaleUtil (AnimationFactoryImageScaleUtil.getInstance))
  (if (= self.image_pBaseImageAnimationFactory nil)
    (do
      (set self.image_pBaseImageAnimationFactory nil)))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil)))
  (if (= self.sequenceArray_pBaseImageAnimationFactory nil)
    (do
      (set self.sequenceArray_pBaseImageAnimationFactory nil)))
  (if (= self.animationFactoryInitializationVisitor nil)
    (do
      (set self.animationFactoryInitializationVisitor nil)))
  (set self.scaleProperties ScaleProperties.instance_f))
(fn BaseImageAnimationFactory.createFactoryBase [image sequenceArray width height animationBehaviorFactory]
  (BaseImageAnimationFactory.new image sequenceArray width height 0 0 animationBehaviorFactory))
(fn BaseImageAnimationFactory._jinit [self image sequenceArray width height dx dy animationBehaviorFactory]
  (BaseImageAnimationFactory._init_fields self)
  (set self.animationFactoryInitializationVisitor (AnimationFactoryInitializationVisitor.new))
  (set self.image_pBaseImageAnimationFactory image)
  (set self.animationFactoryInitializationVisitor.width width)
  (set self.animationFactoryInitializationVisitor.height height)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  (set self.sequenceArray_pBaseImageAnimationFactory sequenceArray)
  (set self.animationFactoryInitializationVisitor.dx dx)
  (set self.animationFactoryInitializationVisitor.dy dy)
  self)
(fn BaseImageAnimationFactory.new [...]
  (var self (setmetatable {} BaseImageAnimationFactory))
  (BaseImageAnimationFactory._jinit self ...)
  self)
(fn BaseImageAnimationFactory.getInstance [self instanceId]
  (: (NullAnimationFactory.getFactoryInstance) "getInstance" instanceId))
(fn BaseImageAnimationFactory.getImage [self]
  self.image_pBaseImageAnimationFactory)
(fn BaseImageAnimationFactory.getSequenceArray [self]
  self.sequenceArray_pBaseImageAnimationFactory)
(fn BaseImageAnimationFactory.setInitialScale [self scaleProperties]
  (set self.scaleProperties scaleProperties)
  (if self.scaleProperties.shouldScale
    (do
      (set self.scaleProperties.scaleWidth (java_int (* (+ self.animationFactoryInitializationVisitor.width 0.0) self.scaleProperties.scaleX)))
      (set self.scaleProperties.scaleHeight (java_int (* (+ self.animationFactoryInitializationVisitor.height 0.0) self.scaleProperties.scaleY))))))
(fn BaseImageAnimationFactory.getAnimationFactoryInitializationVisitorP [self]
  self.animationFactoryInitializationVisitor)
(fn BaseImageAnimationFactory.getScalePropertiesP [self]
  self.scaleProperties)
(fn BaseImageAnimationFactory.toString [self]
  (var commonSeps (CommonSeps.getInstance))
  (var commonLabels (CommonLabels.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.className)
  (stringBuffer:append commonLabels.HEIGHT_LABEL)
  (stringBuffer:appendint (self.image_pBaseImageAnimationFactory:getHeight))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append ((. (require "allbinary_java") "to_string") self.animationFactoryInitializationVisitor))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set BaseImageAnimationFactory.__tostring (fn [self]
      (self:toString))))
BaseImageAnimationFactory

