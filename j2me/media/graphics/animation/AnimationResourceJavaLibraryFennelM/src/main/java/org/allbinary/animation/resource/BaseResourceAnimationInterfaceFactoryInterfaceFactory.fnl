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
;; package org.allbinary.animation.resource
(var BaseResourceAnimationInterfaceFactoryInterfaceFactory {})
(tset package.loaded "org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory" BaseResourceAnimationInterfaceFactoryInterfaceFactory)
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
(var BasicAnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.BasicAnimationInterfaceFactoryInterface"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var ResourceLoadingLevelFactory (java_lazy "org.allbinary.game.resource.ResourceLoadingLevelFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var RectangleFactory (java_lazy "org.allbinary.graphics.RectangleFactory"))
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var FeatureResourceAnimationInterfaceFactoryInterface (require "org.allbinary.animation.resource.FeatureResourceAnimationInterfaceFactoryInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set BaseResourceAnimationInterfaceFactoryInterfaceFactory.__index BaseResourceAnimationInterfaceFactoryInterfaceFactory)
(set BaseResourceAnimationInterfaceFactoryInterfaceFactory.className "BaseResourceAnimationInterfaceFactoryInterfaceFactory")
(set BaseResourceAnimationInterfaceFactoryInterfaceFactory.javaClassName "org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory")
(set BaseResourceAnimationInterfaceFactoryInterfaceFactory.java_implements " FeatureResourceAnimationInterfaceFactoryInterface ")
(do
  (set BaseResourceAnimationInterfaceFactoryInterfaceFactory.java_interfaces (fn []
      [FeatureResourceAnimationInterfaceFactoryInterface])))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.hashtable nil)
    (do
      (set self.hashtable nil)))
  (if (= self.rectangleHashtable nil)
    (do
      (set self.rectangleHashtable nil)))
  (if (= self.rectangleArrayOfArraysHashtable nil)
    (do
      (set self.rectangleArrayOfArraysHashtable nil)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.initialized nil)
    (do
      (set self.initialized false))))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory._jinit [self name hashtable rectangleHashtable rectangleArrayHashtable]
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory._init_fields self)
  (set self.hashtable hashtable)
  (set self.rectangleHashtable rectangleHashtable)
  (set self.rectangleArrayOfArraysHashtable rectangleArrayHashtable)
  (set self.name_f name)
  self)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.new [...]
  (var self (setmetatable {} BaseResourceAnimationInterfaceFactoryInterfaceFactory))
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory._jinit self ...)
  self)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getName [self]
  self.name_f)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.init [self level]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Available List of Animations: ") "append" (tostring self.hashtable))) self commonStrings.INIT)
  (self:setInitialized true)
  (values))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.initImageCache [self imageCache level] nil)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.add [self resource animationInterfaceFactoryInterface]
  (if (self.hashtable:containsKey resource)
    (do
      (error ((. (require "java.lang.Exception") "new") (tostring (: (: (StringMaker.new) "append" "Resource Already Created: ") "append" resource))) 0)))
  (self.hashtable:put resource animationInterfaceFactoryInterface)
  (values))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance [self resource]
  (var basicAnimationInterfaceFactoryInterfaceCanBeNull (self.hashtable:get resource))
  (if (rawequal basicAnimationInterfaceFactoryInterfaceCanBeNull nil)
    (do
      NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY)
    (do
      basicAnimationInterfaceFactoryInterfaceCanBeNull)))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangle [self resource]
  (var rectangleCanBeNull (self.rectangleHashtable:get resource))
  (if (rawequal rectangleCanBeNull nil)
    (do
      RectangleFactory.SINGLETON)
    (do
      rectangleCanBeNull)))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle [self resource rectangle]
  (self.rectangleHashtable:put resource rectangle)
  (values))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays [self resource]
  (var valueCanBeNull (self.rectangleArrayOfArraysHashtable:get resource))
  (if (not (rawequal valueCanBeNull nil))
    (do
      (var rectangleArrayOfArrays valueCanBeNull)
      rectangleArrayOfArrays)
    (do
      RectangleFactory.ARRAY_OF_ARRAYS)))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays [self resource rectangleArrayOfArrays]
  (self.rectangleArrayOfArraysHashtable:put resource rectangleArrayOfArrays)
  (values))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.isFeature [self]
  false)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel [self level]
  (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
  (if (rawequal level (resourceLoadingLevelFactory.LOAD_ALL:getLevel))
    (do
      true)
    (do
      false)))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.toString [self]
  (tostring (: (: (: (: (StringMaker.new) "append" (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className"))) "append" (. (CommonSeps.getInstance) "SEMICOLON")) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.name_f)))
(do
  (set BaseResourceAnimationInterfaceFactoryInterfaceFactory.__tostring (fn [self]
      (self:toString))))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getHashtable [self]
  self.hashtable)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleHashtable [self]
  self.rectangleHashtable)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArraysHashtable [self]
  self.rectangleArrayOfArraysHashtable)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.setInitialized [self initialized]
  (set self.initialized initialized))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.isInitialized [self]
  self.initialized)
BaseResourceAnimationInterfaceFactoryInterfaceFactory

