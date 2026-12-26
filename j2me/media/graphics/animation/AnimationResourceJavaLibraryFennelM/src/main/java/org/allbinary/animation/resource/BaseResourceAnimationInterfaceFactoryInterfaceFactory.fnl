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
  (if (= self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory nil)
    (do
      (set self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory nil)))
  (if (= self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory nil)
    (do
      (set self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory nil)))
  (if (= self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory nil)
    (do
      (set self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory nil)))
  (if (= self.name_f_pBaseResourceAnimationInterfaceFactoryInterfaceFactory nil)
    (do
      (set self.name_f_pBaseResourceAnimationInterfaceFactoryInterfaceFactory nil)))
  (if (= self.initialized_pBaseResourceAnimationInterfaceFactoryInterfaceFactory nil)
    (do
      (set self.initialized_pBaseResourceAnimationInterfaceFactoryInterfaceFactory false))))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory._jinit [self name hashtable rectangleHashtable rectangleArrayHashtable]
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory._init_fields self)
  (set self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory hashtable)
  (set self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory rectangleHashtable)
  (set self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory rectangleArrayHashtable)
  (set self.name_f_pBaseResourceAnimationInterfaceFactoryInterfaceFactory name)
  self)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.new [...]
  (var self (setmetatable {} BaseResourceAnimationInterfaceFactoryInterfaceFactory))
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory._jinit self ...)
  self)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getName [self]
  self.name_f_pBaseResourceAnimationInterfaceFactoryInterfaceFactory)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.init [self level]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Available List of Animations: ") "append" ((. (require "allbinary_java") "to_string") self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory))) self commonStrings.INIT)
  (self:setInitialized true)
  (values))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.initImageCache [self imageCache level] nil)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.add [self resource animationInterfaceFactoryInterface]
  (if (self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory:containsKey resource)
    (do
      (error ((. (require "java.lang.Exception") "new") ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Resource Already Created: ") "append" resource))) 0)))
  (self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory:put resource animationInterfaceFactoryInterface)
  (values))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance [self resource]
  (var basicAnimationInterfaceFactoryInterfaceCanBeNull (self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory:get resource))
  (if (rawequal basicAnimationInterfaceFactoryInterfaceCanBeNull nil)
    (do
      NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY)
    (do
      basicAnimationInterfaceFactoryInterfaceCanBeNull)))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangle [self resource]
  (var rectangleCanBeNull (self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory:get resource))
  (if (rawequal rectangleCanBeNull nil)
    (do
      RectangleFactory.SINGLETON)
    (do
      rectangleCanBeNull)))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle [self resource rectangle]
  (self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory:put resource rectangle)
  (values))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays [self resource]
  (var valueCanBeNull (self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory:get resource))
  (if (not (rawequal valueCanBeNull nil))
    (do
      (var rectangleArrayOfArrays valueCanBeNull)
      rectangleArrayOfArrays)
    (do
      RectangleFactory.ARRAY_OF_ARRAYS)))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays [self resource rectangleArrayOfArrays]
  (self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory:put resource rectangleArrayOfArrays)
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
  ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className"))) "append" (. (CommonSeps.getInstance) "SEMICOLON")) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.name_f_pBaseResourceAnimationInterfaceFactoryInterfaceFactory)))
(do
  (set BaseResourceAnimationInterfaceFactoryInterfaceFactory.__tostring (fn [self]
      (self:toString))))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getHashtable [self]
  self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleHashtable [self]
  self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArraysHashtable [self]
  self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory)
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.setInitialized [self initialized]
  (set self.initialized_pBaseResourceAnimationInterfaceFactoryInterfaceFactory initialized))
(fn BaseResourceAnimationInterfaceFactoryInterfaceFactory.isInitialized [self]
  self.initialized_pBaseResourceAnimationInterfaceFactoryInterfaceFactory)
BaseResourceAnimationInterfaceFactoryInterfaceFactory

