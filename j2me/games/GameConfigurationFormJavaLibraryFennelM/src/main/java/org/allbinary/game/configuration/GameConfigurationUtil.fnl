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
;; package org.allbinary.game.configuration
(var GameConfigurationUtil {})
(tset package.loaded "org.allbinary.game.configuration.GameConfigurationUtil" GameConfigurationUtil)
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
(var Item (java_lazy "javax.microedition.lcdui.Item"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GameConfiguration (java_lazy "org.allbinary.game.configuration.GameConfiguration"))
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var GameConfigurationGauge (java_lazy "org.allbinary.game.configuration.GameConfigurationGauge"))
(var GameConfigurationSingleton (java_lazy "org.allbinary.game.configuration.GameConfigurationSingleton"))
(var GameOptionsForm (java_lazy "org.allbinary.game.configuration.GameOptionsForm"))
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
(set GameConfigurationUtil.__index GameConfigurationUtil)
(set GameConfigurationUtil.className "GameConfigurationUtil")
(set GameConfigurationUtil.javaClassName "org.allbinary.game.configuration.GameConfigurationUtil")
(fn GameConfigurationUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pGameConfigurationUtil (CommonStrings.getInstance))
  (set self.GAUGE_UPDATE_pGameConfigurationUtil "Gauge Update: ")
  (set self.FROM_pGameConfigurationUtil " from: ")
  (set self.TO_pGameConfigurationUtil " to: ")
  (set self.COMPETITION_VALUE_pGameConfigurationUtil 1))
(fn GameConfigurationUtil._jinit [self]
  (GameConfigurationUtil._init_fields self)
  self)
(fn GameConfigurationUtil.new []
  (GameConfigurationUtil._jinit (setmetatable {} GameConfigurationUtil)))
(fn GameConfigurationUtil.getInstance []
  GameConfigurationUtil.instance_f)
(fn GameConfigurationUtil.change [self gameOptionsForm gauge]
  (self:update gauge)
  (var gameConfigurationSingleton (GameConfigurationSingleton.getInstance))
  (var gameConfiguration (gameConfigurationSingleton:getInstanceByName (gauge:getLabel)))
  (self:updateChallange gameOptionsForm gameConfiguration)
  (values))
(fn GameConfigurationUtil.update [self gauge]
  (var gameConfigurationSingleton (GameConfigurationSingleton.getInstance))
  (var gameConfiguration (gameConfigurationSingleton:getInstanceByName (gauge:getLabel)))
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var value (smallIntegerSingletonFactory:getAt (- (band (+ (+ (gauge:getValue) ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.GAUGE_UPDATE_pGameConfigurationUtil)
  (stringBuffer:append (gameConfiguration:getName))
  (stringBuffer:append self.FROM_pGameConfigurationUtil)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (gameConfiguration:getValue) "intValue"))
  (stringBuffer:append self.TO_pGameConfigurationUtil)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") value "intValue"))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings_pGameConfigurationUtil.UPDATE)
  (gameConfiguration:setValue value)
  (values))
(fn GameConfigurationUtil.setDefault [self gauge]
  (var gameConfigurationSingleton (GameConfigurationSingleton.getInstance))
  (var gameConfiguration (gameConfigurationSingleton:getInstanceByName (gauge:getLabel)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Gauge Default: ")
  (stringBuffer:append (gameConfiguration:getName))
  (stringBuffer:append self.TO_pGameConfigurationUtil)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (gameConfiguration:getDefaultValue) "intValue"))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "setDefault")
  (gauge:setValue (- (band (+ (- ((. (require "allbinary_java") "number_value") (gameConfiguration:getDefaultValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (gameConfiguration:setValue (gameConfiguration:getDefaultValue))
  (values))
(fn GameConfigurationUtil.updateChallange [self gameOptionsForm gameConfiguration]
  (var gameConfigurationSingleton (GameConfigurationSingleton.getInstance))
  (var gameConfigurationCentral (GameConfigurationCentral.getInstance))
  (if (rawequal gameConfiguration gameConfigurationCentral.CHALLENGE_LEVEL)
    (do
      (self.logUtil:putF self.commonStrings_pGameConfigurationUtil.START self "updateChallange")
      (gameConfigurationCentral.COLLIDE_DAMAGE:setValue (gameConfiguration:getValue))
      (gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL:setValue (gameConfiguration:getValue))
      (gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL:setValue (gameConfiguration:getValue))
      (gameConfigurationCentral.SPEED_CHALLENGE_LEVEL:setValue (gameConfiguration:getValue))
      (var size (gameOptionsForm:size))
      (for [index 0 (- size 1)]
        (var item (gameOptionsForm:get index))
        (if (java_instanceof item GameConfigurationGauge)
          (do
            (var gauge item)
            (var name (item:getLabel))
            (var nextGameConfiguration (gameConfigurationSingleton:getInstanceByName name))
            (if (rawequal nextGameConfiguration gameConfigurationCentral.COLLIDE_DAMAGE)
              (do
                (gauge:setValue (- (band (+ (- ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.COLLIDE_DAMAGE:getValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))) (rawequal nextGameConfiguration gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL)
              (do
                (gauge:setValue (- (band (+ (- ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL:getValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))) (rawequal nextGameConfiguration gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL)
              (do
                (gauge:setValue (- (band (+ (- ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL:getValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))) (rawequal nextGameConfiguration gameConfigurationCentral.SPEED_CHALLENGE_LEVEL)
              (do
                (gauge:setValue (- (band (+ (- ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.SPEED_CHALLENGE_LEVEL:getValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))))))))))
(fn GameConfigurationUtil.updateCompetitionValue [self]
  (self.logUtil:putF self.commonStrings_pGameConfigurationUtil.START self "updateCompetitionValue")
  (var gameConfigurationCentral (GameConfigurationCentral.getInstance))
  (set self.COMPETITION_VALUE_pGameConfigurationUtil (- (band (+ (+ (+ (+ ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.COLLIDE_DAMAGE:getValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL:getValue) "intValue")) ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL:getValue) "intValue")) ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.SPEED_CHALLENGE_LEVEL:getValue) "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.COMPETITION_VALUE_pGameConfigurationUtil (// self.COMPETITION_VALUE_pGameConfigurationUtil (lshift 1 (band 2 31)))))
(fn GameConfigurationUtil.getCompetitionValue [self]
  self.COMPETITION_VALUE_pGameConfigurationUtil)
(set GameConfigurationUtil.instance_f (GameConfigurationUtil.new))
GameConfigurationUtil

