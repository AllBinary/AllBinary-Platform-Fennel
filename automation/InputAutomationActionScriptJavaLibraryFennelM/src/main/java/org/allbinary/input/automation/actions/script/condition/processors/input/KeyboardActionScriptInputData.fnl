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
(var KeyboardActionScriptInputData {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData" KeyboardActionScriptInputData)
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
(set KeyboardActionScriptInputData.__index KeyboardActionScriptInputData)
(set KeyboardActionScriptInputData.className "KeyboardActionScriptInputData")
(set KeyboardActionScriptInputData.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData")
(fn KeyboardActionScriptInputData._jinit [self]
  self)
(fn KeyboardActionScriptInputData.new [...]
  (var self (setmetatable {} KeyboardActionScriptInputData))
  (KeyboardActionScriptInputData._jinit self ...)
  self)
(set KeyboardActionScriptInputData.NAME "KEY_ACTION_INPUT_NAME")
(set KeyboardActionScriptInputData.KEY "KEY_ACTION_INPUT_KEY")
(set KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS")
(set KeyboardActionScriptInputData.PRESS "KEY_ACTION_INPUT_PRESS")
(set KeyboardActionScriptInputData.RELEASE "KEY_ACTION_INPUT_RELEASE")
KeyboardActionScriptInputData

