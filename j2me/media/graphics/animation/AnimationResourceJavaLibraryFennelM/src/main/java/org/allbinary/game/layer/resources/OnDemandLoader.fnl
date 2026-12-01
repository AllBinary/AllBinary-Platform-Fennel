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
(var OnDemandLoader {})
(tset package.loaded "org.allbinary.game.layer.resources.OnDemandLoader" OnDemandLoader)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory (java_lazy "org.allbinary.game.layer.GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory"))
(var LayerPlacementInterfaceBasicArrayListFactoryInterface (java_lazy "org.allbinary.game.layer.LayerPlacementInterfaceBasicArrayListFactoryInterface"))
(var ResourceLoadingLevelFactory (java_lazy "org.allbinary.game.resource.ResourceLoadingLevelFactory"))
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var OnDemandResources (java_lazy "org.allbinary.game.layer.resources.OnDemandResources"))
(var OnDemandResourcesFactory (java_lazy "org.allbinary.game.layer.resources.OnDemandResourcesFactory"))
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
(set OnDemandLoader.__index OnDemandLoader)
(set OnDemandLoader.className "OnDemandLoader")
(set OnDemandLoader.javaClassName "org.allbinary.game.layer.resources.OnDemandLoader")
(fn OnDemandLoader._init_fields [self]
  (if (= self.onDemandResourcesFactory nil)
    (do
      (set self.onDemandResourcesFactory nil)))
  (if (= self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory nil)
    (do
      (set self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory nil)))
  (if (= self.resourceAnimationInterfaceFactoryInterfaceFactory nil)
    (do
      (set self.resourceAnimationInterfaceFactoryInterfaceFactory nil))))
(fn OnDemandLoader._jinit [self onDemandResourcesFactory gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory]
  (OnDemandLoader._init_fields self)
  (set self.onDemandResourcesFactory onDemandResourcesFactory)
  (set self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory)
  (set self.resourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory)
  self)
(fn OnDemandLoader.new [...]
  (var self (setmetatable {} OnDemandLoader))
  (OnDemandLoader._jinit self ...)
  self)
(fn OnDemandLoader.init [self imageCache level loadingString]
  (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
  (if (: (Features.getInstance) "isFeature" (. (MainFeatureFactory.getInstance) "LOAD_ALL"))
    (do
      (if (self.resourceAnimationInterfaceFactoryInterfaceFactory:isInitialized)
        (do
          (values))
        (do
          (self:initAll imageCache loadingString)
          (values)))) (not (rawequal level (resourceLoadingLevelFactory.LOAD_ALL:getLevel)))
    (do
      (var layerPlacementInterfaceBasicArrayListFactoryInterface (self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory:getInstance level))
      (self:initLevel layerPlacementInterfaceBasicArrayListFactoryInterface imageCache level loadingString)
      (values))
    (values)))
(fn OnDemandLoader.initAll [self imageCache loadingString]
  (var index 0)
  (var portion 120)
  (var onDemandResources nil)
  (do
    (var onDemandIndex (self.onDemandResourcesFactory:size))
    (while (>= ((fn []
      (set onDemandIndex (- onDemandIndex 1))
      onDemandIndex)) 0)
      (set onDemandResources (self.onDemandResourcesFactory:remove onDemandIndex))
      (if (not (rawequal onDemandResources OnDemandResources.NULL_ON_DEMAND_RESOURCES))
        (do
          (set index (onDemandResources:initAt imageCache self.resourceAnimationInterfaceFactoryInterfaceFactory portion loadingString index)))))))
(fn OnDemandLoader.initLevel [self layerPlacementInterfaceBasicArrayListFactoryInterface imageCache level loadingString]
  (var commonStrings (CommonStrings.getInstance))
  (var portion 120)
  (var index 0)
  (var onDemandArray (layerPlacementInterfaceBasicArrayListFactoryInterface:getOnDemandResources))
  (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" commonStrings.START) "appendint" (or onDemandArray.n (length onDemandArray)))) self "initLevel")
  (var onDemandResources nil)
  (do
    (var onDemandIndex (or onDemandArray.n (length onDemandArray)))
    (while (>= ((fn []
      (set onDemandIndex (- onDemandIndex 1))
      onDemandIndex)) 0)
      (set onDemandResources (self.onDemandResourcesFactory:remove (. onDemandArray (+ onDemandIndex 1))))
      (if (not (rawequal onDemandResources OnDemandResources.NULL_ON_DEMAND_RESOURCES))
        (do
          (set index (onDemandResources:initAt imageCache self.resourceAnimationInterfaceFactoryInterfaceFactory portion loadingString index)))))))
OnDemandLoader

