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
;; package org.allbinary.logic.system.security.licensing.client
(var AbeLicenseClient {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.client.AbeLicenseClient" AbeLicenseClient)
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
(var LicenseInitInfo (java_lazy "org.allbinary.business.init.LicenseInitInfo"))
(var LicenseInitInfoUtil (java_lazy "org.allbinary.business.init.LicenseInitInfoUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var XmlRpcAbeClient (java_lazy "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var AbeLicenseInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeLicenseInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var XmlRpcAbeLicenseRetrievalClient (java_lazy "org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient"))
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
(set AbeLicenseClient.__index AbeLicenseClient)
(set AbeLicenseClient.className "AbeLicenseClient")
(set AbeLicenseClient.javaClassName "org.allbinary.logic.system.security.licensing.client.AbeLicenseClient")
(fn AbeLicenseClient._init_fields [self]
  (set self.lockObject_pAbeLicenseClient (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pAbeLicenseClient (CommonStrings.getInstance))
  (set self.MINSERVERS_pAbeLicenseClient 3))
(fn AbeLicenseClient._jinit [self]
  (AbeLicenseClient._init_fields self)
  self)
(fn AbeLicenseClient.new [...]
  (var self (setmetatable {} AbeLicenseClient))
  (AbeLicenseClient._jinit self ...)
  self)
(fn AbeLicenseClient.get [self abeClientInformation]
  (do
    (if (= self.lockObject_pAbeLicenseClient nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings_pAbeLicenseClient.START self self.commonStrings_pAbeLicenseClient.GET)
      (var xmlRpcAbeLicenseClient (XmlRpcAbeLicenseRetrievalClient.new abeClientInformation))
      (var abeLicenseInterface (xmlRpcAbeLicenseClient:get nil))
      (var licenseId (abeLicenseInterface:getLicenseId))
      (var servers (abeLicenseInterface:getServers))
      (var isNewLicenseId false)
      (var isBetterServerList false)
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (if (and (stringValidationUtil:isEmpty (abeClientInformation:getLicenseId)) (not (pick-values 1 (abeClientInformation:isSameId licenseId))))
        (do
          (set isNewLicenseId true)))
      (if (and (>= (servers:size) self.MINSERVERS_pAbeLicenseClient) (abeClientInformation:isLargerOrDifferentServerList servers))
        (do
          (set isBetterServerList true)))
      (if (or isBetterServerList isNewLicenseId)
        (do
          (var initInfo (: (LicenseInitInfoUtil.getInstance) "read"))
          (initInfo:setLicenseId licenseId)
          (initInfo:setServerList servers)
          (: (LicenseInitInfoUtil.getInstance) "write" initInfo)
          (abeClientInformation:init)))
      (self.logUtil:putF self.commonStrings_pAbeLicenseClient.END self self.commonStrings_pAbeLicenseClient.GET)
      (do
        (values "__jreturn" abeLicenseInterface)))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (error e 0)))))
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values))))
AbeLicenseClient

