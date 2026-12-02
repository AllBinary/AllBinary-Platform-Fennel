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
;; package org.allbinary.input.automation.module.generic
(var GenericInputAutomationAction {})
(tset package.loaded "org.allbinary.input.automation.module.generic.GenericInputAutomationAction" GenericInputAutomationAction)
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
(var InputAutomationActionInterface (java_lazy "org.allbinary.input.automation.module.InputAutomationActionInterface"))
(var InputRobotInterface (java_lazy "org.allbinary.input.automation.robot.InputRobotInterface"))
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
(set GenericInputAutomationAction.__index GenericInputAutomationAction)
(set GenericInputAutomationAction.className "GenericInputAutomationAction")
(set GenericInputAutomationAction.javaClassName "org.allbinary.input.automation.module.generic.GenericInputAutomationAction")
(set GenericInputAutomationAction.java_implements " InputAutomationActionInterface ")
(do
  (set GenericInputAutomationAction.java_interfaces (fn []
      [InputAutomationActionInterface])))
(fn GenericInputAutomationAction._jinit [self]
  self)
(fn GenericInputAutomationAction.new [...]
  (var self (setmetatable {} GenericInputAutomationAction))
  (GenericInputAutomationAction._jinit self ...)
  self)
(fn GenericInputAutomationAction.test [self] nil)
(fn GenericInputAutomationAction.getInputRobotInterfaceArray [self]
  nil)
GenericInputAutomationAction

