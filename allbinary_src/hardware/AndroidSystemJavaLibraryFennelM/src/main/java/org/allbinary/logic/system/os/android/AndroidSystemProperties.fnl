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
(var Context (java_lazy "android.content.Context"))
(var Build (java_lazy "android.os.Build"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set AndroidSystemProperties.__index AndroidSystemProperties)
(set AndroidSystemProperties.className "AndroidSystemProperties")
(set AndroidSystemProperties.javaClassName "org.allbinary.logic.system.os.android.AndroidSystemProperties")
(fn AndroidSystemProperties._init_fields [self]
  (set self.commonStrings_pAndroidSystemProperties (CommonStrings.getInstance)))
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
  self.commonStrings_pAndroidSystemProperties.DISABLE)
(fn AndroidSystemProperties.getLine1Number [self]
  self.commonStrings_pAndroidSystemProperties.DISABLE)
(fn AndroidSystemProperties.getNetworkCountryIso [self]
  self.commonStrings_pAndroidSystemProperties.DISABLE)
(fn AndroidSystemProperties.getNetworkOperator [self]
  self.commonStrings_pAndroidSystemProperties.DISABLE)
(fn AndroidSystemProperties.getNetworkOperatorName [self]
  self.commonStrings_pAndroidSystemProperties.DISABLE)
(fn AndroidSystemProperties.getSimCountryIso [self]
  self.commonStrings_pAndroidSystemProperties.DISABLE)
(fn AndroidSystemProperties.getSimOperator [self]
  self.commonStrings_pAndroidSystemProperties.DISABLE)
(fn AndroidSystemProperties.getSimOperatorName [self]
  self.commonStrings_pAndroidSystemProperties.DISABLE)
(fn AndroidSystemProperties.getSimSerialNumber [self]
  self.commonStrings_pAndroidSystemProperties.DISABLE)
(fn AndroidSystemProperties.getSubscriberId [self]
  self.commonStrings_pAndroidSystemProperties.DISABLE)
(fn AndroidSystemProperties.getVoiceMailAlphaTag [self]
  self.commonStrings_pAndroidSystemProperties.DISABLE)
(fn AndroidSystemProperties.getVoiceMailNumber [self]
  self.commonStrings_pAndroidSystemProperties.DISABLE)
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

