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
(set GameFeatureItemStateListener.__index GameFeatureItemStateListener)
(set GameFeatureItemStateListener.className "GameFeatureItemStateListener")
(set GameFeatureItemStateListener.javaClassName "org.allbinary.game.configuration.feature.GameFeatureItemStateListener")
(set GameFeatureItemStateListener.java_implements " ItemStateListener ")
(do
  (set GameFeatureItemStateListener.java_interfaces (fn []
      [ItemStateListener])))
(fn GameFeatureItemStateListener._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.gameOptionsForm_pGameFeatureItemStateListener nil)
    (do
      (set self.gameOptionsForm_pGameFeatureItemStateListener nil))))
(fn GameFeatureItemStateListener._jinit [self gameOptionsForm]
  (GameFeatureItemStateListener._init_fields self)
  (set self.gameOptionsForm_pGameFeatureItemStateListener gameOptionsForm)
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
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "ITEM_LABEL")) "append" itemLabel)) self "itemStateChanged")
      (if (java_instanceof item GameConfigurationGauge)
        (do
          (: (GameConfigurationUtil.getInstance) "change" self.gameOptionsForm_pGameFeatureItemStateListener item)) (java_instanceof item ChoiceGroup)
        (do
          (var gameFeatureUtil (GameFeatureUtil.getInstance))
          (if (gameFeatureUtil:isExclusive itemLabel)
            (do
              (gameFeatureUtil:updateExclusiveForChoiceGroup item))
            (do
              (gameFeatureUtil:updateMultiple item))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "itemStateChanged" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(set GameFeatureItemStateListener.toggleList (BasicArrayListD.new))
GameFeatureItemStateListener

