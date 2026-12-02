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
;; package org.allbinary.game.configuration.event
(var BaseChangedGameFeatureListener {})
(tset package.loaded "org.allbinary.game.configuration.event.BaseChangedGameFeatureListener" BaseChangedGameFeatureListener)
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
(var Feature (java_lazy "org.allbinary.game.configuration.feature.Feature"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureUtil (java_lazy "org.allbinary.game.configuration.feature.GameFeatureUtil"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var GameFeatureListenerInterface (require "org.allbinary.game.configuration.event.GameFeatureListenerInterface"))
(var GameFeatureEvent (java_lazy "org.allbinary.game.configuration.event.GameFeatureEvent"))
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
(set BaseChangedGameFeatureListener.__index BaseChangedGameFeatureListener)
(set BaseChangedGameFeatureListener.className "BaseChangedGameFeatureListener")
(set BaseChangedGameFeatureListener.javaClassName "org.allbinary.game.configuration.event.BaseChangedGameFeatureListener")
(set BaseChangedGameFeatureListener.java_implements " GameFeatureListenerInterface ")
(do
  (set BaseChangedGameFeatureListener.java_interfaces (fn []
      [GameFeatureListenerInterface])))
(fn BaseChangedGameFeatureListener._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.gameFeatureUtil (GameFeatureUtil.getInstance))
  (tset self "list" (BasicArrayListD.new))
  (set self.changed true))
(fn BaseChangedGameFeatureListener._jinit [self]
  (BaseChangedGameFeatureListener._init_fields self)
  self)
(fn BaseChangedGameFeatureListener.new []
  (BaseChangedGameFeatureListener._jinit (setmetatable {} BaseChangedGameFeatureListener)))
(fn BaseChangedGameFeatureListener.onEvent [self eventObject]
  (ForcedLogUtil.log (. (CommonStrings.getInstance) "NOT_IMPLEMENTED") self)
  (values))
(fn BaseChangedGameFeatureListener.onGameFeatureChange [self gameFeatureEvent]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.gameFeatureUtil.GAME_FEATURE_CHANGED) "append" (gameFeatureEvent:getWhatChanged))) self self.gameFeatureUtil.ON_GAME_FEATURE_CHANGE)
  (: (. self "list") "add" (gameFeatureEvent:getGameOption))
  (self:setChanged true)
  (values))
(fn BaseChangedGameFeatureListener.add [self gameFeature]
  (: (. self "list") "add" gameFeature)
  (values))
(fn BaseChangedGameFeatureListener.remove [self gameFeature]
  (: (. self "list") "remove" gameFeature)
  (values))
(fn BaseChangedGameFeatureListener.setChanged [self initialized]
  (set self.changed initialized)
  (if (not (pick-values 1 (self:isChanged)))
    (do
      (: (. self "list") "clear"))))
(fn BaseChangedGameFeatureListener.isChangedFeature [self gameFeature]
  (var isChanged (: (. self "list") "contains" gameFeature))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "GameFeature: ")
  (stringBuffer:append (: (StringUtil.getInstance) "toString" gameFeature))
  (stringBuffer:append " isFeature: ")
  (stringBuffer:appendboolean (: (Features.getInstance) "isFeature" gameFeature))
  (stringBuffer:append " isChanged: ")
  (stringBuffer:appendboolean isChanged)
  (self.logUtil:putF (tostring stringBuffer) self "isChanged")
  isChanged)
(fn BaseChangedGameFeatureListener.isChanged [self]
  self.changed)
BaseChangedGameFeatureListener

