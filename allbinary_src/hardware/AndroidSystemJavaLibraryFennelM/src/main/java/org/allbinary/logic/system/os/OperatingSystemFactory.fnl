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
;; package org.allbinary.logic.system.os
(var OperatingSystemFactory {})
(tset package.loaded "org.allbinary.logic.system.os.OperatingSystemFactory" OperatingSystemFactory)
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
(var AndroidOperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var NoOperatingSystem (java_lazy "org.allbinary.logic.system.os.NoOperatingSystem"))
(var OperatingSystems (java_lazy "org.allbinary.logic.system.os.OperatingSystems"))
(var SystemProperties (java_lazy "org.allbinary.logic.system.os.SystemProperties"))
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
(set OperatingSystemFactory.__index OperatingSystemFactory)
(set OperatingSystemFactory.className "OperatingSystemFactory")
(set OperatingSystemFactory.javaClassName "org.allbinary.logic.system.os.OperatingSystemFactory")
(fn OperatingSystemFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.genericOperatingSystem NoOperatingSystem.NO_OPERATING_SYSTEM)
  (set self.hasDetected false))
(fn OperatingSystemFactory.getInstance []
  OperatingSystemFactory.instance_f)
(fn OperatingSystemFactory._jinit [self]
  (OperatingSystemFactory._init_fields self)
  self)
(fn OperatingSystemFactory.new [...]
  (var self (setmetatable {} OperatingSystemFactory))
  (OperatingSystemFactory._jinit self ...)
  self)
(fn OperatingSystemFactory.getOperatingSystemInstance [self]
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var systemProperties (SystemProperties.getInstance))
      (var osName (systemProperties:getName))
      (if (not self.hasDetected)
        (do
          (set self.hasDetected true)
          (if (>= (- (or (string.find osName (. (OperatingSystems.getInstance) "ANDROID") 1 true) 0) 1) 0)
            (do
              (self.logUtil:putF "Found a Android OS" self commonStrings.GET_INSTANCE)
              (set self.genericOperatingSystem (: (AndroidOperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
              (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Operating System Info: ") "append" (tostring self.genericOperatingSystem))) self commonStrings.GET_INSTANCE)) (>= (- (or (string.find osName (. (OperatingSystems.getInstance) "HARMONY") 1 true) 0) 1) 0)
            (do
              (self.logUtil:putF "Found a Harmony OS" self commonStrings.GET_INSTANCE)
              (set self.genericOperatingSystem (: (AndroidOperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
              (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Operating System Info: ") "append" (tostring self.genericOperatingSystem))) self commonStrings.GET_INSTANCE))
            (do
              (error ((. (require "java.lang.Exception") "new") (tostring (: (: (StringMaker.new) "append" "OS Not Supported: ") "append" osName))) 0))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (set self.genericOperatingSystem NoOperatingSystem.NO_OPERATING_SYSTEM)
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)))
  self.genericOperatingSystem)
(set OperatingSystemFactory.instance_f (OperatingSystemFactory.new))
OperatingSystemFactory

