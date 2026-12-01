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
;; package org.allbinary.logic.system.os.android
(var AndroidSystemProperties {})
(tset package.loaded "org.allbinary.logic.system.os.android.AndroidSystemProperties" AndroidSystemProperties)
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
(var Context (java_lazy "android.content.Context"))
(var Build (java_lazy "android.os.Build"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set AndroidSystemProperties.__index AndroidSystemProperties)
(set AndroidSystemProperties.className "AndroidSystemProperties")
(set AndroidSystemProperties.javaClassName "org.allbinary.logic.system.os.android.AndroidSystemProperties")
(fn AndroidSystemProperties._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance)))
(fn AndroidSystemProperties.getInstance []
  AndroidSystemProperties.SINGLETON)
(fn AndroidSystemProperties._jinit [self context]
  (AndroidSystemProperties._init_fields self)
  self)
(fn AndroidSystemProperties.new [...]
  (var self (setmetatable {} AndroidSystemProperties))
  (AndroidSystemProperties._jinit self ...)
  self)
(fn AndroidSystemProperties.getDeviceId [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn AndroidSystemProperties.getDeviceSoftwareVersion [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getLine1Number [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getNetworkCountryIso [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getNetworkOperator [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getNetworkOperatorName [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getSimCountryIso [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getSimOperator [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getSimOperatorName [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getSimSerialNumber [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getSubscriberId [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getVoiceMailAlphaTag [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getVoiceMailNumber [self]
  self.commonStrings.DISABLE)
(fn AndroidSystemProperties.getNetworkType [self]
  (- 1))
(fn AndroidSystemProperties.getPhoneType [self]
  (- 1))
(fn AndroidSystemProperties.getBoard [self]
  Build.BOARD)
(fn AndroidSystemProperties.getBrand [self]
  Build.BRAND)
(fn AndroidSystemProperties.getDevice [self]
  Build.DEVICE)
(fn AndroidSystemProperties.getFingerprint [self]
  Build.FINGERPRINT)
(fn AndroidSystemProperties.getHost [self]
  Build.HOST)
(fn AndroidSystemProperties.getId [self]
  Build.ID)
(fn AndroidSystemProperties.getModel [self]
  Build.MODEL)
(fn AndroidSystemProperties.getProduct [self]
  Build.PRODUCT)
(fn AndroidSystemProperties.getTags [self]
  Build.TAGS)
(fn AndroidSystemProperties.getTime [self]
  Build.TIME)
(fn AndroidSystemProperties.getType [self]
  Build.TYPE)
(fn AndroidSystemProperties.getUser [self]
  Build.USER)
(set AndroidSystemProperties.SINGLETON (AndroidSystemProperties.new (: (ResourceUtil.getInstance) "getContext")))
AndroidSystemProperties

