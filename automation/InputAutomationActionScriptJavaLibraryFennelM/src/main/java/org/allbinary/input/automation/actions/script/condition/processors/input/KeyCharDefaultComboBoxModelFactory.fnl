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
;; package org.allbinary.input.automation.actions.script.condition.processors.input
(var KeyCharDefaultComboBoxModelFactory {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory" KeyCharDefaultComboBoxModelFactory)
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
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var KeyStroke (java_lazy "javax.swing.KeyStroke"))
(var KeyStrokeMap (java_lazy "abbot.tester.KeyStrokeMap"))
(var KeySingletonFactory (java_lazy "org.allbinary.input.KeySingletonFactory"))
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
(set KeyCharDefaultComboBoxModelFactory.__index KeyCharDefaultComboBoxModelFactory)
(set KeyCharDefaultComboBoxModelFactory.className "KeyCharDefaultComboBoxModelFactory")
(set KeyCharDefaultComboBoxModelFactory.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory")
(fn KeyCharDefaultComboBoxModelFactory._jinit [self]
  self)
(fn KeyCharDefaultComboBoxModelFactory.new [...]
  (var self (setmetatable {} KeyCharDefaultComboBoxModelFactory))
  (KeyCharDefaultComboBoxModelFactory._jinit self ...)
  self)
(fn KeyCharDefaultComboBoxModelFactory.getInstance []
  (var defaultComboBoxModel (DefaultComboBoxModel.new))
  (var keyArray (KeySingletonFactory.getArray))
  (for [index 0 (- (or keyArray.n (length keyArray)) 1)]
    (var nextKey (. keyArray (+ index 1)))
    (var keyStroke (KeyStroke.getKeyStroke ((. (require "allbinary_java") "number_value") nextKey "intValue") 0))
    (var keyChar (KeyStrokeMap.getChar keyStroke))
    (defaultComboBoxModel:addElement (tostring keyChar)))
  defaultComboBoxModel)
KeyCharDefaultComboBoxModelFactory

