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
;; package org.allbinary.input.automation.actions.script.condition
(var ColorAtActionScriptConditionData {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData" ColorAtActionScriptConditionData)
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
(set ColorAtActionScriptConditionData.__index ColorAtActionScriptConditionData)
(set ColorAtActionScriptConditionData.className "ColorAtActionScriptConditionData")
(set ColorAtActionScriptConditionData.javaClassName "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData")
(fn ColorAtActionScriptConditionData._jinit [self]
  self)
(fn ColorAtActionScriptConditionData.new [...]
  (var self (setmetatable {} ColorAtActionScriptConditionData))
  (ColorAtActionScriptConditionData._jinit self ...)
  self)
(set ColorAtActionScriptConditionData.NAME "COLOR_AT_ACTION_CONDITION_NAME")
(set ColorAtActionScriptConditionData.LOCATION_X "COLOR_AT_ACTION_CONDITION_LOCATION_X")
(set ColorAtActionScriptConditionData.LOCATION_Y "COLOR_AT_ACTION_CONDITION_LOCATION_Y")
(set ColorAtActionScriptConditionData.MIN_RED "COLOR_AT_ACTION_CONDITION_MIN_RED")
(set ColorAtActionScriptConditionData.MAX_RED "COLOR_AT_ACTION_CONDITION_MAX_RED")
(set ColorAtActionScriptConditionData.MIN_GREEN "COLOR_AT_ACTION_CONDITION_MIN_GREEN")
(set ColorAtActionScriptConditionData.MAX_GREEN "COLOR_AT_ACTION_CONDITION_MAX_GREEN")
(set ColorAtActionScriptConditionData.MIN_BLUE "COLOR_AT_ACTION_CONDITION_MIN_BLUE")
(set ColorAtActionScriptConditionData.MAX_BLUE "COLOR_AT_ACTION_CONDITION_MAX_BLUE")
ColorAtActionScriptConditionData

