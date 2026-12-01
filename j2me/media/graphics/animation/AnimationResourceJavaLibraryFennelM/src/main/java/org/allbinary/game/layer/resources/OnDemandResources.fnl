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
;; package org.allbinary.game.layer.resources
(var OnDemandResources {})
(tset package.loaded "org.allbinary.game.layer.resources.OnDemandResources" OnDemandResources)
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
(var BaseResourceAnimationInterfaceFactoryInterfaceFactory (java_lazy "org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory"))
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set OnDemandResources.__index OnDemandResources)
(set OnDemandResources.className "OnDemandResources")
(set OnDemandResources.javaClassName "org.allbinary.game.layer.resources.OnDemandResources")
(fn OnDemandResources._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn OnDemandResources._jinit [self]
  (OnDemandResources._init_fields self)
  self)
(fn OnDemandResources.new [...]
  (var self (setmetatable {} OnDemandResources))
  (OnDemandResources._jinit self ...)
  self)
(fn OnDemandResources.waitFor [self] nil)
(fn OnDemandResources.init [self] nil)
(fn OnDemandResources.initAt [self imageCache resourceAnimationInterfaceFactoryInterfaceFactory portion loadingString index]
  0)
(set OnDemandResources.NULL_ON_DEMAND_RESOURCES (OnDemandResources.new))
OnDemandResources

