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
(var GameFeatureUtil {})
(tset package.loaded "org.allbinary.game.configuration.feature.GameFeatureUtil" GameFeatureUtil)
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
(var Enumeration (java_lazy "java.util.Enumeration"))
(var ChoiceGroup (java_lazy "javax.microedition.lcdui.ChoiceGroup"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var EnumerationUtil (java_lazy "org.allbinary.util.EnumerationUtil"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
(var Feature (java_lazy "org.allbinary.game.configuration.feature.Feature"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureChoiceGroups (java_lazy "org.allbinary.game.configuration.feature.GameFeatureChoiceGroups"))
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
(set GameFeatureUtil.__index GameFeatureUtil)
(set GameFeatureUtil.className "GameFeatureUtil")
(set GameFeatureUtil.javaClassName "org.allbinary.game.configuration.feature.GameFeatureUtil")
(fn GameFeatureUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tsUtil (TsUtil.getInstance))
  (set self.enumerationUtil (EnumerationUtil.getInstance))
  (set self.ON_GAME_FEATURE_CHANGE "onGameFeatureChange")
  (set self.GAME_FEATURE_CHANGED "Game Feature Changed: "))
(fn GameFeatureUtil._jinit [self]
  (GameFeatureUtil._init_fields self)
  self)
(fn GameFeatureUtil.new []
  (GameFeatureUtil._jinit (setmetatable {} GameFeatureUtil)))
(fn GameFeatureUtil.getInstance []
  GameFeatureUtil.instance_f)
(fn GameFeatureUtil.setDefault [self choiceGroup]
  (var stringBuffer (StringMaker.new))
  (var METHOD_NAME "setDefault")
  (var SELECTED_ARRAY_RETURN "selectedArray_return[")
  (var SELECTED_SEP "] = ")
  (var selectedArray_return (java_new_array false (choiceGroup:size)))
  (var total (choiceGroup:getSelectedFlags selectedArray_return))
  (stringBuffer:append "Multiple Total Choices: ")
  (stringBuffer:appendint total)
  (self.logUtil:putF (tostring stringBuffer) self METHOD_NAME)
  (var features (Features.getInstance))
  (for [index 0 (- (or selectedArray_return.n (length selectedArray_return)) 1)]
    (var isSelected (. selectedArray_return (+ index 1)))
    (stringBuffer:delete 0 (: stringBuffer "length"))
    (stringBuffer:append SELECTED_ARRAY_RETURN)
    (stringBuffer:appendint index)
    (stringBuffer:append SELECTED_SEP)
    (stringBuffer:appendboolean isSelected)
    (self.logUtil:putF (tostring stringBuffer) self METHOD_NAME)
    (var selectedChoiceLabel (choiceGroup:getString index))
    (var gameFeature (Feature.getInstance selectedChoiceLabel))
    (if (features:isDefault gameFeature)
      (do
        (features:add gameFeature)
        (choiceGroup:setSelectedIndex index true))
      (do
        (features:remove gameFeature)
        (choiceGroup:setSelectedIndex index false)))))
(fn GameFeatureUtil.updateMultiple [self choiceGroup]
  (var stringBuffer (StringMaker.new))
  (var METHOD_NAME "updateMultiple")
  (var SELECTED_ARRAY_RETURN "selectedArray_return[")
  (var SELECTED_SEP "] = ")
  (var selectedArray_return (java_new_array false (choiceGroup:size)))
  (var total (choiceGroup:getSelectedFlags selectedArray_return))
  (stringBuffer:append "Multiple Total Choices: ")
  (stringBuffer:appendint total)
  (self.logUtil:putF (tostring stringBuffer) self METHOD_NAME)
  (var features (Features.getInstance))
  (for [index 0 (- (or selectedArray_return.n (length selectedArray_return)) 1)]
    (var isSelected (. selectedArray_return (+ index 1)))
    (stringBuffer:delete 0 (: stringBuffer "length"))
    (stringBuffer:append SELECTED_ARRAY_RETURN)
    (stringBuffer:appendint index)
    (stringBuffer:append SELECTED_SEP)
    (stringBuffer:appendboolean isSelected)
    (self.logUtil:putF (tostring stringBuffer) self METHOD_NAME)
    (var selectedChoiceLabel (choiceGroup:getString index))
    (var gameFeature (Feature.getInstance selectedChoiceLabel))
    (if (and (not isSelected) (features:isFeature gameFeature))
      (do
        (features:remove gameFeature)) (and isSelected (not (pick-values 1 (features:isFeature gameFeature))))
      (do
        (features:add gameFeature)))))
(fn GameFeatureUtil.updateExclusiveForChoiceGroup [self choiceGroup]
  (var stringBuffer (StringMaker.new))
  (var METHOD_NAME "updateExclusive")
  (var SELECTED_ARRAY_RETURN "selectedArray_return[")
  (var SELECTED_SEP "] = ")
  (var selectedArray_return (java_new_array false (choiceGroup:size)))
  (var total (choiceGroup:getSelectedFlags selectedArray_return))
  (stringBuffer:append "Exclusive Total Choices: 1==")
  (stringBuffer:appendint total)
  (self.logUtil:putF (tostring stringBuffer) self METHOD_NAME)
  (for [index 0 (- (or selectedArray_return.n (length selectedArray_return)) 1)]
    (var isSelected (. selectedArray_return (+ index 1)))
    (stringBuffer:delete 0 (: stringBuffer "length"))
    (stringBuffer:append SELECTED_ARRAY_RETURN)
    (stringBuffer:appendint index)
    (stringBuffer:append SELECTED_SEP)
    (stringBuffer:appendboolean isSelected)
    (self.logUtil:putF (tostring stringBuffer) self METHOD_NAME)
    (if isSelected
      (do
        (var selectedChoiceLabel (choiceGroup:getString index))
        (self:updateExclusive selectedChoiceLabel)))))
(fn GameFeatureUtil.isExclusive [self itemLabel]
  (var jf_ret_21 false)
  (var jf_val_21 nil)
  (var enumeration (: (: (GameFeatureChoiceGroups.getExclusiveInstance) "get") "keys"))
  (var name nil)
  (while (and (not jf_ret_21) (self.enumerationUtil:hasMoreElements enumeration))
    (set name (self.enumerationUtil:nextElement enumeration))
    (if (rawequal (self.tsUtil:compareTo itemLabel name) 0)
      (do
        (set jf_ret_21 true) (set jf_val_21 true))))
  (if jf_ret_21 jf_val_21
    (do
    false)))
(fn GameFeatureUtil.updateExclusive [self selectedChoiceLabel]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "ITEM_LABEL")) "append" selectedChoiceLabel)) self "updateExclusive")
  (var gameFeature (Feature.getInstance selectedChoiceLabel))
  (var hashtable (: (GameFeatureChoiceGroups.getExclusiveInstance) "get"))
  (var objectArray (: (HashtableUtil.getInstance) "getKeysAsArray" hashtable))
  (var basicArrayList nil)
  (var anyType nil)
  (var size (or objectArray.n (length objectArray)))
  (for [index 0 (- size 1)]
    (set anyType (. objectArray (+ index 1)))
    (set basicArrayList (hashtable:get anyType))
    (self:updateExclusiveList gameFeature basicArrayList)))
(fn GameFeatureUtil.updateExclusiveList [self gameFeature list_jf]
  (if (list_jf:contains gameFeature)
    (do
      (var features (Features.getInstance))
      (var addIndex (list_jf:indexOf gameFeature))
      (var size (list_jf:size))
      (for [index 0 (- size 1)]
        (if (not (rawequal addIndex index))
          (do
            (features:remove (. list_jf.objectArray (+ index 1))))
          (do
            (features:add (. list_jf.objectArray (+ index 1)))))))))
(set GameFeatureUtil.instance_f (GameFeatureUtil.new))
GameFeatureUtil

