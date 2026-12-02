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
;; package org.allbinary.input.automation.robot.osgi
(var InputAutomationRobotBundleActivator {})
(tset package.loaded "org.allbinary.input.automation.robot.osgi.InputAutomationRobotBundleActivator" InputAutomationRobotBundleActivator)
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
(var InputAutomationRobotChangeListener (java_lazy "bundle.input.automation.robot.InputAutomationRobotChangeListener"))
(var InputAutomationRobotServiceInterface (java_lazy "bundle.input.automation.robot.InputAutomationRobotServiceInterface"))
(var InputRobotInterface (java_lazy "org.allbinary.input.automation.robot.InputRobotInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var OSGIActivatorUtil (java_lazy "org.allbinary.osgi.OSGIActivatorUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var InputAutomationRobotChangeEvent (java_lazy "org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent"))
(var InputAutomationRobotUtil (java_lazy "org.allbinary.input.automation.robot.osgi.InputAutomationRobotUtil"))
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
(set InputAutomationRobotBundleActivator.__index InputAutomationRobotBundleActivator)
(set InputAutomationRobotBundleActivator.className "InputAutomationRobotBundleActivator")
(set InputAutomationRobotBundleActivator.javaClassName "org.allbinary.input.automation.robot.osgi.InputAutomationRobotBundleActivator")
(set InputAutomationRobotBundleActivator.java_implements " BundleActivator ")
(do
  (set InputAutomationRobotBundleActivator.java_interfaces (fn []
      [BundleActivator])))
(fn InputAutomationRobotBundleActivator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.inputRobotInterface nil)
    (do
      (set self.inputRobotInterface nil)))
  (if (= self.serviceFactory nil)
    (do
      (set self.serviceFactory nil))))
(fn InputAutomationRobotBundleActivator._jinit [self]
  (InputAutomationRobotBundleActivator._init_fields self)
  (self:init)
  self)
(fn InputAutomationRobotBundleActivator.new [...]
  (var self (setmetatable {} InputAutomationRobotBundleActivator))
  (InputAutomationRobotBundleActivator._jinit self ...)
  self)
(fn InputAutomationRobotBundleActivator.init [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn InputAutomationRobotBundleActivator.registerAsService [self bundleContext]
  (OSGIActivatorUtil.registerAsService bundleContext (self:getServiceFactory) InputAutomationRobotServiceInterface.javaClassName)
  (values))
(fn InputAutomationRobotBundleActivator.getInputAutomationRobotChangeListener [self context]
  (var serviceReference (context:getServiceReference InputAutomationRobotChangeListener.javaClassName))
  (if (not (rawequal serviceReference nil))
    (do
      (var inputAutomationRobotChangeListener (context:getService serviceReference))
      (if (rawequal inputAutomationRobotChangeListener nil)
        (do
          (error ((. (require "java.lang.Exception") "new") "No Service For ServiceReference") 0)))
      inputAutomationRobotChangeListener)
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "No ServiceReference: ") ((. (require "allbinary_java") "to_string") InputAutomationRobotChangeListener.javaClassName)) self "getInputAutomationRobotChangeListener")
      nil)))
(fn InputAutomationRobotBundleActivator.addRobots [self context]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "addRobots")
      (var inputAutomationRobotChangeListener (self:getInputAutomationRobotChangeListener context))
      (if (not (rawequal inputAutomationRobotChangeListener nil))
        (do
          (for [index 0 (- (or (. (self:getInputRobotInterface) "n") (length (self:getInputRobotInterface))) 1)]
            (var inputAutomationRobotChangeEvent (InputAutomationRobotUtil.getChangeEvent (. (self:getInputRobotInterface) (+ index 1))))
            (inputAutomationRobotChangeListener:onAdd inputAutomationRobotChangeEvent)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:putF self.commonStrings.EXCEPTION self "addModules"))))
(fn InputAutomationRobotBundleActivator.removeRobots [self context]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "removeRobots")
      (var inputAutomationRobotChangeListener (self:getInputAutomationRobotChangeListener context))
      (if (not (rawequal inputAutomationRobotChangeListener nil))
        (do
          (for [index 0 (- (or (. (self:getInputRobotInterface) "n") (length (self:getInputRobotInterface))) 1)]
            (var inputAutomationRobotChangeEvent (InputAutomationRobotUtil.getChangeEvent (. (self:getInputRobotInterface) (+ index 1))))
            (inputAutomationRobotChangeListener:onRemove inputAutomationRobotChangeEvent)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:putF self.commonStrings.EXCEPTION self "removeRobots"))))
(fn InputAutomationRobotBundleActivator.start [self context]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.START)
  (self:addRobots context)
  (self:registerAsService context)
  (values))
(fn InputAutomationRobotBundleActivator.stop [self context]
  (self.logUtil:putF "Stop" self self.commonStrings.START)
  (self:removeRobots context)
  (values))
(fn InputAutomationRobotBundleActivator.getServiceFactory [self]
  self.serviceFactory)
(fn InputAutomationRobotBundleActivator.setServiceFactory [self serviceObject]
  (set self.serviceFactory serviceObject))
(fn InputAutomationRobotBundleActivator.getInputRobotInterface [self]
  self.inputRobotInterface)
(fn InputAutomationRobotBundleActivator.setInputRobotInterface [self inputRobotInterface]
  (set self.inputRobotInterface inputRobotInterface))
InputAutomationRobotBundleActivator

