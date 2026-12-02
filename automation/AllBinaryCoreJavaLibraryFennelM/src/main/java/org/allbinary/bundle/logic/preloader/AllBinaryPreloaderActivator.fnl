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
;; package org.allbinary.bundle.logic.preloader
(var AllBinaryPreloaderActivator {})
(tset package.loaded "org.allbinary.bundle.logic.preloader.AllBinaryPreloaderActivator" AllBinaryPreloaderActivator)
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
(var ServiceReference (java_lazy "org.osgi.framework.ServiceReference"))
(var ServiceRegistration (java_lazy "org.osgi.framework.ServiceRegistration"))
(var CryptServiceFactory (java_lazy "org.allbinary.bundle.logic.system.loader.CryptServiceFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set AllBinaryPreloaderActivator.__index AllBinaryPreloaderActivator)
(set AllBinaryPreloaderActivator.className "AllBinaryPreloaderActivator")
(set AllBinaryPreloaderActivator.javaClassName "org.allbinary.bundle.logic.preloader.AllBinaryPreloaderActivator")
(set AllBinaryPreloaderActivator.java_implements " BundleActivator ")
(do
  (set AllBinaryPreloaderActivator.java_interfaces (fn []
      [BundleActivator])))
(fn AllBinaryPreloaderActivator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn AllBinaryPreloaderActivator._jinit [self]
  (AllBinaryPreloaderActivator._init_fields self)
  self)
(fn AllBinaryPreloaderActivator.new [...]
  (var self (setmetatable {} AllBinaryPreloaderActivator))
  (AllBinaryPreloaderActivator._jinit self ...)
  self)
(fn AllBinaryPreloaderActivator.getBundleContext []
  AllBinaryPreloaderActivator.context)
(fn AllBinaryPreloaderActivator.start [self context]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "start")
      (set AllBinaryPreloaderActivator.context context)
      (self:registerAsService)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "start" e)
      (error e 0))))
(fn AllBinaryPreloaderActivator.registerAsService [self]
  (var properties (: (StdUtil.getInstance) "createHashtable"))
  (var serviceRegistration (AllBinaryPreloaderActivator.context:registerService AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME (CryptServiceFactory.new) properties))
  (var serviceReference (serviceRegistration:getReference))
  (set serviceReference (AllBinaryPreloaderActivator.context:getServiceReference AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME))
  (if (rawequal serviceReference nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "No Such Service Reference") 0))))
(fn AllBinaryPreloaderActivator.stop [self context]
  (self.logUtil:putF self.commonStrings.START self "stop")
  (values))
(set AllBinaryPreloaderActivator.context nil)
(set AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME "bundle.abcs.logic.system.loader.CryptService")
AllBinaryPreloaderActivator

