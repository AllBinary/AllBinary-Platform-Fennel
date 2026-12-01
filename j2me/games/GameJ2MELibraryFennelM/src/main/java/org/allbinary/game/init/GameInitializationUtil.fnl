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
(var GameInitializationUtil {})
(tset package.loaded "org.allbinary.game.init.GameInitializationUtil" GameInitializationUtil)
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
(var ChangedGameFeatureListener (java_lazy "org.allbinary.game.configuration.event.ChangedGameFeatureListener"))
(var GameInitializedEvent (java_lazy "org.allbinary.game.configuration.event.GameInitializedEvent"))
(var GameInitializedEventHandler (java_lazy "org.allbinary.game.configuration.event.GameInitializedEventHandler"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var ResourceLoadingLevelFactory (java_lazy "org.allbinary.game.resource.ResourceLoadingLevelFactory"))
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var BasicBuildGameInitializerFactory (java_lazy "org.allbinary.game.init.BasicBuildGameInitializerFactory"))
(var GameInitializationInterface (java_lazy "org.allbinary.game.init.GameInitializationInterface"))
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
(set GameInitializationUtil.__index GameInitializationUtil)
(set GameInitializationUtil.className "GameInitializationUtil")
(set GameInitializationUtil.javaClassName "org.allbinary.game.init.GameInitializationUtil")
(fn GameInitializationUtil._init_fields [self]
  (set self.EVENT (GameInitializedEvent.new self)))
(fn GameInitializationUtil._jinit [self]
  (GameInitializationUtil._init_fields self)
  self)
(fn GameInitializationUtil.new []
  (GameInitializationUtil._jinit (setmetatable {} GameInitializationUtil)))
(fn GameInitializationUtil.initDemo [self abeClientInformation canvas gameInitializationInterfaceFactoryInterface]
  (var mainFeatureFactory (MainFeatureFactory.getInstance))
  (if (: (ChangedGameFeatureListener.getInstance) "isChangedFeature" mainFeatureFactory.STATIC)
    (do
      (var gameInitializationInterface (gameInitializationInterfaceFactoryInterface:getInstance))
      (var features (Features.getInstance))
      (if (features:isFeature mainFeatureFactory.LOAD_ALL)
        (do
          (self:initGame abeClientInformation canvas gameInitializationInterfaceFactoryInterface)) (features:isFeature mainFeatureFactory.LOAD_ONDEMAND)
        (do
          (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
          (gameInitializationInterface:init abeClientInformation (canvas:getCustomCommandListener) (resourceLoadingLevelFactory.LOAD_EARLY:getLevel))
          (self.EVENT:setResourceLoadingLevel resourceLoadingLevelFactory.LOAD_EARLY))
        (do
          (error ((. (require "java.lang.Exception") "new") "No Loading Feature Available") 0)))
      (: (GameInitializedEventHandler.getInstance) "fireEvent" self.EVENT))))
(fn GameInitializationUtil.initGame [self abeClientInformation canvas gameInitializationInterfaceFactoryInterface]
  (if (: (ChangedGameFeatureListener.getInstance) "isChangedFeature" (. (MainFeatureFactory.getInstance) "STATIC"))
    (do
      (var gameInitializationInterface (gameInitializationInterfaceFactoryInterface:getInstance))
      (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
      (gameInitializationInterface:init abeClientInformation (canvas:getCustomCommandListener) (resourceLoadingLevelFactory.LOAD_ALL:getLevel))
      (self.EVENT:setResourceLoadingLevel resourceLoadingLevelFactory.LOAD_ALL)
      (: (GameInitializedEventHandler.getInstance) "fireEvent" self.EVENT)
      (: (ChangedGameFeatureListener.getInstance) "remove" (. (MainFeatureFactory.getInstance) "STATIC")))))
(fn GameInitializationUtil.getInstance []
  GameInitializationUtil.instance_f)
(set GameInitializationUtil.instance_f (GameInitializationUtil.new))
GameInitializationUtil

