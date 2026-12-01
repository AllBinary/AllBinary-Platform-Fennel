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
(var GameConfigurationTextInput {})
(tset package.loaded "org.allbinary.game.configuration.GameConfigurationTextInput" GameConfigurationTextInput)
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
(var TextField (java_lazy "javax.microedition.lcdui.TextField"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set GameConfigurationTextInput.__index GameConfigurationTextInput)
(set GameConfigurationTextInput.className "GameConfigurationTextInput")
(set GameConfigurationTextInput.javaClassName "org.allbinary.game.configuration.GameConfigurationTextInput")
(fn GameConfigurationTextInput._init_fields [self]
  (set self.label (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.text (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn GameConfigurationTextInput._jinit [self label text]
  (GameConfigurationTextInput._init_fields self)
  (self:setText text)
  (self:setLabel label)
  (GameConfigurationTextInput.hashtable:put (self:getLabel) self)
  self)
(fn GameConfigurationTextInput.new [...]
  (var self (setmetatable {} GameConfigurationTextInput))
  (GameConfigurationTextInput._jinit self ...)
  self)
(fn GameConfigurationTextInput.update [textField]
  (var anyType (textField:getLabel))
  (var gameConfigurationTextInput (GameConfigurationTextInput.hashtable:get anyType))
  (gameConfigurationTextInput:setText (textField:getString))
  (values))
(fn GameConfigurationTextInput.setText [self text]
  (set self.text text))
(fn GameConfigurationTextInput.getText [self]
  self.text)
(fn GameConfigurationTextInput.setLabel [self label]
  (set self.label label))
(fn GameConfigurationTextInput.getLabel [self]
  self.label)
(fn GameConfigurationTextInput.getHashtable []
  GameConfigurationTextInput.hashtable)
(set GameConfigurationTextInput.hashtable (: (StdUtil.getInstance) "createHashtable"))
(set GameConfigurationTextInput.SIMULATOR_IP (GameConfigurationTextInput.new "IP: " "192.168.1.3"))
(set GameConfigurationTextInput.SIMULATOR_PORT (GameConfigurationTextInput.new "Port: " "8010"))
GameConfigurationTextInput

