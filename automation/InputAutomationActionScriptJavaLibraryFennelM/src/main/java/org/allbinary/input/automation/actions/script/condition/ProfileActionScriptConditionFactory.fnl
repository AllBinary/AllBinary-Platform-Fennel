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
(var ProfileActionScriptConditionFactory {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory" ProfileActionScriptConditionFactory)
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
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var AlwaysActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition"))
(var AlwaysActionScriptConditionData (java_lazy "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionData"))
(var ColorAtActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition"))
(var ColorAtActionScriptConditionData (java_lazy "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData"))
(var ProfileActionScriptConditionInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface"))
(var TimeIntervalActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition"))
(var TimeIntervalActionScriptConditionData (java_lazy "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionData"))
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
(set ProfileActionScriptConditionFactory.__index ProfileActionScriptConditionFactory)
(set ProfileActionScriptConditionFactory.className "ProfileActionScriptConditionFactory")
(set ProfileActionScriptConditionFactory.javaClassName "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory")
(fn ProfileActionScriptConditionFactory._jinit [self]
  self)
(fn ProfileActionScriptConditionFactory.new [...]
  (var self (setmetatable {} ProfileActionScriptConditionFactory))
  (ProfileActionScriptConditionFactory._jinit self ...)
  self)
(fn ProfileActionScriptConditionFactory.getInstance [node]
  (var profileActionScriptConditionInterface nil)
  (if (not (rawequal (DomSearchHelper.getNodeNoThrow ColorAtActionScriptConditionData.NAME (node:getChildNodes)) nil))
    (do
      (set profileActionScriptConditionInterface (ColorAtActionScriptCondition.new node))) (not (rawequal (DomSearchHelper.getNodeNoThrow TimeIntervalActionScriptConditionData.NAME (node:getChildNodes)) nil))
    (do
      (set profileActionScriptConditionInterface (TimeIntervalActionScriptCondition.new node))) (not (rawequal (DomSearchHelper.getNodeNoThrow AlwaysActionScriptConditionData.NAME (node:getChildNodes)) nil))
    (do
      (set profileActionScriptConditionInterface (AlwaysActionScriptCondition.new node))))
  profileActionScriptConditionInterface)
ProfileActionScriptConditionFactory

