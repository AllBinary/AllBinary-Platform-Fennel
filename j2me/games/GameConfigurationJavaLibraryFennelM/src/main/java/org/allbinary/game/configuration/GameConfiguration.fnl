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
(var GameFeatureEvent (java_lazy "org.allbinary.game.configuration.event.GameFeatureEvent"))
(var GameFeatureEventHandler (java_lazy "org.allbinary.game.configuration.event.GameFeatureEventHandler"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var GameConfigurationSingleton (java_lazy "org.allbinary.game.configuration.GameConfigurationSingleton"))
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
(set GameConfiguration.__index GameConfiguration)
(set GameConfiguration.className "GameConfiguration")
(set GameConfiguration.javaClassName "org.allbinary.game.configuration.GameConfiguration")
(fn GameConfiguration._init_fields [self]
  (set self.name_f (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.defaultValue (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
  (set self.value GameConfiguration.MIN_VALUE)
  (set self.minValue self.defaultValue)
  (set self.maxValue self.defaultValue)
  (set self.modifiable (. (BooleanFactory.getInstance) "TRUE")))
(fn GameConfiguration._jinit [self name defaultValue minValue maxValue]
  (GameConfiguration._init_fields self)
  (self:setName name)
  (self:setDefaultValue defaultValue)
  (set self.value (self:getDefaultValue))
  (self:setMinValue minValue)
  (self:setMaxValue maxValue)
  (: (: (GameConfigurationSingleton.getInstance) "getHashtable") "put" (self:getName) self)
  self)
(fn GameConfiguration.new [...]
  (var self (setmetatable {} GameConfiguration))
  (GameConfiguration._jinit self ...)
  self)
(fn GameConfiguration.setValue [self value]
  (if (not (rawequal self.value value))
    (do
      (var oldValue self.value)
      (set self.value value)
      (: (GameFeatureEventHandler.getInstance) "fireEvent" (GameFeatureEvent.new self (tostring (: (: (: (: (: (StringMaker.new) "append" self.name_f) "append" " value: from: ") "appendint" (java_int ((. (require "allbinary_java") "number_value") oldValue "intValue"))) "append" " to ") "appendint" (java_int ((. (require "allbinary_java") "number_value") self.value "intValue")))))))))
(fn GameConfiguration.getValue [self]
  self.value)
(fn GameConfiguration.setMaxValue [self maxValue]
  (set self.maxValue maxValue))
(fn GameConfiguration.getMaxValue [self]
  self.maxValue)
(fn GameConfiguration.setMinValue [self minValue]
  (set self.minValue minValue))
(fn GameConfiguration.getMinValue [self]
  self.minValue)
(fn GameConfiguration.setName [self name]
  (set self.name_f name))
(fn GameConfiguration.getName [self]
  self.name_f)
(fn GameConfiguration.setDefaultValue [self defaultValue]
  (set self.defaultValue defaultValue))
(fn GameConfiguration.getDefaultValue [self]
  self.defaultValue)
(fn GameConfiguration.setDefault [self]
  (self:setValue (self:getDefaultValue))
  (values))
(fn GameConfiguration.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Name: ")
  (stringBuffer:append self.name_f)
  (stringBuffer:append " Min: ")
  (stringBuffer:appendint (java_int ((. (require "allbinary_java") "number_value") (self:getMinValue) "intValue")))
  (stringBuffer:append " Max: ")
  (stringBuffer:appendint (java_int ((. (require "allbinary_java") "number_value") (self:getMaxValue) "intValue")))
  (stringBuffer:append " Value: ")
  (stringBuffer:appendint (java_int ((. (require "allbinary_java") "number_value") (self:getValue) "intValue")))
  (stringBuffer:append " Default: ")
  (stringBuffer:appendint (java_int ((. (require "allbinary_java") "number_value") (self:getDefaultValue) "intValue")))
  (stringBuffer:append " Modifiable: ")
  (stringBuffer:appendboolean (self:isModifiable))
  (tostring stringBuffer))
(do
  (set GameConfiguration.__tostring (fn [self]
      (self:toString))))
(fn GameConfiguration.setModifiable [self modifiable]
  (set self.modifiable modifiable))
(fn GameConfiguration.isModifiable [self]
  self.modifiable)
(set GameConfiguration.MIN_VALUE (. (require "java.lang.Integer") "MIN_VALUE"))
GameConfiguration

