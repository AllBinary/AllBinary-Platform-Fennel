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
(set GameConfigurationUtil.__index GameConfigurationUtil)
(set GameConfigurationUtil.className "GameConfigurationUtil")
(set GameConfigurationUtil.javaClassName "org.allbinary.game.configuration.GameConfigurationUtil")
(fn GameConfigurationUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.GAUGE_UPDATE "Gauge Update: ")
  (set self.FROM " from: ")
  (set self.TO " to: ")
  (set self.COMPETITION_VALUE 1))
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
  (var value (smallIntegerSingletonFactory:getAt (+ (gauge:getValue) ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue"))))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.GAUGE_UPDATE)
  (stringBuffer:append (gameConfiguration:getName))
  (stringBuffer:append self.FROM)
  (stringBuffer:appendint (java_int ((. (require "allbinary_java") "number_value") (gameConfiguration:getValue) "intValue")))
  (stringBuffer:append self.TO)
  (stringBuffer:appendint (java_int ((. (require "allbinary_java") "number_value") value "intValue")))
  (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.UPDATE)
  (gameConfiguration:setValue value)
  (values))
(fn GameConfigurationUtil.setDefault [self gauge]
  (var gameConfigurationSingleton (GameConfigurationSingleton.getInstance))
  (var gameConfiguration (gameConfigurationSingleton:getInstanceByName (gauge:getLabel)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Gauge Default: ")
  (stringBuffer:append (gameConfiguration:getName))
  (stringBuffer:append self.TO)
  (stringBuffer:appendint (java_int ((. (require "allbinary_java") "number_value") (gameConfiguration:getDefaultValue) "intValue")))
  (self.logUtil:putF (tostring stringBuffer) self "setDefault")
  (gauge:setValue (- ((. (require "allbinary_java") "number_value") (gameConfiguration:getDefaultValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue")))
  (gameConfiguration:setValue (gameConfiguration:getDefaultValue))
  (values))
(fn GameConfigurationUtil.updateChallange [self gameOptionsForm gameConfiguration]
  (var gameConfigurationSingleton (GameConfigurationSingleton.getInstance))
  (var gameConfigurationCentral (GameConfigurationCentral.getInstance))
  (if (rawequal gameConfiguration gameConfigurationCentral.CHALLENGE_LEVEL)
    (do
      (self.logUtil:putF self.commonStrings.START self "updateChallange")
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
                (gauge:setValue (- ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.COLLIDE_DAMAGE:getValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue")))) (rawequal nextGameConfiguration gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL)
              (do
                (gauge:setValue (- ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL:getValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue")))) (rawequal nextGameConfiguration gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL)
              (do
                (gauge:setValue (- ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL:getValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue")))) (rawequal nextGameConfiguration gameConfigurationCentral.SPEED_CHALLENGE_LEVEL)
              (do
                (gauge:setValue (- ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.SPEED_CHALLENGE_LEVEL:getValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfiguration:getMinValue) "intValue")))))))))))
(fn GameConfigurationUtil.updateCompetitionValue [self]
  (self.logUtil:putF self.commonStrings.START self "updateCompetitionValue")
  (var gameConfigurationCentral (GameConfigurationCentral.getInstance))
  (set self.COMPETITION_VALUE (+ (+ (+ ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.COLLIDE_DAMAGE:getValue) "intValue") ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL:getValue) "intValue")) ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL:getValue) "intValue")) ((. (require "allbinary_java") "number_value") (gameConfigurationCentral.SPEED_CHALLENGE_LEVEL:getValue) "intValue")))
  (set self.COMPETITION_VALUE (// self.COMPETITION_VALUE (lshift 1 2))))
(fn GameConfigurationUtil.getCompetitionValue [self]
  self.COMPETITION_VALUE)
(set GameConfigurationUtil.instance_f (GameConfigurationUtil.new))
GameConfigurationUtil

