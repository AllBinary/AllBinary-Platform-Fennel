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
(set CryptService.__index CryptService)
(set CryptService.className "CryptService")
(set CryptService.javaClassName "org.allbinary.bundle.logic.system.loader.CryptService")
(fn CryptService._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.abCryptUtil (AbCryptUtil.getInstance)))
(fn CryptService._jinit [self]
  (CryptService._init_fields self)
  (: (Globals.getInstance) "init" ((. (require "java.lang.ClassLoader") "getSystemClassLoader")) "./")
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Set Globals: ") ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath))) self self.commonStrings.CONSTRUCTOR)
  self)
(fn CryptService.new [...]
  (var self (setmetatable {} CryptService))
  (CryptService._jinit self ...)
  self)
(fn CryptService.getDecryptedInputStream [self abeClientInformation name inputStream]
  (var (try_ok try_error try_value) (pcall (fn []
      (var key (: (AbKeys.getInstance) "getKey" abeClientInformation name))
      (var decrypted (self.abCryptUtil:decrypt inputStream key))
      (do
        (values "__jreturn" (ByteArrayInputStream.new decrypted))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self:showLicenseDialog abeClientInformation e)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      nil)))
(fn CryptService.showLicenseDialog [self abeClientInformation e]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)
      (var basicTextJDialog (BasicTextJDialog.new (tostring e)))
      (var (try_ok try_error try_value) (pcall (fn []
      (var abeLicenseInterface (: (AbeLicenseInterfaceFactory.getInstance) "getLicenseInstance" abeClientInformation))
      (if (not (rawequal abeLicenseInterface (AbeNoLicense.getInstance)))
        (do
          (if (abeLicenseInterface:isValid)
            (do
              (basicTextJDialog:setText "Subscription Invalid"))))))))
      (if (not try_ok)
        (do
          (var e2 try_error)
          (if (not= (type e2) "table")
            (do
              (set e2 ((. (require "java.lang.RuntimeException") "new") (tostring e2)))))
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.INIT e2)))
      (basicTextJDialog:addCloseListener (ExitCloseListener.new))
      (basicTextJDialog:setVisible true)
      (values))))
  (if (not try_ok)
    (do
      (var e3 try_error)
      (if (not= (type e3) "table")
        (do
          (set e3 ((. (require "java.lang.RuntimeException") "new") (tostring e3)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.INIT e3))))
CryptService

