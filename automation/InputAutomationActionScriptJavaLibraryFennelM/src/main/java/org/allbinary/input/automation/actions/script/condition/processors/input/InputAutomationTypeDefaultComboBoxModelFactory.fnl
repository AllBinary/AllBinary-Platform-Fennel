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
(var InputAutomationTypeDefaultComboBoxModelFactory {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeDefaultComboBoxModelFactory" InputAutomationTypeDefaultComboBoxModelFactory)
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
(var Set (java_lazy "java.util.Set"))
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var InputRobotFactory (java_lazy "org.allbinary.input.automation.robot.InputRobotFactory"))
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
(set InputAutomationTypeDefaultComboBoxModelFactory.__index InputAutomationTypeDefaultComboBoxModelFactory)
(set InputAutomationTypeDefaultComboBoxModelFactory.className "InputAutomationTypeDefaultComboBoxModelFactory")
(set InputAutomationTypeDefaultComboBoxModelFactory.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeDefaultComboBoxModelFactory")
(fn InputAutomationTypeDefaultComboBoxModelFactory._jinit [self]
  self)
(fn InputAutomationTypeDefaultComboBoxModelFactory.new [...]
  (var self (setmetatable {} InputAutomationTypeDefaultComboBoxModelFactory))
  (InputAutomationTypeDefaultComboBoxModelFactory._jinit self ...)
  self)
(fn InputAutomationTypeDefaultComboBoxModelFactory.getInstance []
  (var defaultComboBoxModel (DefaultComboBoxModel.new))
  (var set_jf (: (: (InputRobotFactory.getInstance) "get") "keySet"))
  (var nameArray (set_jf:toArray))
  (var size (or nameArray.n (length nameArray)))
  (for [index 0 (- size 1)]
    (defaultComboBoxModel:addElement (. nameArray (+ index 1))))
  defaultComboBoxModel)
InputAutomationTypeDefaultComboBoxModelFactory

