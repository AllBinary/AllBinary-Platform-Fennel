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
;; package org.allbinary.logic.system.security.licensing
(var AbeLicenseInterfaceFactory {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory" AbeLicenseInterfaceFactory)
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
(var IOException (java_lazy "java.io.IOException"))
(var Calendar (java_lazy "java.util.Calendar"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbeLicenseClient (java_lazy "org.allbinary.logic.system.security.licensing.client.AbeLicenseClient"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AbeClientInformationData (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationData"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var AbeLicenseInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeLicenseInterface"))
(var AbeNoLicense (java_lazy "org.allbinary.logic.system.security.licensing.AbeNoLicense"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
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
(set AbeLicenseInterfaceFactory.__index AbeLicenseInterfaceFactory)
(set AbeLicenseInterfaceFactory.className "AbeLicenseInterfaceFactory")
(set AbeLicenseInterfaceFactory.javaClassName "org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory")
(fn AbeLicenseInterfaceFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.time 0)
  (set self.check false)
  (set self.checkPeriod 36000000)
  (set self.abeLicenseInterface nil))
(fn AbeLicenseInterfaceFactory.getInstance []
  AbeLicenseInterfaceFactory.SINGLETON)
(fn AbeLicenseInterfaceFactory._jinit [self]
  (AbeLicenseInterfaceFactory._init_fields self)
  self)
(fn AbeLicenseInterfaceFactory.new [...]
  (var self (setmetatable {} AbeLicenseInterfaceFactory))
  (AbeLicenseInterfaceFactory._jinit self ...)
  self)
(fn AbeLicenseInterfaceFactory.getLicenseInstance [self abeClientInformation]
  (if (self:isTimeToGetKey)
    (do
      (self:get abeClientInformation))
    (do
      self.abeLicenseInterface)))
(fn AbeLicenseInterfaceFactory.get [self abeClientInformation]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Getting Keys" self self.commonStrings.GET)
      (set self.abeLicenseInterface (AbeNoLicense.getInstance))
      (var licenseClient (AbeLicenseClient.new))
      (set self.abeLicenseInterface (licenseClient:get abeClientInformation))
      (if (not (rawequal self.abeLicenseInterface nil))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Default Key: ") ((. (require "allbinary_java") "to_string") (self.abeLicenseInterface:getKey (. (AbeClientInformationData.getInstance) "KEY")))) self self.commonStrings.GET)))
      (do
        (values "__jreturn" self.abeLicenseInterface)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Licensing IO Error" self self.commonStrings.GET e)
      (error (LicensingException.new "License Server Connection Error") 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn AbeLicenseInterfaceFactory.isTimeToGetKey [self]
  (var calendar (Calendar.getInstance))
  (var currentTime (calendar:getTimeInMillis))
  (if (or (or (or (or (rawequal self.abeLicenseInterface nil) (rawequal self.abeLicenseInterface (AbeNoLicense.getInstance))) (not (pick-values 1 (self.abeLicenseInterface:hasKey)))) (self:isCheck)) (> (- currentTime self.checkPeriod) self.time))
    (do
      (set self.abeLicenseInterface nil)
      (set self.time currentTime)
      true)
    (do
      false)))
(fn AbeLicenseInterfaceFactory.setCheck [self check]
  (set self.check check))
(fn AbeLicenseInterfaceFactory.isCheck [self]
  self.check)
(set AbeLicenseInterfaceFactory.SINGLETON (AbeLicenseInterfaceFactory.new))
AbeLicenseInterfaceFactory

