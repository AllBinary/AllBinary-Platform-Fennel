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
;; package org.allbinary.input.automation.module.game
(var BasicGameInputAutomationActionInterface {})
(tset package.loaded "org.allbinary.input.automation.module.game.BasicGameInputAutomationActionInterface" BasicGameInputAutomationActionInterface)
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
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var InputAutomationActionInterface (require "org.allbinary.input.automation.module.InputAutomationActionInterface"))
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
(set BasicGameInputAutomationActionInterface.__index BasicGameInputAutomationActionInterface)
(set BasicGameInputAutomationActionInterface.className "BasicGameInputAutomationActionInterface")
(set BasicGameInputAutomationActionInterface.javaClassName "org.allbinary.input.automation.module.game.BasicGameInputAutomationActionInterface")
(setmetatable BasicGameInputAutomationActionInterface {"__index" InputAutomationActionInterface})
(do
  (set BasicGameInputAutomationActionInterface.java_interfaces (fn []
      [InputAutomationActionInterface])))
(fn BasicGameInputAutomationActionInterface.attack [self rectangle]
  (error "abstract method attack")
  (values))
(fn BasicGameInputAutomationActionInterface.target [self rectangle]
  (error "abstract method target")
  (values))
BasicGameInputAutomationActionInterface

