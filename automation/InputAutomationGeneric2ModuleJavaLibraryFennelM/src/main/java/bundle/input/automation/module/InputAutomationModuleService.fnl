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
;; package bundle.input.automation.module
(var InputAutomationModuleService {})
(tset package.loaded "bundle.input.automation.module.InputAutomationModuleService" InputAutomationModuleService)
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
(var InputAutomationModuleFactoryInterface (java_lazy "org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface"))
(var InputAutomationModuleServiceInterface (require "bundle.input.automation.module.InputAutomationModuleServiceInterface"))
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
(set InputAutomationModuleService.__index InputAutomationModuleService)
(set InputAutomationModuleService.className "InputAutomationModuleService")
(set InputAutomationModuleService.javaClassName "bundle.input.automation.module.InputAutomationModuleService")
(set InputAutomationModuleService.java_implements " InputAutomationModuleServiceInterface ")
(do
  (set InputAutomationModuleService.java_interfaces (fn []
      [InputAutomationModuleServiceInterface])))
(fn InputAutomationModuleService._init_fields [self]
  (if (= self.inputAutomationModuleInterfaceArray nil)
    (do
      (set self.inputAutomationModuleInterfaceArray nil))))
(fn InputAutomationModuleService._jinit [self inputAutomationModuleInterfaceArray]
  (InputAutomationModuleService._init_fields self)
  (self:setInputAutomationModuleInterfaceArray inputAutomationModuleInterfaceArray)
  self)
(fn InputAutomationModuleService.new [...]
  (var self (setmetatable {} InputAutomationModuleService))
  (InputAutomationModuleService._jinit self ...)
  self)
(fn InputAutomationModuleService.getInputAutomationModuleInterfaceArray [self]
  self.inputAutomationModuleInterfaceArray)
(fn InputAutomationModuleService.setInputAutomationModuleInterfaceArray [self inputAutomationModuleInterfaceArray]
  (set self.inputAutomationModuleInterfaceArray inputAutomationModuleInterfaceArray))
InputAutomationModuleService

