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
(var GameConfigurationCentral {})
(tset package.loaded "org.allbinary.game.configuration.GameConfigurationCentral" GameConfigurationCentral)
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
(var GameConfigurationPersistanceSingleton (java_lazy "org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton"))
(var KeyValuePersistance (java_lazy "org.allbinary.game.configuration.persistance.KeyValuePersistance"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var GameConfiguration (java_lazy "org.allbinary.game.configuration.GameConfiguration"))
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
(set GameConfigurationCentral.__index GameConfigurationCentral)
(set GameConfigurationCentral.className "GameConfigurationCentral")
(set GameConfigurationCentral.javaClassName "org.allbinary.game.configuration.GameConfigurationCentral")
(fn GameConfigurationCentral._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.SCALE nil)
    (do
      (set self.SCALE nil)))
  (if (= self.ORIENTATION nil)
    (do
      (set self.ORIENTATION nil)))
  (if (= self.SENSOR_UPDATE_RATE nil)
    (do
      (set self.SENSOR_UPDATE_RATE nil)))
  (if (= self.VIBRATION nil)
    (do
      (set self.VIBRATION nil)))
  (if (= self.CHALLENGE_LEVEL nil)
    (do
      (set self.CHALLENGE_LEVEL nil)))
  (if (= self.COLLIDE_DAMAGE nil)
    (do
      (set self.COLLIDE_DAMAGE nil)))
  (if (= self.DURABILITY_CHALLENGE_LEVEL nil)
    (do
      (set self.DURABILITY_CHALLENGE_LEVEL nil)))
  (if (= self.SPEED_CHALLENGE_LEVEL nil)
    (do
      (set self.SPEED_CHALLENGE_LEVEL nil)))
  (if (= self.ATTACK_CHALLENGE_LEVEL nil)
    (do
      (set self.ATTACK_CHALLENGE_LEVEL nil)))
  (if (= self.CONTROL_LEVEL nil)
    (do
      (set self.CONTROL_LEVEL nil)))
  (if (= self.PLAYER_INPUT_WAIT nil)
    (do
      (set self.PLAYER_INPUT_WAIT nil)))
  (if (= self.SPEED nil)
    (do
      (set self.SPEED nil)))
  (if (= self.SOUND_VOLUME nil)
    (do
      (set self.SOUND_VOLUME nil)))
  (if (= self.MAX_GAME_OBJECTS nil)
    (do
      (set self.MAX_GAME_OBJECTS nil)))
  (if (= self.MAX_LAYERS nil)
    (do
      (set self.MAX_LAYERS nil)))
  (set self.gameControlFidelity_pGameConfigurationCentral 36))
(fn GameConfigurationCentral.getInstance []
  (if (rawequal GameConfigurationCentral.SINGLETON (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set GameConfigurationCentral.SINGLETON (GameConfigurationCentral.new))))
  GameConfigurationCentral.SINGLETON)
