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
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_8) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_8 true) (set jf_val_8 true))))))
      (when (not jf_ret_8)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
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
(set GameFeatureFormUtil.__index GameFeatureFormUtil)
(set GameFeatureFormUtil.className "GameFeatureFormUtil")
(set GameFeatureFormUtil.javaClassName "org.allbinary.game.configuration.feature.GameFeatureFormUtil")
(fn GameFeatureFormUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.meUtil_pGameFeatureFormUtil (MIDPUtil.getInstance)))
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
    (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (stringMaker:append name) "append" ADD_CHOICE) "append" ((. (require "allbinary_java") "to_string") gameFeature))) self GET_CHOICE_GROUP)
    (choiceGroup:append ((. (require "allbinary_java") "to_string") gameFeature) NullImage.NULL_IMAGE)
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
    (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (stringMaker:append ADDING_CHOICE_GROUP) "append" name)) self ADD_CHOICE_GROUP)
    (self.meUtil_pGameFeatureFormUtil:appendItem form (self:getChoiceGroup hashtable name option))))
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

