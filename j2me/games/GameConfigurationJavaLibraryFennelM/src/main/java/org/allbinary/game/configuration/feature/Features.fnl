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
;; package org.allbinary.game.configuration.feature
(var Features {})
(tset package.loaded "org.allbinary.game.configuration.feature.Features" Features)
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
(var GameFeatureEvent (java_lazy "org.allbinary.game.configuration.event.GameFeatureEvent"))
(var GameFeatureEventHandler (java_lazy "org.allbinary.game.configuration.event.GameFeatureEventHandler"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var OperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.OperatingSystemFactory"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Feature (java_lazy "org.allbinary.game.configuration.feature.Feature"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var SensorFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.SensorFeatureFactory"))
(var TouchFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.TouchFeatureFactory"))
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
(set Features.__index Features)
(set Features.className "Features")
(set Features.javaClassName "org.allbinary.game.configuration.feature.Features")
(fn Features._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= (. self "list") nil)
    (do
      (tset self "list" nil)))
  (if (= self.defaultList nil)
    (do
      (set self.defaultList nil))))
(fn Features.getInstance []
  (if (rawequal Features.SINGLETON (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set Features.SINGLETON (Features.new))))
  Features.SINGLETON)
(fn Features._jinit [self]
  (Features._init_fields self)
  (tset self "list" (BasicArrayListD.new))
  (set self.defaultList (BasicArrayListD.new))
  (self:init)
  self)
(fn Features.new [...]
  (var self (setmetatable {} Features))
  (Features._jinit self ...)
  self)
(fn Features.addDefault [self gameFeature]
  (self:add gameFeature)
  (if (not (pick-values 1 (self.defaultList:contains gameFeature)))
    (do
      (self.defaultList:add gameFeature))))
(fn Features.add [self gameFeature]
  (if (not (pick-values 1 (: (. self "list") "contains" gameFeature)))
    (do
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "append" (tostring gameFeature))) self self.commonStrings.ADD)
      (: (. self "list") "add" gameFeature)
      (: (GameFeatureEventHandler.getInstance) "fireEvent" (GameFeatureEvent.new gameFeature (tostring gameFeature))))))
(fn Features.removeDefault [self gameFeature]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "append" (tostring gameFeature))) self "removeDefault")
  (self:remove gameFeature)
  (self.defaultList:remove gameFeature)
  (values))
(fn Features.remove [self gameFeature]
  (if (: (. self "list") "contains" gameFeature)
    (do
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.REMOVE)
      (: (. self "list") "remove" gameFeature)
      (: (GameFeatureEventHandler.getInstance) "fireEvent" (GameFeatureEvent.new gameFeature (tostring gameFeature))))))
(fn Features.init [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameFeatureFactory (GameFeatureFactory.getInstance))
      (var inputFeatureFactory (InputFeatureFactory.getInstance))
      (var sensorFeatureFactory (SensorFeatureFactory.getInstance))
      (var touchFeatureFactory (TouchFeatureFactory.getInstance))
      (self:addDefault gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
      (self:addDefault gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
      (self:addDefault gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)
      (self:addDefault gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
      (self:addDefault inputFeatureFactory.MULTI_KEY_PRESS)
      (self:addDefault inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
      (self:addDefault gameFeatureFactory.SCREEN_SHAKE)
      (self:addDefault gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
      (var operatingSystemInterface (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
      (if (operatingSystemInterface:isOverScan)
        (do
          (self:addDefault sensorFeatureFactory.NO_ORIENTATION)
          (self:addDefault touchFeatureFactory.HIDE_SCREEN_BUTTONS))
        (do
          (self:addDefault sensorFeatureFactory.ORIENTATION_SENSORS)
          (self:addDefault touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)))
      (self:addDefault touchFeatureFactory.TOUCH_ENABLED)
      (self:addDefault (. (MainFeatureFactory.getInstance) "FULL_SCREEN"))
      (self:addDefault (. (MainFeatureFactory.getInstance) "LOAD_ONDEMAND"))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.commonStrings.INIT e))))
(fn Features.isDefault [self gameFeature]
  (self.defaultList:contains gameFeature))
(fn Features.isFeature [self gameFeature]
  (: (. self "list") "contains" gameFeature))
(fn Features.toggle [self gameFeature]
  (if (self:isFeature gameFeature)
    (do
      (self:remove gameFeature))
    (do
      (self:add gameFeature))))
(set Features.SINGLETON (. (NullUtil.getInstance) "NULL_OBJECT"))
Features

