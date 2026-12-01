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
(var AndroidOperatingSystemFactory {})
(tset package.loaded "org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory" AndroidOperatingSystemFactory)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var NoOperatingSystem (java_lazy "org.allbinary.logic.system.os.NoOperatingSystem"))
(var OperatingSystems (java_lazy "org.allbinary.logic.system.os.OperatingSystems"))
(var SystemProperties (java_lazy "org.allbinary.logic.system.os.SystemProperties"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AndroidOS (java_lazy "org.allbinary.logic.system.os.android.AndroidOS"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set AndroidOperatingSystemFactory.__index AndroidOperatingSystemFactory)
(set AndroidOperatingSystemFactory.className "AndroidOperatingSystemFactory")
(set AndroidOperatingSystemFactory.javaClassName "org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory")
(fn AndroidOperatingSystemFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tsUtil (TsUtil.getInstance)))
(fn AndroidOperatingSystemFactory.getInstance []
  AndroidOperatingSystemFactory.instance_f)
(fn AndroidOperatingSystemFactory._jinit [self]
  (AndroidOperatingSystemFactory._init_fields self)
  self)
(fn AndroidOperatingSystemFactory.new [...]
  (var self (setmetatable {} AndroidOperatingSystemFactory))
  (AndroidOperatingSystemFactory._jinit self ...)
  self)
(fn AndroidOperatingSystemFactory.getOperatingSystemInstance [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var GenericOperatingSystem nil)
      (var systemProperties (SystemProperties.getInstance))
      (var osName (systemProperties:getName))
      (if (rawequal (self.tsUtil:compareTo osName (. (OperatingSystems.getInstance) "ANDROID")) 0)
        (do
          (set GenericOperatingSystem (AndroidOS.new)))
        (do
          (if (: (OperatingSystems.getInstance) "isUnknownSpecificOSAllowed")
            (do
              (set GenericOperatingSystem (AndroidOS.new)))
            (do
              (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Specific Android OS Not Supported: ") ((. (require "allbinary_java") "to_string") osName))) 0)))))
      (do
        (values "__jreturn" GenericOperatingSystem)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put "Failed to get OperatingSystem returning NoOperatingSystem" self commonStrings.GET_INSTANCE e)
      NoOperatingSystem.NO_OPERATING_SYSTEM)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set AndroidOperatingSystemFactory.instance_f (AndroidOperatingSystemFactory.new))
AndroidOperatingSystemFactory

