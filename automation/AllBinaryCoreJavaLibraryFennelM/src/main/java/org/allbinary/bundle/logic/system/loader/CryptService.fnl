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
;; package org.allbinary.bundle.logic.system.loader
(var CryptService {})
(tset package.loaded "org.allbinary.bundle.logic.system.loader.CryptService" CryptService)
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
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var Globals (java_lazy "org.allbinary.globals.Globals"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var BasicTextJDialog (java_lazy "org.allbinary.gui.dialog.BasicTextJDialog"))
(var ExitCloseListener (java_lazy "org.allbinary.gui.dialog.ExitCloseListener"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbCryptUtil (java_lazy "org.allbinary.logic.system.security.AbCryptUtil"))
(var AbKeys (java_lazy "org.allbinary.logic.system.security.AbKeys"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var AbeLicenseInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeLicenseInterface"))
(var AbeLicenseInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory"))
(var AbeNoLicense (java_lazy "org.allbinary.logic.system.security.licensing.AbeNoLicense"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set CryptService.__index CryptService)
(set CryptService.className "CryptService")
(set CryptService.javaClassName "org.allbinary.bundle.logic.system.loader.CryptService")
(fn CryptService._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pCryptService (CommonStrings.getInstance))
  (set self.abCryptUtil_pCryptService (AbCryptUtil.getInstance)))
(fn CryptService._jinit [self]
  (CryptService._init_fields self)
  (: (Globals.getInstance) "init" ((. (require "java.lang.ClassLoader") "getSystemClassLoader")) "./")
  (self.logUtil:putF (.. "Set Globals: " ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath))) self self.commonStrings_pCryptService.CONSTRUCTOR)
  self)
(fn CryptService.new [...]
  (var self (setmetatable {} CryptService))
  (CryptService._jinit self ...)
  self)
(fn CryptService.getDecryptedInputStream [self abeClientInformation name inputStream]
  (var (try_ok try_error try_value) (pcall (fn []
      (var key (: (AbKeys.getInstance) "getKey" abeClientInformation name))
      (var decrypted (self.abCryptUtil_pCryptService:decrypt inputStream key))
      (do
        (values "__jreturn" (ByteArrayInputStream.new decrypted))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "LicensingException")
        (do
          (set try_ok true)
          (var e try_error)
          (self:showLicenseDialog abeClientInformation e)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self:showLicenseDialog abeClientInformation e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      nil)))
(fn CryptService.showLicenseDialog [self abeClientInformation e]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:put self.commonStrings_pCryptService.EXCEPTION self self.commonStrings_pCryptService.INIT e)
      (var basicTextJDialog (BasicTextJDialog.new (e:getMessage)))
      (var (try_ok try_error try_value) (pcall (fn []
      (var abeLicenseInterface (: (AbeLicenseInterfaceFactory.getInstance) "getLicenseInstance" abeClientInformation))
      (if (not (rawequal abeLicenseInterface (AbeNoLicense.getInstance)))
        (do
          (if (abeLicenseInterface:isValid)
            (do
              (basicTextJDialog:setText "Subscription Invalid"))))))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "LicensingException")
            (do
              (set try_ok true)
              (var e2 try_error)
              (self.logUtil:put self.commonStrings_pCryptService.EXCEPTION self self.commonStrings_pCryptService.INIT e2)))))
      (if (not try_ok)
        (do
          (error try_error 0)))
      (basicTextJDialog:addCloseListener (ExitCloseListener.new))
      (basicTextJDialog:setVisible true)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e3 try_error)
          (self.logUtil:put self.commonStrings_pCryptService.EXCEPTION self self.commonStrings_pCryptService.INIT e3)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
CryptService

