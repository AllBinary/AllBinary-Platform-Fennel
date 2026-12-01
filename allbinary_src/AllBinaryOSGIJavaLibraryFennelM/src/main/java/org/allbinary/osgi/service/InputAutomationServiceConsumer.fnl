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
;; package org.allbinary.osgi.service
(var InputAutomationServiceConsumer {})
(tset package.loaded "org.allbinary.osgi.service.InputAutomationServiceConsumer" InputAutomationServiceConsumer)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BundleContext (java_lazy "org.osgi.framework.BundleContext"))
(var ServiceReference (java_lazy "org.osgi.framework.ServiceReference"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var OSGIServiceInterface (java_lazy "org.allbinary.osgi.OSGIServiceInterface"))
(var OSGIServiceVisitorInterface (java_lazy "org.allbinary.osgi.OSGIServiceVisitorInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var OSGIServiceUtil (java_lazy "org.allbinary.osgi.service.OSGIServiceUtil"))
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
(set InputAutomationServiceConsumer.__index InputAutomationServiceConsumer)
(set InputAutomationServiceConsumer.className "InputAutomationServiceConsumer")
(set InputAutomationServiceConsumer.javaClassName "org.allbinary.osgi.service.InputAutomationServiceConsumer")
(fn InputAutomationServiceConsumer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.osgiServiceUtil (OSGIServiceUtil.getInstance))
  (if (= self.registryName nil)
    (do
      (set self.registryName nil)))
  (if (= self.bundleContext nil)
    (do
      (set self.bundleContext nil)))
  (if (= self.osgiServiceVisitorInterface nil)
    (do
      (set self.osgiServiceVisitorInterface nil))))
(fn InputAutomationServiceConsumer._jinit [self registryName bundleContext osgiServiceVisitorInterface]
  (InputAutomationServiceConsumer._init_fields self)
  (self:setRegistryName registryName)
  (self:setBundleContext bundleContext)
  (self:setOsgiServiceVisitorInterface osgiServiceVisitorInterface)
  self)
(fn InputAutomationServiceConsumer.new [...]
  (var self (setmetatable {} InputAutomationServiceConsumer))
  (InputAutomationServiceConsumer._jinit self ...)
  self)
(fn InputAutomationServiceConsumer.process [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.PROCESS)
  (var vector (self.osgiServiceUtil:getServicesObjectVector (self:getBundleContext) (self:getServiceReferences)))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Processing ") ((. (require "allbinary_java") "to_string") (vector:size)))) ((. (require "allbinary_java") "to_string") " Services")) self self.commonStrings.PROCESS)
  (var size (vector:size))
  (var osgiServiceInterface nil)
  (for [index 0 (- size 1)]
    (set osgiServiceInterface (vector:get index))
    (if (not (pick-values 1 (: (self:getOsgiServiceVisitorInterface) "visit" osgiServiceInterface)))
      (do
        (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Unable to process service: ") ((. (require "allbinary_java") "to_string") osgiServiceInterface))) 0)))))
(fn InputAutomationServiceConsumer.getServiceReferences [self]
  (: (self:getBundleContext) "getServiceReferences" (self:getRegistryName) nil))
(fn InputAutomationServiceConsumer.getBundleContext [self]
  self.bundleContext)
(fn InputAutomationServiceConsumer.setBundleContext [self aBundleContext]
  (set self.bundleContext aBundleContext))
(fn InputAutomationServiceConsumer.getRegistryName [self]
  self.registryName)
(fn InputAutomationServiceConsumer.setRegistryName [self registryName]
  (set self.registryName registryName))
(fn InputAutomationServiceConsumer.getOsgiServiceVisitorInterface [self]
  self.osgiServiceVisitorInterface)
(fn InputAutomationServiceConsumer.setOsgiServiceVisitorInterface [self osgiServiceVisitorInterface]
  (set self.osgiServiceVisitorInterface osgiServiceVisitorInterface))
InputAutomationServiceConsumer

