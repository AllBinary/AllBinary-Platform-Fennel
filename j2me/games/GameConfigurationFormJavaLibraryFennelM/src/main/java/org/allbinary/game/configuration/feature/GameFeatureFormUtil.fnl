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
(var GameFeatureFormUtil {})
(tset package.loaded "org.allbinary.game.configuration.feature.GameFeatureFormUtil" GameFeatureFormUtil)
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
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var MIDPUtil (java_lazy "org.allbinary.MIDPUtil"))
(var GameConfigurationGauge (java_lazy "org.allbinary.game.configuration.GameConfigurationGauge"))
(var GameConfigurationUtil (java_lazy "org.allbinary.game.configuration.GameConfigurationUtil"))
(var CommandForm (java_lazy "org.allbinary.graphics.displayable.screen.CommandForm"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
(var Feature (java_lazy "org.allbinary.game.configuration.feature.Feature"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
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
(set GameFeatureFormUtil.__index GameFeatureFormUtil)
(set GameFeatureFormUtil.className "GameFeatureFormUtil")
(set GameFeatureFormUtil.javaClassName "org.allbinary.game.configuration.feature.GameFeatureFormUtil")
(fn GameFeatureFormUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.meUtil (MIDPUtil.getInstance)))
(fn GameFeatureFormUtil._jinit [self]
  (GameFeatureFormUtil._init_fields self)
  self)
(fn GameFeatureFormUtil.new []
  (GameFeatureFormUtil._jinit (setmetatable {} GameFeatureFormUtil)))
(fn GameFeatureFormUtil.getInstance []
  GameFeatureFormUtil.instance_f)
(fn GameFeatureFormUtil.getChoiceGroup [self hashtable name option]
  (var stringMaker (StringMaker.new))
  (var choiceGroup (ChoiceGroup.new name option (: (StringUtil.getInstance) "getArrayInstance") NullImage.NULL_IMAGE_ARRAY))
  (var list_jf (hashtable:get name))
  (var features (Features.getInstance))
  (var ADD_CHOICE ": Adding Choice: ")
  (var GET_CHOICE_GROUP "getChoiceGroup")
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (var gameFeature (. list_jf.objectArray (+ index 1)))
    (stringMaker:delete 0 (: stringMaker "length"))
    (self.logUtil:putF (tostring (: (: (stringMaker:append name) "append" ADD_CHOICE) "append" (tostring gameFeature))) self GET_CHOICE_GROUP)
    (choiceGroup:append (tostring gameFeature) NullImage.NULL_IMAGE)
    (if (features:isFeature gameFeature)
      (do
        (choiceGroup:setSelectedIndex index true))))
  choiceGroup)
(fn GameFeatureFormUtil.addChoiceGroup [self form hashtable option]
  (var stringMaker (StringMaker.new))
  (var ADDING_CHOICE_GROUP "Adding Choice Group: ")
  (var ADD_CHOICE_GROUP "addChoiceGroup")
  (var size (hashtable:size))
  (var objectArray (: (HashtableUtil.getInstance) "getKeysAsArray" hashtable))
  (var name nil)
  (for [index 0 (- size 1)]
    (set name (. objectArray (+ index 1)))
    (stringMaker:delete 0 (: stringMaker "length"))
    (self.logUtil:putF (tostring (: (stringMaker:append ADDING_CHOICE_GROUP) "append" name)) self ADD_CHOICE_GROUP)
    (self.meUtil:appendItem form (self:getChoiceGroup hashtable name option))))
(fn GameFeatureFormUtil.setDefault [self form]
  (var size (form:size))
  (for [index 0 (- size 1)]
    (var item (form:get index))
    (if (java_instanceof item GameConfigurationGauge)
      (do
        (: (GameConfigurationUtil.getInstance) "setDefault" item)) (java_instanceof item ChoiceGroup)
      (do
        (: (GameFeatureUtil.getInstance) "setDefault" item)))))
(set GameFeatureFormUtil.instance_f (GameFeatureFormUtil.new))
GameFeatureFormUtil

