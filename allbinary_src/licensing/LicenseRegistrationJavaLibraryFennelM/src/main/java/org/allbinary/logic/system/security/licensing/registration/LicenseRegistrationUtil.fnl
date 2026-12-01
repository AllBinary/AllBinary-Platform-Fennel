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
;; package org.allbinary.logic.system.security.licensing.registration
(var LicenseRegistrationUtil {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.registration.LicenseRegistrationUtil" LicenseRegistrationUtil)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var SpecialMessageUtil (java_lazy "org.allbinary.canvas.SpecialMessageUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var RegistrationConfiguration (java_lazy "org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration"))
(var XmlRpcRemoteLicenseRegistrationClient (java_lazy "org.allbinary.logic.system.security.licensing.registration.XmlRpcRemoteLicenseRegistrationClient"))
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
(set LicenseRegistrationUtil.__index LicenseRegistrationUtil)
(set LicenseRegistrationUtil.className "LicenseRegistrationUtil")
(set LicenseRegistrationUtil.javaClassName "org.allbinary.logic.system.security.licensing.registration.LicenseRegistrationUtil")
(fn LicenseRegistrationUtil._jinit [self]
  self)
(fn LicenseRegistrationUtil.new [...]
  (var self (setmetatable {} LicenseRegistrationUtil))
  (LicenseRegistrationUtil._jinit self ...)
  self)
(fn LicenseRegistrationUtil.process [abeClientInformation registrationId]
  (var (try_ok try_error try_value) (pcall (fn []
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START_LABEL")) ((. (require "allbinary_java") "to_string") "License Registration")) "LicenseRegistrationUtil" commonStrings.PROCESS)
      (var registrationConfiguration (RegistrationConfiguration.getInstance))
      (registrationConfiguration:setRegistrationCode registrationId)
      (registrationConfiguration:write)
      (var hashtable (abeClientInformation:toHashtable))
      (hashtable:put (. (RegistrationConfiguration.getInstance) "NAME") registrationId)
      (hashtable:put "message" (: (SpecialMessageUtil.getInstance) "get"))
      (: (XmlRpcRemoteLicenseRegistrationClient.new abeClientInformation) "get" hashtable)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE "License Registration Exception" "LicenseRegistrationUtil" "License Registration" e))))
LicenseRegistrationUtil

