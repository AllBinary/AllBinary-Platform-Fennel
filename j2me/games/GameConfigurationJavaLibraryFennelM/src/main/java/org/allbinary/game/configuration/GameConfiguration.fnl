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
(var GameConfiguration {})
(tset package.loaded "org.allbinary.game.configuration.GameConfiguration" GameConfiguration)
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
(var GameFeatureEvent (java_lazy "org.allbinary.game.configuration.event.GameFeatureEvent"))
(var GameFeatureEventHandler (java_lazy "org.allbinary.game.configuration.event.GameFeatureEventHandler"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var GameConfigurationSingleton (java_lazy "org.allbinary.game.configuration.GameConfigurationSingleton"))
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
(set GameConfiguration.__index GameConfiguration)
(set GameConfiguration.className "GameConfiguration")
(set GameConfiguration.javaClassName "org.allbinary.game.configuration.GameConfiguration")
(fn GameConfiguration._init_fields [self]
  (set self.name_f_pGameConfiguration (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.defaultValue_pGameConfiguration (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
  (set self.value_pGameConfiguration GameConfiguration.MIN_VALUE)
  (set self.minValue_pGameConfiguration self.defaultValue_pGameConfiguration)
  (set self.maxValue_pGameConfiguration self.defaultValue_pGameConfiguration)
  (set self.modifiable_pGameConfiguration (. (BooleanFactory.getInstance) "TRUE")))
(fn GameConfiguration._jinit [self name defaultValue minValue maxValue]
  (GameConfiguration._init_fields self)
  (self:setName name)
  (self:setDefaultValue defaultValue)
  (set self.value_pGameConfiguration (self:getDefaultValue))
  (self:setMinValue minValue)
  (self:setMaxValue maxValue)
  (: (: (GameConfigurationSingleton.getInstance) "getHashtable") "put" (self:getName) self)
  self)
(fn GameConfiguration.new [...]
  (var self (setmetatable {} GameConfiguration))
  (GameConfiguration._jinit self ...)
  self)
(fn GameConfiguration.setValue [self value]
  (if (not (rawequal self.value_pGameConfiguration value))
    (do
      (var oldValue self.value_pGameConfiguration)
      (set self.value_pGameConfiguration value)
      (: (GameFeatureEventHandler.getInstance) "fireEvent" (GameFeatureEvent.new self ((. (require "allbinary_java") "to_string") (: (: (: (: (: (StringMaker.new) "append" self.name_f_pGameConfiguration) "append" " value: from: ") "appendint" ((. (require "allbinary_java") "number_value") oldValue "intValue")) "append" " to ") "appendint" ((. (require "allbinary_java") "number_value") self.value_pGameConfiguration "intValue"))))))))
(fn GameConfiguration.getValue [self]
  self.value_pGameConfiguration)
(fn GameConfiguration.setMaxValue [self maxValue]
  (set self.maxValue_pGameConfiguration maxValue))
(fn GameConfiguration.getMaxValue [self]
  self.maxValue_pGameConfiguration)
(fn GameConfiguration.setMinValue [self minValue]
  (set self.minValue_pGameConfiguration minValue))
(fn GameConfiguration.getMinValue [self]
  self.minValue_pGameConfiguration)
(fn GameConfiguration.setName [self name]
  (set self.name_f_pGameConfiguration name))
(fn GameConfiguration.getName [self]
  self.name_f_pGameConfiguration)
(fn GameConfiguration.setDefaultValue [self defaultValue]
  (set self.defaultValue_pGameConfiguration defaultValue))
(fn GameConfiguration.getDefaultValue [self]
  self.defaultValue_pGameConfiguration)
(fn GameConfiguration.setDefault [self]
  (self:setValue (self:getDefaultValue))
  (values))
(fn GameConfiguration.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Name: ")
  (stringBuffer:append self.name_f_pGameConfiguration)
  (stringBuffer:append " Min: ")
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self:getMinValue) "intValue"))
  (stringBuffer:append " Max: ")
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self:getMaxValue) "intValue"))
  (stringBuffer:append " Value: ")
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self:getValue) "intValue"))
  (stringBuffer:append " Default: ")
  (stringBuffer:appendint ((. (require "allbinary_java") "number_value") (self:getDefaultValue) "intValue"))
  (stringBuffer:append " Modifiable: ")
  (stringBuffer:appendboolean (self:isModifiable))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set GameConfiguration.__tostring (fn [self]
      (self:toString))))
(fn GameConfiguration.setModifiable [self modifiable]
  (set self.modifiable_pGameConfiguration modifiable))
(fn GameConfiguration.isModifiable [self]
  self.modifiable_pGameConfiguration)
(set GameConfiguration.MIN_VALUE (. (require "java.lang.Integer") "MIN_VALUE"))
GameConfiguration

