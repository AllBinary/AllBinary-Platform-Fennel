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
(var Log (java_lazy "org.allbinary.logic.communication.log.Log"))
(var LogFactory (java_lazy "org.allbinary.logic.communication.log.LogFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LinuxOperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.linux.LinuxOperatingSystemFactory"))
(var SolarisOperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.solaris.SolarisOperatingSystemFactory"))
(var WindowsOperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory"))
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
  (set self.commonStrings (CommonStrings.getInstance))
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
  (var (try_ok try_error try_value) (pcall (fn []
      (var operatingSystems (OperatingSystems.getInstance))
      (var systemProperties (SystemProperties.getInstance))
      (var osName (systemProperties:getName))
      (var osArch (systemProperties:getArch))
      (var osVersion (systemProperties:getVersion))
      (if (not self.hasDetected)
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "osName: ") ((. (require "allbinary_java") "to_string") osName)) self self.commonStrings.GET_INSTANCE)
          (set self.hasDetected true)
          (if (>= (- (or (string.find osName operatingSystems.LINUX 1 true) 0) 1) 0)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
                (do
                  (self.logUtil:putF "Found a Linux OS" self self.commonStrings.GET_INSTANCE)))
              (set self.genericOperatingSystem (: (LinuxOperatingSystemFactory.getInstance) "getOperatingSystemInstance"))) (>= (- (or (string.find osName operatingSystems.WINDOWS 1 true) 0) 1) 0)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
                (do
                  (self.logUtil:putF "Found a Windows OS" self self.commonStrings.GET_INSTANCE)))
              (set self.genericOperatingSystem (: (WindowsOperatingSystemFactory.getInstance) "getOperatingSystemInstance"))) (>= (- (or (string.find osName operatingSystems.SOLARIS 1 true) 0) 1) 0)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
                (do
                  (self.logUtil:putF "Found a Solaris OS" self self.commonStrings.GET_INSTANCE)))
              (set self.genericOperatingSystem (: (SolarisOperatingSystemFactory.getInstance) "getOperatingSystemInstance")))
            (do
              (error ((. (require "java.lang.Exception") "new") (tostring (: (: (StringMaker.new) "append" "OS Not Supported: ") "append" osName))) 0)))
          (var log (LogFactory.getInstanceF (tostring (: (: (StringMaker.new) "append" "OperatingSystem Info: ") "append" (: (StringUtil.getInstance) "toString" self.genericOperatingSystem))) self self.commonStrings.GET_INSTANCE))
          (print (tostring log))
          (self.logUtil:putL log)))
      (do
        (values "__jreturn" self.genericOperatingSystem)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.GET_INSTANCE e)))
      NoOperatingSystem.NO_OPERATING_SYSTEM)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set OperatingSystemFactory.instance_f (OperatingSystemFactory.new))
OperatingSystemFactory

