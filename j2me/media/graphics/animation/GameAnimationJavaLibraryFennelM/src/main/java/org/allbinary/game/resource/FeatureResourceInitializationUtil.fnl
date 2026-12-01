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
;; package org.allbinary.game.resource
(var FeatureResourceInitializationUtil {})
(tset package.loaded "org.allbinary.game.resource.FeatureResourceInitializationUtil" FeatureResourceInitializationUtil)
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
(var FeaturedAnimationInterfaceFactoryInterfaceFactory (java_lazy "org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var FeaturedResourceFactory (java_lazy "org.allbinary.game.resource.FeaturedResourceFactory"))
(var FeaturedResourceRelativeRelationshipFactory (java_lazy "org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory"))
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
(set FeatureResourceInitializationUtil.__index FeatureResourceInitializationUtil)
(set FeatureResourceInitializationUtil.className "FeatureResourceInitializationUtil")
(set FeatureResourceInitializationUtil.javaClassName "org.allbinary.game.resource.FeatureResourceInitializationUtil")
(fn FeatureResourceInitializationUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn FeatureResourceInitializationUtil._jinit [self]
  (FeatureResourceInitializationUtil._init_fields self)
  self)
(fn FeatureResourceInitializationUtil.new []
  (FeatureResourceInitializationUtil._jinit (setmetatable {} FeatureResourceInitializationUtil)))
(fn FeatureResourceInitializationUtil.getInstance []
  FeatureResourceInitializationUtil.instance_f)
(fn FeatureResourceInitializationUtil.init [self level]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF commonStrings.START self commonStrings.INIT)
  (var featuredResourceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance))
  (featuredResourceFactory:init level)
  (: (FeaturedResourceRelativeRelationshipFactory.getInstance) "init" level)
  (values))
(set FeatureResourceInitializationUtil.instance_f (FeatureResourceInitializationUtil.new))
FeatureResourceInitializationUtil