(fn GameConfigurationCentral._jinit [self]
  (GameConfigurationCentral._init_fields self)
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (set self.SCALE (GameConfiguration.new "Scale" (smallIntegerSingletonFactory:getAt 2) (smallIntegerSingletonFactory:getAt 2) (smallIntegerSingletonFactory:getAt 3)))
  (set self.ORIENTATION (GameConfiguration.new "Orientation" (smallIntegerSingletonFactory:getAt 0) (smallIntegerSingletonFactory:getAt 0) (smallIntegerSingletonFactory:getAt 8)))
  (set self.SENSOR_UPDATE_RATE (GameConfiguration.new "Sensor Update Rate" (smallIntegerSingletonFactory:getAt 0) (smallIntegerSingletonFactory:getAt 0) (smallIntegerSingletonFactory:getAt 3)))
  (set self.VIBRATION (GameConfiguration.new "Vibration" (smallIntegerSingletonFactory:getAt 0) (smallIntegerSingletonFactory:getAt 0) (smallIntegerSingletonFactory:getAt 3)))
  (set self.CHALLENGE_LEVEL (GameConfiguration.new "Global Challenge Level" (smallIntegerSingletonFactory:getAt 3) (smallIntegerSingletonFactory:getAt 1) (smallIntegerSingletonFactory:getAt 10)))
  (set self.COLLIDE_DAMAGE (GameConfiguration.new "Collide Damage Challenge Level" (smallIntegerSingletonFactory:getAt 3) (smallIntegerSingletonFactory:getAt 1) (smallIntegerSingletonFactory:getAt 10)))
  (set self.DURABILITY_CHALLENGE_LEVEL (GameConfiguration.new "Enemy Durability Challenge Level" (smallIntegerSingletonFactory:getAt 3) (smallIntegerSingletonFactory:getAt 1) (smallIntegerSingletonFactory:getAt 10)))
  (set self.SPEED_CHALLENGE_LEVEL (GameConfiguration.new "Enemy Speed Challenge Level" (smallIntegerSingletonFactory:getAt 3) (smallIntegerSingletonFactory:getAt 1) (smallIntegerSingletonFactory:getAt 10)))
  (set self.ATTACK_CHALLENGE_LEVEL (GameConfiguration.new "Enemy Attack Challenge Level" (smallIntegerSingletonFactory:getAt 3) (smallIntegerSingletonFactory:getAt 1) (smallIntegerSingletonFactory:getAt 10)))
  (set self.CONTROL_LEVEL (GameConfiguration.new "Control Fidelity" (smallIntegerSingletonFactory:getAt 5) (smallIntegerSingletonFactory:getAt 1) (smallIntegerSingletonFactory:getAt 10)))
  (set self.PLAYER_INPUT_WAIT (GameConfiguration.new "Input Wait" (smallIntegerSingletonFactory:getAt 5) (smallIntegerSingletonFactory:getAt 1) (smallIntegerSingletonFactory:getAt 10)))
  (set self.SPEED (GameConfiguration.new "Game Speed (Device Specific)" (smallIntegerSingletonFactory:getAt 5) (smallIntegerSingletonFactory:getAt 1) (smallIntegerSingletonFactory:getAt 10)))
  (set self.SOUND_VOLUME (GameConfiguration.new "Sound Volume" (smallIntegerSingletonFactory:getAt 6) (smallIntegerSingletonFactory:getAt 0) (smallIntegerSingletonFactory:getAt 10)))
  (set self.MAX_GAME_OBJECTS (GameConfiguration.new "Max Game Objects" (smallIntegerSingletonFactory:getAt 20) (smallIntegerSingletonFactory:getAt 1) (smallIntegerSingletonFactory:getAt 50)))
  (set self.MAX_LAYERS (GameConfiguration.new "Max Layers" (smallIntegerSingletonFactory:getAt 20) (smallIntegerSingletonFactory:getAt 1) (smallIntegerSingletonFactory:getAt 50)))
  self)
(fn GameConfigurationCentral.new [...]
  (var self (setmetatable {} GameConfigurationCentral))
  (GameConfigurationCentral._jinit self ...)
  self)
(fn GameConfigurationCentral.load [self abeClientInformation]
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
      (var keyValuePersistance (GameConfigurationPersistanceSingleton.getInstance))
      (keyValuePersistance:clear)
      (keyValuePersistance:loadAll abeClientInformation)
      (var list_jf (keyValuePersistance:getIds))
      (if (> (list_jf:size) 0)
        (do
          (var hashtable (keyValuePersistance:get 0))
          (var anyType (self.SCALE:getName))
          (var value (hashtable:get anyType))
          (self.SCALE:setValue (smallIntegerSingletonFactory:getAt ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") value) "intValue"))))
        (do
          (self.logUtil:putF "No Game Configuration To Load" self commonStrings.LOAD))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.LOAD e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn GameConfigurationCentral.setGameControlFidelity [self gameControlFidelity]
  (set self.gameControlFidelity_pGameConfigurationCentral gameControlFidelity))
(fn GameConfigurationCentral.getGameControlFidelity [self]
  self.gameControlFidelity_pGameConfigurationCentral)
(fn GameConfigurationCentral.toString [self]
  (var stringBuffer (StringMaker.new))
  (var commonStrings (CommonSeps.getInstance))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.SCALE:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.SCALE:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.ORIENTATION:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.ORIENTATION:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.SENSOR_UPDATE_RATE:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.SENSOR_UPDATE_RATE:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.VIBRATION:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.VIBRATION:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.CHALLENGE_LEVEL:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.CHALLENGE_LEVEL:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.COLLIDE_DAMAGE:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.COLLIDE_DAMAGE:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.DURABILITY_CHALLENGE_LEVEL:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.DURABILITY_CHALLENGE_LEVEL:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.SPEED_CHALLENGE_LEVEL:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.SPEED_CHALLENGE_LEVEL:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.ATTACK_CHALLENGE_LEVEL:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.ATTACK_CHALLENGE_LEVEL:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.CONTROL_LEVEL:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.CONTROL_LEVEL:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.SPEED:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.SPEED:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.MAX_GAME_OBJECTS:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.MAX_GAME_OBJECTS:getValue) "intValue"))
  (stringBuffer:append commonStrings.COMMA_SEP)
  (stringBuffer:append (self.MAX_LAYERS:getName))
  (stringBuffer:append commonStrings.EQUALS)
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self.MAX_LAYERS:getValue) "intValue"))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set GameConfigurationCentral.__tostring (fn [self]
      (self:toString))))
(set GameConfigurationCentral.SINGLETON (. (NullUtil.getInstance) "NULL_OBJECT"))
GameConfigurationCentral

