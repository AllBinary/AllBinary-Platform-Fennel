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
(var InputAutomationModuleBundleActivator {})
(tset package.loaded "org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator" InputAutomationModuleBundleActivator)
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
(var BundleActivator (java_lazy "org.osgi.framework.BundleActivator"))
(var BundleContext (java_lazy "org.osgi.framework.BundleContext"))
(var ServiceFactory (java_lazy "org.osgi.framework.ServiceFactory"))
(var ServiceReference (java_lazy "org.osgi.framework.ServiceReference"))
(var InputAutomationModuleServiceInterface (java_lazy "bundle.input.automation.module.InputAutomationModuleServiceInterface"))
(var InputAutomationConfigurationModuleChangeListener (java_lazy "bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener"))
(var InputAutomationConfigurationModuleChangeEvent (java_lazy "org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent"))
(var InputAutomationConfigurationUtil (java_lazy "org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil"))
(var InputAutomationModuleFactoryInterface (java_lazy "org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var OSGIActivatorUtil (java_lazy "org.allbinary.osgi.OSGIActivatorUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set InputAutomationModuleBundleActivator.__index InputAutomationModuleBundleActivator)
(set InputAutomationModuleBundleActivator.className "InputAutomationModuleBundleActivator")
(set InputAutomationModuleBundleActivator.javaClassName "org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator")
(set InputAutomationModuleBundleActivator.java_implements " BundleActivator ")
(do
  (set InputAutomationModuleBundleActivator.java_interfaces (fn []
      [BundleActivator])))
(fn InputAutomationModuleBundleActivator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.inputAutomationModuleInterface nil)
    (do
      (set self.inputAutomationModuleInterface nil)))
  (if (= self.serviceFactory nil)
    (do
      (set self.serviceFactory nil))))
(fn InputAutomationModuleBundleActivator._jinit [self]
  (InputAutomationModuleBundleActivator._init_fields self)
  (self:init)
  self)
(fn InputAutomationModuleBundleActivator.new [...]
  (var self (setmetatable {} InputAutomationModuleBundleActivator))
  (InputAutomationModuleBundleActivator._jinit self ...)
  self)
(fn InputAutomationModuleBundleActivator.init [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn InputAutomationModuleBundleActivator.getInputAutomationConfigurationModuleChangeListener [self context]
  (var serviceReference (context:getServiceReference InputAutomationConfigurationModuleChangeListener.javaClassName))
  (if (not (rawequal serviceReference nil))
    (do
      (var inputAutomationConfigurationModuleChangeListener (context:getService serviceReference))
      (if (rawequal inputAutomationConfigurationModuleChangeListener nil)
        (do
          (error ((. (require "java.lang.Exception") "new") "No Service For ServiceReference") 0)))
      inputAutomationConfigurationModuleChangeListener)
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "No ServiceReference: ") ((. (require "allbinary_java") "to_string") InputAutomationConfigurationModuleChangeListener.javaClassName)) self "addModules")
      nil)))
(fn InputAutomationModuleBundleActivator.addModules [self context]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "addModules")
      (var inputAutomationConfigurationModuleChangeListener (self:getInputAutomationConfigurationModuleChangeListener context))
      (if (not (rawequal inputAutomationConfigurationModuleChangeListener nil))
        (do
          (for [index 0 (- (or (. (self:getInputAutomationModuleInterface) "n") (length (self:getInputAutomationModuleInterface))) 1)]
            (var inputAutomationConfigurationModuleChangeEvent (InputAutomationConfigurationUtil.getChangeEvent (. (self:getInputAutomationModuleInterface) (+ index 1))))
            (inputAutomationConfigurationModuleChangeListener:onAdd inputAutomationConfigurationModuleChangeEvent)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:putF self.commonStrings.EXCEPTION self "addModules"))))
(fn InputAutomationModuleBundleActivator.registerAsService [self bundleContext]
  (OSGIActivatorUtil.registerAsService bundleContext (self:getServiceFactory) InputAutomationModuleServiceInterface.javaClassName)
  (values))
(fn InputAutomationModuleBundleActivator.removeModules [self context]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "removeModules")
      (var inputAutomationConfigurationModuleChangeListener (self:getInputAutomationConfigurationModuleChangeListener context))
      (if (not (rawequal inputAutomationConfigurationModuleChangeListener nil))
        (do
          (for [index 0 (- (or (. (self:getInputAutomationModuleInterface) "n") (length (self:getInputAutomationModuleInterface))) 1)]
            (var inputAutomationConfigurationModuleChangeEvent (InputAutomationConfigurationUtil.getChangeEvent (. (self:getInputAutomationModuleInterface) (+ index 1))))
            (inputAutomationConfigurationModuleChangeListener:onRemove inputAutomationConfigurationModuleChangeEvent)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:putF self.commonStrings.EXCEPTION self "removeModules"))))
(fn InputAutomationModuleBundleActivator.start [self context]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.START)
  (self:addModules context)
  (self:registerAsService context)
  (values))
(fn InputAutomationModuleBundleActivator.stop [self context]
  (self.logUtil:putF self.commonStrings.START self "stop")
  (self:removeModules context)
  (values))
(fn InputAutomationModuleBundleActivator.getInputAutomationModuleInterface [self]
  self.inputAutomationModuleInterface)
(fn InputAutomationModuleBundleActivator.setInputAutomationModuleInterface [self inputAutomationModuleInterface]
  (set self.inputAutomationModuleInterface inputAutomationModuleInterface))
(fn InputAutomationModuleBundleActivator.getServiceFactory [self]
  self.serviceFactory)
(fn InputAutomationModuleBundleActivator.setServiceFactory [self serviceObject]
  (set self.serviceFactory serviceObject))
InputAutomationModuleBundleActivator

