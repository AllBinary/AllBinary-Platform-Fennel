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
(set AbeLicenseInterfaceFactory.__index AbeLicenseInterfaceFactory)
(set AbeLicenseInterfaceFactory.className "AbeLicenseInterfaceFactory")
(set AbeLicenseInterfaceFactory.javaClassName "org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory")
(fn AbeLicenseInterfaceFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pAbeLicenseInterfaceFactory (CommonStrings.getInstance))
  (set self.time_pAbeLicenseInterfaceFactory 0)
  (set self.check_pAbeLicenseInterfaceFactory false)
  (set self.checkPeriod_pAbeLicenseInterfaceFactory 36000000)
  (set self.abeLicenseInterface_pAbeLicenseInterfaceFactory nil))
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
      self.abeLicenseInterface_pAbeLicenseInterfaceFactory)))
(fn AbeLicenseInterfaceFactory.get [self abeClientInformation]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Getting Keys" self self.commonStrings_pAbeLicenseInterfaceFactory.GET)
      (set self.abeLicenseInterface_pAbeLicenseInterfaceFactory (AbeNoLicense.getInstance))
      (var licenseClient (AbeLicenseClient.new))
      (set self.abeLicenseInterface_pAbeLicenseInterfaceFactory (licenseClient:get abeClientInformation))
      (if (not (rawequal self.abeLicenseInterface_pAbeLicenseInterfaceFactory nil))
        (do
          (self.logUtil:putF (.. "Default Key: " ((. (require "allbinary_java") "to_string") (self.abeLicenseInterface_pAbeLicenseInterfaceFactory:getKey (. (AbeClientInformationData.getInstance) "KEY")))) self self.commonStrings_pAbeLicenseInterfaceFactory.GET)))
      (do
        (values "__jreturn" self.abeLicenseInterface_pAbeLicenseInterfaceFactory)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "IOException")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put "Licensing IO Error" self self.commonStrings_pAbeLicenseInterfaceFactory.GET e)
          (error (LicensingException.new "License Server Connection Error") 0)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put "Licensing Failure" self self.commonStrings_pAbeLicenseInterfaceFactory.GET e)
          (error (LicensingException.new (.. "Unknown License Failure: " ((. (require "allbinary_java") "to_string") (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className"))))) 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn AbeLicenseInterfaceFactory.isTimeToGetKey [self]
  (var calendar (Calendar.getInstance))
  (var currentTime (calendar:getTimeInMillis))
  (if (or (or (or (or (rawequal self.abeLicenseInterface_pAbeLicenseInterfaceFactory nil) (rawequal self.abeLicenseInterface_pAbeLicenseInterfaceFactory (AbeNoLicense.getInstance))) (not (pick-values 1 (self.abeLicenseInterface_pAbeLicenseInterfaceFactory:hasKey)))) (self:isCheck)) (> (- currentTime self.checkPeriod_pAbeLicenseInterfaceFactory) self.time_pAbeLicenseInterfaceFactory))
    (do
      (set self.abeLicenseInterface_pAbeLicenseInterfaceFactory nil)
      (set self.time_pAbeLicenseInterfaceFactory currentTime)
      true)
    (do
      false)))
(fn AbeLicenseInterfaceFactory.setCheck [self check]
  (set self.check_pAbeLicenseInterfaceFactory check))
(fn AbeLicenseInterfaceFactory.isCheck [self]
  self.check_pAbeLicenseInterfaceFactory)
(set AbeLicenseInterfaceFactory.SINGLETON (AbeLicenseInterfaceFactory.new))
AbeLicenseInterfaceFactory

