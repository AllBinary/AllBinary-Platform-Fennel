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
(var GameFeatureItemStateListener {})
(tset package.loaded "org.allbinary.game.configuration.feature.GameFeatureItemStateListener" GameFeatureItemStateListener)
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
(var ChoiceGroup (java_lazy "javax.microedition.lcdui.ChoiceGroup"))
(var Item (java_lazy "javax.microedition.lcdui.Item"))
(var ItemStateListener (java_lazy "javax.microedition.lcdui.ItemStateListener"))
(var GameConfigurationGauge (java_lazy "org.allbinary.game.configuration.GameConfigurationGauge"))
(var GameConfigurationUtil (java_lazy "org.allbinary.game.configuration.GameConfigurationUtil"))
(var GameOptionsForm (java_lazy "org.allbinary.game.configuration.GameOptionsForm"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var GameFeature (java_lazy "org.allbinary.game.configuration.feature.GameFeature"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var GameFeatureUtil (java_lazy "org.allbinary.game.configuration.feature.GameFeatureUtil"))
(fn java_instanceof [object class]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_6) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_6 true) (set jf_val_6 true)))
    (when (not jf_ret_6)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_6 jf_val_6
    (do
    false)))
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
(set GameFeatureItemStateListener.__index GameFeatureItemStateListener)
(set GameFeatureItemStateListener.className "GameFeatureItemStateListener")
(set GameFeatureItemStateListener.javaClassName "org.allbinary.game.configuration.feature.GameFeatureItemStateListener")
(set GameFeatureItemStateListener.java_implements " ItemStateListener ")
(do
  (set GameFeatureItemStateListener.java_interfaces (fn []
      [ItemStateListener])))
(fn GameFeatureItemStateListener._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.gameOptionsForm nil)
    (do
      (set self.gameOptionsForm nil))))
(fn GameFeatureItemStateListener._jinit [self gameOptionsForm]
  (GameFeatureItemStateListener._init_fields self)
  (set self.gameOptionsForm gameOptionsForm)
  (var gameFeatureFactory (GameFeatureFactory.getInstance))
  (GameFeatureItemStateListener.add gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
  (GameFeatureItemStateListener.add gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
  (GameFeatureItemStateListener.add gameFeatureFactory.DAMAGE_FLOATERS)
  (GameFeatureItemStateListener.add gameFeatureFactory.DROPPED_ITEMS)
  (GameFeatureItemStateListener.add gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)
  (GameFeatureItemStateListener.add gameFeatureFactory.HEALTH_BARS)
  (GameFeatureItemStateListener.add gameFeatureFactory.SOUND)
  (GameFeatureItemStateListener.add gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
  self)
(fn GameFeatureItemStateListener.new [...]
  (var self (setmetatable {} GameFeatureItemStateListener))
  (GameFeatureItemStateListener._jinit self ...)
  self)
(fn GameFeatureItemStateListener.add [gameFeature]
  (if (not (pick-values 1 (GameFeatureItemStateListener.toggleList:contains gameFeature)))
    (do
      (GameFeatureItemStateListener.toggleList:add gameFeature))))
(fn GameFeatureItemStateListener.itemStateChanged [self item]
  (var (try_ok try_error try_value) (pcall (fn []
      (var itemLabel (item:getLabel))
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "ITEM_LABEL")) "append" itemLabel)) self "itemStateChanged")
      (if (java_instanceof item GameConfigurationGauge)
        (do
          (: (GameConfigurationUtil.getInstance) "change" self.gameOptionsForm item)) (java_instanceof item ChoiceGroup)
        (do
          (var gameFeatureUtil (GameFeatureUtil.getInstance))
          (if (gameFeatureUtil:isExclusive itemLabel)
            (do
              (gameFeatureUtil:updateExclusiveForChoiceGroup item))
            (do
              (gameFeatureUtil:updateMultiple item))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self "itemStateChanged" e))))
(set GameFeatureItemStateListener.toggleList (BasicArrayListD.new))
GameFeatureItemStateListener

