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
(set OnDemandLoader.__index OnDemandLoader)
(set OnDemandLoader.className "OnDemandLoader")
(set OnDemandLoader.javaClassName "org.allbinary.game.layer.resources.OnDemandLoader")
(fn OnDemandLoader._init_fields [self]
  (if (= self.onDemandResourcesFactory_pOnDemandLoader nil)
    (do
      (set self.onDemandResourcesFactory_pOnDemandLoader nil)))
  (if (= self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_pOnDemandLoader nil)
    (do
      (set self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_pOnDemandLoader nil)))
  (if (= self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader nil)
    (do
      (set self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader nil))))
(fn OnDemandLoader._jinit [self onDemandResourcesFactory gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory]
  (OnDemandLoader._init_fields self)
  (set self.onDemandResourcesFactory_pOnDemandLoader onDemandResourcesFactory)
  (set self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_pOnDemandLoader gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory)
  (set self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader resourceAnimationInterfaceFactoryInterfaceFactory)
  self)
(fn OnDemandLoader.new [...]
  (var self (setmetatable {} OnDemandLoader))
  (OnDemandLoader._jinit self ...)
  self)
(fn OnDemandLoader.init [self imageCache level loadingString]
  (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
  (if (: (Features.getInstance) "isFeature" (. (MainFeatureFactory.getInstance) "LOAD_ALL"))
    (do
      (if (self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader:isInitialized)
        (do
          (values))
        (do
          (self:initAll imageCache loadingString)
          (values)))) (not (rawequal level (resourceLoadingLevelFactory.LOAD_ALL:getLevel)))
    (do
      (var layerPlacementInterfaceBasicArrayListFactoryInterface (self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_pOnDemandLoader:getInstance level))
      (self:initLevel layerPlacementInterfaceBasicArrayListFactoryInterface imageCache level loadingString)
      (values))
    (values)))
(fn OnDemandLoader.initAll [self imageCache loadingString]
  (var index 0)
  (var portion 120)
  (var onDemandResources nil)
  (do
    (var onDemandIndex (self.onDemandResourcesFactory_pOnDemandLoader:size))
    (while (>= ((fn []
      (var java_v (- (band (+ (- onDemandIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set onDemandIndex java_v)
      java_v)) 0)
      (set onDemandResources (self.onDemandResourcesFactory_pOnDemandLoader:remove onDemandIndex))
      (if (not (rawequal onDemandResources OnDemandResources.NULL_ON_DEMAND_RESOURCES))
        (do
          (set index (onDemandResources:initAt imageCache self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader portion loadingString index)))))))
(fn OnDemandLoader.initLevel [self layerPlacementInterfaceBasicArrayListFactoryInterface imageCache level loadingString]
  (var commonStrings (CommonStrings.getInstance))
  (var portion 120)
  (var index 0)
  (var onDemandArray (layerPlacementInterfaceBasicArrayListFactoryInterface:getOnDemandResources))
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" commonStrings.START) "appendint" (or onDemandArray.n (length onDemandArray)))) self "initLevel")
  (var onDemandResources nil)
  (do
    (var onDemandIndex (or onDemandArray.n (length onDemandArray)))
    (while (>= ((fn []
      (var java_v (- (band (+ (- onDemandIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set onDemandIndex java_v)
      java_v)) 0)
      (set onDemandResources (self.onDemandResourcesFactory_pOnDemandLoader:remove (. onDemandArray (+ onDemandIndex 1))))
      (if (not (rawequal onDemandResources OnDemandResources.NULL_ON_DEMAND_RESOURCES))
        (do
          (set index (onDemandResources:initAt imageCache self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader portion loadingString index)))))))
OnDemandLoader

