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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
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
  (if (= self.inputRobotInterface_pInputAutomationRobotBundleActivator nil)
    (do
      (set self.inputRobotInterface_pInputAutomationRobotBundleActivator nil)))
  (if (= self.serviceFactory_pInputAutomationRobotBundleActivator nil)
    (do
      (set self.serviceFactory_pInputAutomationRobotBundleActivator nil))))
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
      (self.logUtil:putF (.. "No ServiceReference: " ((. (require "allbinary_java") "to_string") InputAutomationRobotChangeListener.javaClassName)) self "getInputAutomationRobotChangeListener")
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:putF self.commonStrings.EXCEPTION self "addModules")))))
  (if (not try_ok)
    (do
      (error try_error 0))))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:putF self.commonStrings.EXCEPTION self "removeRobots")))))
  (if (not try_ok)
    (do
      (error try_error 0))))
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
  self.serviceFactory_pInputAutomationRobotBundleActivator)
(fn InputAutomationRobotBundleActivator.setServiceFactory [self serviceObject]
  (set self.serviceFactory_pInputAutomationRobotBundleActivator serviceObject))
(fn InputAutomationRobotBundleActivator.getInputRobotInterface [self]
  self.inputRobotInterface_pInputAutomationRobotBundleActivator)
(fn InputAutomationRobotBundleActivator.setInputRobotInterface [self inputRobotInterface]
  (set self.inputRobotInterface_pInputAutomationRobotBundleActivator inputRobotInterface))
InputAutomationRobotBundleActivator

