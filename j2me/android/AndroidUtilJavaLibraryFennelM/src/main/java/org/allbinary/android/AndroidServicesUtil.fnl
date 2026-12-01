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
(var List (java_lazy "java.util.List"))
(var ActivityManager (java_lazy "android.app.ActivityManager"))
(var RunningServiceInfo (java_lazy "android.app.ActivityManager.RunningServiceInfo"))
(var ComponentName (java_lazy "android.content.ComponentName"))
(var Context (java_lazy "android.content.Context"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set AndroidServicesUtil.__index AndroidServicesUtil)
(set AndroidServicesUtil.className "AndroidServicesUtil")
(set AndroidServicesUtil.javaClassName "org.allbinary.android.AndroidServicesUtil")
(fn AndroidServicesUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.resourceUtil (ResourceUtil.getInstance))
  (set self.SERVICE_LIMIT_MAX 1000)
  (set self.IS_SERVICE_RUNNING "isServiceRunning")
  (set self.SERVICE_NOT_FOUND_RUNNING "Service not found Running: "))
(fn AndroidServicesUtil._jinit [self]
  (AndroidServicesUtil._init_fields self)
  self)
(fn AndroidServicesUtil.new []
  (AndroidServicesUtil._jinit (setmetatable {} AndroidServicesUtil)))
(fn AndroidServicesUtil.getInstance []
  AndroidServicesUtil.instance_f)
(fn AndroidServicesUtil.isServiceRunning [self name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var activityManager (: (self.resourceUtil:getContext) "getSystemService" Context.ACTIVITY_SERVICE))
  (var runningServicesList (activityManager:getRunningServices self.SERVICE_LIMIT_MAX))
  (var runningServiceInfo nil)
  (var serviceComponent nil)
  (var serviceName nil)
  (var size (runningServicesList:size))
  (for [index 0 (- size 1) &until jf_ret_12]
    (set runningServiceInfo (runningServicesList:get index))
    (set serviceComponent runningServiceInfo.service)
    (set serviceName (tostring serviceComponent))
    (if (>= (- (or (string.find serviceName name 1 true) 0) 1) 0)
      (do
        (set jf_ret_12 true) (set jf_val_12 true))))
  (if jf_ret_12 jf_val_12
    (do
    (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.SERVICE_NOT_FOUND_RUNNING) ((. (require "allbinary_java") "to_string") name)) self self.IS_SERVICE_RUNNING)
    false)))
(set AndroidServicesUtil.instance_f (AndroidServicesUtil.new))
AndroidServicesUtil

