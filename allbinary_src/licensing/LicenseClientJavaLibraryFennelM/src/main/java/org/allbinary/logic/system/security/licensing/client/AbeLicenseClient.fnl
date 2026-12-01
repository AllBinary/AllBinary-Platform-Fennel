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
(var LicenseInitInfo (java_lazy "org.allbinary.business.init.LicenseInitInfo"))
(var LicenseInitInfoUtil (java_lazy "org.allbinary.business.init.LicenseInitInfoUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var XmlRpcAbeClient (java_lazy "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var AbeLicenseInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeLicenseInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var XmlRpcAbeLicenseRetrievalClient (java_lazy "org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient"))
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
(set AbeLicenseClient.__index AbeLicenseClient)
(set AbeLicenseClient.className "AbeLicenseClient")
(set AbeLicenseClient.javaClassName "org.allbinary.logic.system.security.licensing.client.AbeLicenseClient")
(fn AbeLicenseClient._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.MINSERVERS 3))
(fn AbeLicenseClient._jinit [self]
  (AbeLicenseClient._init_fields self)
  self)
(fn AbeLicenseClient.new [...]
  (var self (setmetatable {} AbeLicenseClient))
  (AbeLicenseClient._jinit self ...)
  self)
(fn AbeLicenseClient.get [self abeClientInformation]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.GET)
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
      (if (and (>= (servers:size) self.MINSERVERS) (abeClientInformation:isLargerOrDifferentServerList servers))
        (do
          (set isBetterServerList true)))
      (if (or isBetterServerList isNewLicenseId)
        (do
          (var initInfo (: (LicenseInitInfoUtil.getInstance) "read"))
          (initInfo:setLicenseId licenseId)
          (initInfo:setServerList servers)
          (: (LicenseInitInfoUtil.getInstance) "write" initInfo)
          (abeClientInformation:init)))
      (self.logUtil:putF self.commonStrings.END self self.commonStrings.GET)
      (do
        (values "__jreturn" abeLicenseInterface)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
AbeLicenseClient

