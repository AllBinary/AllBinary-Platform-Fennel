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
;; package org.allbinary.logic.system.security
(var AbKeys {})
(tset package.loaded "org.allbinary.logic.system.security.AbKeys" AbKeys)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var AbeLicenseInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory"))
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
(set AbKeys.__index AbKeys)
(set AbKeys.className "AbKeys")
(set AbKeys.javaClassName "org.allbinary.logic.system.security.AbKeys")
(fn AbKeys._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn AbKeys.getInstance []
  AbKeys.instance_f)
(fn AbKeys._jinit [self]
  (AbKeys._init_fields self)
  self)
(fn AbKeys.new [...]
  (var self (setmetatable {} AbKeys))
  (AbKeys._jinit self ...)
  self)
(fn AbKeys.getKey [self abeClientInformation keyName]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Getting Key: ") ((. (require "allbinary_java") "to_string") keyName)) self "getKey")
      (if (or (or (or (rawequal (or (or (and (< keyName "DirectX 8") (- 1)) (and (> keyName "DirectX 8") 1)) 0) 0) (rawequal (or (or (and (< keyName "DirectX") (- 1)) (and (> keyName "DirectX") 1)) 0) 0)) (rawequal (or (or (and (< keyName "Low Level") (- 1)) (and (> keyName "Low Level") 1)) 0) 0)) (rawequal (or (or (and (< keyName "System Drivers") (- 1)) (and (> keyName "System Drivers") 1)) 0) 0))
        (do
          (do
            (values "__jreturn" "Temp For Input Library")))
        (do
          (do
            (values "__jreturn" (: (: (AbeLicenseInterfaceFactory.getInstance) "getLicenseInstance" abeClientInformation) "getKey" keyName))))))))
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
(set AbKeys.instance_f (AbKeys.new))
AbKeys

