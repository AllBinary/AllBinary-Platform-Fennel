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
;; package org.allbinary.input.automation.module.osgi
(var InputAutomationModuleServiceFactory {})
(tset package.loaded "org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory" InputAutomationModuleServiceFactory)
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
(var Bundle (java_lazy "org.osgi.framework.Bundle"))
(var ServiceFactory (java_lazy "org.osgi.framework.ServiceFactory"))
(var ServiceRegistration (java_lazy "org.osgi.framework.ServiceRegistration"))
(var InputAutomationModuleService (java_lazy "bundle.input.automation.module.InputAutomationModuleService"))
(var InputAutomationModuleFactoryInterface (java_lazy "org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set InputAutomationModuleServiceFactory.__index InputAutomationModuleServiceFactory)
(set InputAutomationModuleServiceFactory.className "InputAutomationModuleServiceFactory")
(set InputAutomationModuleServiceFactory.javaClassName "org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory")
(set InputAutomationModuleServiceFactory.java_implements " ServiceFactory ")
(do
  (set InputAutomationModuleServiceFactory.java_interfaces (fn []
      [ServiceFactory])))
(fn InputAutomationModuleServiceFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.inputAutomationModuleInterfaceArray nil)
    (do
      (set self.inputAutomationModuleInterfaceArray nil))))
(fn InputAutomationModuleServiceFactory._jinit [self]
  (InputAutomationModuleServiceFactory._init_fields self)
  self)
(fn InputAutomationModuleServiceFactory.new [...]
  (var self (setmetatable {} InputAutomationModuleServiceFactory))
  (InputAutomationModuleServiceFactory._jinit self ...)
  self)
(fn InputAutomationModuleServiceFactory.getService [self bundle registration]
  (self.logUtil:putF self.commonStrings.START self "getService")
  (InputAutomationModuleService.new (self:getInputAutomationModuleInterfaceArray)))
(fn InputAutomationModuleServiceFactory.ungetService [self bundle registration service] nil)
(fn InputAutomationModuleServiceFactory.getInputAutomationModuleInterfaceArray [self]
  self.inputAutomationModuleInterfaceArray)
(fn InputAutomationModuleServiceFactory.setInputAutomationModuleInterfaceArray [self inputAutomationModuleInterfaceArray]
  (set self.inputAutomationModuleInterfaceArray inputAutomationModuleInterfaceArray))
InputAutomationModuleServiceFactory

