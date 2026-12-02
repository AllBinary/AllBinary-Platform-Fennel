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
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var AnimationFactoryImageScaleUtil (java_lazy "org.allbinary.image.AnimationFactoryImageScaleUtil"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var AnimationFactoryInitializationVisitor (java_lazy "org.allbinary.animation.image.AnimationFactoryInitializationVisitor"))
(fn java_super [class name count]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_6) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_6 true) (set jf_val_6 method)))
    (when (not jf_ret_6)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_6 true) (set jf_val_6 method)))
      (when (not jf_ret_6)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_6 jf_val_6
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
(set BaseImageAnimationFactory.__index BaseImageAnimationFactory)
(set BaseImageAnimationFactory.className "BaseImageAnimationFactory")
(set BaseImageAnimationFactory.javaClassName "org.allbinary.animation.image.BaseImageAnimationFactory")
(set BaseImageAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set BaseImageAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn BaseImageAnimationFactory._init_fields [self]
  (set self.animationFactoryImageScaleUtil (AnimationFactoryImageScaleUtil.getInstance))
  (if (= self.image nil)
    (do
      (set self.image nil)))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil)))
  (if (= self.sequenceArray nil)
    (do
      (set self.sequenceArray nil)))
  (if (= self.animationFactoryInitializationVisitor nil)
    (do
      (set self.animationFactoryInitializationVisitor nil)))
  (set self.scaleProperties ScaleProperties.instance_f))
(fn BaseImageAnimationFactory.createFactoryBase [image sequenceArray width height animationBehaviorFactory]
  (BaseImageAnimationFactory.new image sequenceArray width height 0 0 animationBehaviorFactory))
(fn BaseImageAnimationFactory._jinit [self image sequenceArray width height dx dy animationBehaviorFactory]
  (BaseImageAnimationFactory._init_fields self)
  (set self.animationFactoryInitializationVisitor (AnimationFactoryInitializationVisitor.new))
  (set self.image image)
  (set self.animationFactoryInitializationVisitor.width width)
  (set self.animationFactoryInitializationVisitor.height height)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  (set self.sequenceArray sequenceArray)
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
  self.image)
(fn BaseImageAnimationFactory.getSequenceArray [self]
  self.sequenceArray)
(fn BaseImageAnimationFactory.setInitialScale [self scaleProperties]
  (set self.scaleProperties scaleProperties)
  (if self.scaleProperties.shouldScale
    (do
      (set self.scaleProperties.scaleWidth (java_int (* self.animationFactoryInitializationVisitor.width self.scaleProperties.scaleX)))
      (set self.scaleProperties.scaleHeight (java_int (* self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleY))))))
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
  (stringBuffer:appendint (java_int (self.image:getHeight)))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append (tostring self.animationFactoryInitializationVisitor))
  (tostring stringBuffer))
(do
  (set BaseImageAnimationFactory.__tostring (fn [self]
      (self:toString))))
BaseImageAnimationFactory

