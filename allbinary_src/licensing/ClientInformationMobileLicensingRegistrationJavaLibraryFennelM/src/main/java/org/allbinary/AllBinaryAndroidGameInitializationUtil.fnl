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
;; package org.allbinary
(var AllBinaryAndroidGameInitializationUtil {})
(tset package.loaded "org.allbinary.AllBinaryAndroidGameInitializationUtil" AllBinaryAndroidGameInitializationUtil)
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
(var LicenseInitInfoUtil (java_lazy "org.allbinary.business.init.LicenseInitInfoUtil"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var PartnerIdentifierFileUtil (java_lazy "org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil"))
(var AndroidResources (java_lazy "org.allbinary.AndroidResources"))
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
(set AllBinaryAndroidGameInitializationUtil.__index AllBinaryAndroidGameInitializationUtil)
(set AllBinaryAndroidGameInitializationUtil.className "AllBinaryAndroidGameInitializationUtil")
(set AllBinaryAndroidGameInitializationUtil.javaClassName "org.allbinary.AllBinaryAndroidGameInitializationUtil")
(fn AllBinaryAndroidGameInitializationUtil._jinit [self]
  self)
(fn AllBinaryAndroidGameInitializationUtil.new []
  (AllBinaryAndroidGameInitializationUtil._jinit (setmetatable {} AllBinaryAndroidGameInitializationUtil)))
(fn AllBinaryAndroidGameInitializationUtil.init []
  (var resourceUtil (ResourceUtil.getInstance))
  (var androidResources (AndroidResources.getInstance))
  (var licenseInitInfoUtil (LicenseInitInfoUtil.getInstance))
  (resourceUtil:addResource licenseInitInfoUtil.INITFILENAME (tostring androidResources.raw.licenseinitdata))
  (resourceUtil:addResource (. (PartnerIdentifierFileUtil.getInstance) "FILE_NAME") (tostring androidResources.raw.partner))
  (resourceUtil:addResource licenseInitInfoUtil.ABOUT (tostring androidResources.raw.about))
  (values))
AllBinaryAndroidGameInitializationUtil

