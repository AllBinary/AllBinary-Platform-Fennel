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
(set InputAutomationServiceConsumer.__index InputAutomationServiceConsumer)
(set InputAutomationServiceConsumer.className "InputAutomationServiceConsumer")
(set InputAutomationServiceConsumer.javaClassName "org.allbinary.osgi.service.InputAutomationServiceConsumer")
(fn InputAutomationServiceConsumer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.osgiServiceUtil (OSGIServiceUtil.getInstance))
  (if (= self.registryName_pInputAutomationServiceConsumer nil)
    (do
      (set self.registryName_pInputAutomationServiceConsumer nil)))
  (if (= self.bundleContext_pInputAutomationServiceConsumer nil)
    (do
      (set self.bundleContext_pInputAutomationServiceConsumer nil)))
  (if (= self.osgiServiceVisitorInterface_pInputAutomationServiceConsumer nil)
    (do
      (set self.osgiServiceVisitorInterface_pInputAutomationServiceConsumer nil))))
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
  (self.logUtil:putF (.. "Processing " (.. ((. (require "allbinary_java") "to_string") (vector:size)) " Services")) self self.commonStrings.PROCESS)
  (var size (vector:size))
  (var osgiServiceInterface nil)
  (for [index 0 (- size 1)]
    (set osgiServiceInterface (vector:get index))
    (if (not (pick-values 1 (: (self:getOsgiServiceVisitorInterface) "visit" osgiServiceInterface)))
      (do
        (error ((. (require "java.lang.Exception") "new") (.. "Unable to process service: " ((. (require "allbinary_java") "to_string") osgiServiceInterface))) 0)))))
(fn InputAutomationServiceConsumer.getServiceReferences [self]
  (: (self:getBundleContext) "getServiceReferences" (self:getRegistryName) nil))
(fn InputAutomationServiceConsumer.getBundleContext [self]
  self.bundleContext_pInputAutomationServiceConsumer)
(fn InputAutomationServiceConsumer.setBundleContext [self aBundleContext]
  (set self.bundleContext_pInputAutomationServiceConsumer aBundleContext))
(fn InputAutomationServiceConsumer.getRegistryName [self]
  self.registryName_pInputAutomationServiceConsumer)
(fn InputAutomationServiceConsumer.setRegistryName [self registryName]
  (set self.registryName_pInputAutomationServiceConsumer registryName))
(fn InputAutomationServiceConsumer.getOsgiServiceVisitorInterface [self]
  self.osgiServiceVisitorInterface_pInputAutomationServiceConsumer)
(fn InputAutomationServiceConsumer.setOsgiServiceVisitorInterface [self osgiServiceVisitorInterface]
  (set self.osgiServiceVisitorInterface_pInputAutomationServiceConsumer osgiServiceVisitorInterface))
InputAutomationServiceConsumer

