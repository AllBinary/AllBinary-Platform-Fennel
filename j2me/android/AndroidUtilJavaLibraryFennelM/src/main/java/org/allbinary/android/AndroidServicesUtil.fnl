;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2019 AllBinary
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
;; package org.allbinary.android
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AndroidServicesUtil {})
(tset package.loaded "org.allbinary.android.AndroidServicesUtil" AndroidServicesUtil)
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
(var List (java_lazy "java.util.List"))
(var ActivityManager (java_lazy "android.app.ActivityManager"))
(var RunningServiceInfo (java_lazy "android.app.ActivityManager.RunningServiceInfo"))
(var ComponentName (java_lazy "android.content.ComponentName"))
(var Context (java_lazy "android.content.Context"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set AndroidServicesUtil.__index AndroidServicesUtil)
(set AndroidServicesUtil.className "AndroidServicesUtil")
(set AndroidServicesUtil.javaClassName "org.allbinary.android.AndroidServicesUtil")
(fn AndroidServicesUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.resourceUtil_pAndroidServicesUtil (ResourceUtil.getInstance))
  (set self.SERVICE_LIMIT_MAX_pAndroidServicesUtil 1000)
  (set self.IS_SERVICE_RUNNING_pAndroidServicesUtil "isServiceRunning")
  (set self.SERVICE_NOT_FOUND_RUNNING_pAndroidServicesUtil "Service not found Running: "))
(fn AndroidServicesUtil._jinit [self]
  (AndroidServicesUtil._init_fields self)
  self)
(fn AndroidServicesUtil.new []
  (AndroidServicesUtil._jinit (setmetatable {} AndroidServicesUtil)))
(fn AndroidServicesUtil.getInstance []
  AndroidServicesUtil.instance_f)
(fn AndroidServicesUtil.isServiceRunning [self name]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (var activityManager (: (self.resourceUtil_pAndroidServicesUtil:getContext) "getSystemService" Context.ACTIVITY_SERVICE))
  (var runningServicesList (activityManager:getRunningServices self.SERVICE_LIMIT_MAX_pAndroidServicesUtil))
  (var runningServiceInfo nil)
  (var serviceComponent nil)
  (var serviceName nil)
  (var size (runningServicesList:size))
  (for [index 0 (- size 1) &until jf_ret_19]
    (set runningServiceInfo (runningServicesList:get index))
    (set serviceComponent runningServiceInfo.service)
    (set serviceName ((. (require "allbinary_java") "to_string") serviceComponent))
    (if (>= (- (or (string.find serviceName name 1 true) 0) 1) 0)
      (do
        (set jf_ret_19 true) (set jf_val_19 true))))
  (if jf_ret_19 jf_val_19
    (do
    (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.SERVICE_NOT_FOUND_RUNNING_pAndroidServicesUtil) ((. (require "allbinary_java") "to_string") name)) self self.IS_SERVICE_RUNNING_pAndroidServicesUtil)
    false)))
(set AndroidServicesUtil.instance_f (AndroidServicesUtil.new))
AndroidServicesUtil

