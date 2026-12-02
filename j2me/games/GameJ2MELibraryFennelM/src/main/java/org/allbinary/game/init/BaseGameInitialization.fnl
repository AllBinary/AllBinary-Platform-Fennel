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
;; package org.allbinary.game.init
(var BaseGameInitialization {})
(tset package.loaded "org.allbinary.game.init.BaseGameInitialization" BaseGameInitialization)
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
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var FeaturedAnimationInterfaceFactoryInterfaceFactory (java_lazy "org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory"))
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var ChangedGameFeatureListener (java_lazy "org.allbinary.game.configuration.event.ChangedGameFeatureListener"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var PlatformInputMappingFactory (java_lazy "org.allbinary.game.input.PlatformInputMappingFactory"))
(var GameKeyEventFactory (java_lazy "org.allbinary.game.input.event.GameKeyEventFactory"))
(var FeaturedResourceRelativeRelationshipFactory (java_lazy "org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory"))
(var ResourceInitialization (java_lazy "org.allbinary.game.resource.ResourceInitialization"))
(var ResourceLoadingLevelFactory (java_lazy "org.allbinary.game.resource.ResourceLoadingLevelFactory"))
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var GameFeatureImageCacheFactory (java_lazy "org.allbinary.image.GameFeatureImageCacheFactory"))
(var CompleteMotionGestureInputToGameMotionGestureInput (java_lazy "org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput"))
(var BasicTouchInputFactory (java_lazy "org.allbinary.input.motion.button.BasicTouchInputFactory"))
(var CancelTouchButtonInputFactory (java_lazy "org.allbinary.input.motion.button.CancelTouchButtonInputFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var GameInitializationInterface (require "org.allbinary.game.init.GameInitializationInterface"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set BaseGameInitialization.__index BaseGameInitialization)
(set BaseGameInitialization.className "BaseGameInitialization")
(set BaseGameInitialization.javaClassName "org.allbinary.game.init.BaseGameInitialization")
(set BaseGameInitialization.java_implements " GameInitializationInterface ")
(do
  (set BaseGameInitialization.java_interfaces (fn []
      [GameInitializationInterface])))
(fn BaseGameInitialization._init_fields [self]
  (if (= self.resourceInitializationArray nil)
    (do
      (set self.resourceInitializationArray nil)))
  (if (= self.portion nil)
    (do
      (set self.portion 0)))
  (if (= self.initialized nil)
    (do
      (set self.initialized false)))
  (set self.EARLY_RESOURCES 0)
  (set self.GAME_RESOURCES 1)
  (set self.EARLY_CHANGABLE_RESOURCES 2)
  (set self.GAME_CHANGABLE_RESOURCES 3)
  (if (= self.gameInitialized nil)
    (do
      (set self.gameInitialized false)))
  (if (= self.allLoaded nil)
    (do
      (set self.allLoaded false))))
(fn BaseGameInitialization._jinit [self resourceInitializationArray portion]
  (BaseGameInitialization._init_fields self)
  (set self.resourceInitializationArray resourceInitializationArray)
  (set self.portion portion)
  self)
(fn BaseGameInitialization.new [...]
  (var self (setmetatable {} BaseGameInitialization))
  (BaseGameInitialization._jinit self ...)
  self)
(fn BaseGameInitialization.initKey [self portion] nil)
(fn BaseGameInitialization.initKeyMapping [self abeClientInformation portion]
  (if (: (ChangedGameFeatureListener.getInstance) "isChangedFeature" (. (InputFeatureFactory.getInstance) "INPUT_MAPPING"))
    (do
      (: (: (PlatformInputMappingFactory.getInstance) "getPersistentInputMappingInstance") "init" abeClientInformation)
      (: (ProgressCanvasFactory.getInstance) "addNormalPortion" 50 "Game Keys")
      (: (ChangedGameFeatureListener.getInstance) "remove" (. (InputFeatureFactory.getInstance) "INPUT_MAPPING")))))
(fn BaseGameInitialization.init [self abeClientInformation commandListener level]
  (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
  (if (and (not (pick-values 1 (self:isInitialized))) (or (rawequal level (resourceLoadingLevelFactory.LOAD_ALL:getLevel)) (rawequal level (resourceLoadingLevelFactory.LOAD_EARLY:getLevel))))
    (do
      (var localPortion 40)
      (if (rawequal level (resourceLoadingLevelFactory.LOAD_EARLY:getLevel))
        (do
          (set localPortion 8)))
      (self:setInitialized true)
      (self:initKey (self:getPortion))
      (self:initKeyMapping abeClientInformation (self:getPortion))
      (: (GameKeyEventFactory.getInstance) "init")
      (var progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas:addNormalPortion localPortion "Game Key Events")
      (: (BasicTouchInputFactory.getInstance) "init" (: (: (PlatformInputMappingFactory.getInstance) "getPersistentInputMappingInstance") "getInputMapping"))
      (CancelTouchButtonInputFactory.getInstance)
      (progressCanvas:addNormalPortion localPortion "Touch Input")
      (: (CompleteMotionGestureInputToGameMotionGestureInput.getInstance) "init")
      (progressCanvas:addNormalPortion localPortion "Motion Input")
      (GameFeatureImageCacheFactory.init)
      (progressCanvas:addNormalPortion localPortion "Image Cache")
      (: (. self.resourceInitializationArray (+ self.EARLY_RESOURCES 1)) "init"))))
(fn BaseGameInitialization.resourceInitialization [self level]
  (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
  (if (and (self:resourceAnimationChange) (rawequal level (resourceLoadingLevelFactory.LOAD_EARLY:getLevel)))
    (do
      (self:clearResources)
      (: (. self.resourceInitializationArray (+ self.EARLY_CHANGABLE_RESOURCES 1)) "init")))
  (if (and (self:resourceAnimationChange) (rawequal level (resourceLoadingLevelFactory.LOAD_ALL:getLevel)))
    (do
      (if self.allLoaded
        (do
          (self:clearResources)))
      (if (rawequal (: (: (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) "getList") "size") 0)
        (do
          (: (. self.resourceInitializationArray (+ self.EARLY_CHANGABLE_RESOURCES 1)) "init")))
      (: (. self.resourceInitializationArray (+ self.GAME_CHANGABLE_RESOURCES 1)) "init")
      (set self.allLoaded true))))
(fn BaseGameInitialization.resourceAnimationChange [self]
  (var changedGameFeatureListener (ChangedGameFeatureListener.getInstance))
  (var gameConfigurationCentral (GameConfigurationCentral.getInstance))
  (if (changedGameFeatureListener:isChangedGameConfiguration gameConfigurationCentral.SCALE)
    (do
      true)
    (do
      (if (: (ChangedGameFeatureListener.getInstance) "isChangedFeature" (. (MainFeatureFactory.getInstance) "STATIC"))
        (do
          true)
        (do
          false)))))
(fn BaseGameInitialization.clearResources [self]
  (set self.allLoaded false)
  (GameFeatureImageCacheFactory.releaseAll)
  (var featuredAnimationInterfaceFactoryInterfaceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance))
  (featuredAnimationInterfaceFactoryInterfaceFactory:clear)
  (: (FeaturedResourceRelativeRelationshipFactory.getInstance) "clear")
  (values))
(fn BaseGameInitialization.setGameInitialized [self gameInitialized]
  (set self.gameInitialized gameInitialized))
(fn BaseGameInitialization.isGameInitialized [self]
  self.gameInitialized)
(fn BaseGameInitialization.getPortion [self]
  self.portion)
(fn BaseGameInitialization.setInitialized [self initialized]
  (set self.initialized initialized))
(fn BaseGameInitialization.isInitialized [self]
  self.initialized)
(set BaseGameInitialization.NULL_BASE_GAME_INITIALIZATION (BaseGameInitialization.new (java_new_array nil 0) 0))
BaseGameInitialization

