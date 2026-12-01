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
;; package org.allbinary.logic.system.os.solaris
(var SolarisOperatingSystemFactory {})
(tset package.loaded "org.allbinary.logic.system.os.solaris.SolarisOperatingSystemFactory" SolarisOperatingSystemFactory)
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
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var NoOperatingSystem (java_lazy "org.allbinary.logic.system.os.NoOperatingSystem"))
(var OperatingSystems (java_lazy "org.allbinary.logic.system.os.OperatingSystems"))
(var SystemProperties (java_lazy "org.allbinary.logic.system.os.SystemProperties"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SolarisOS (java_lazy "org.allbinary.logic.system.os.solaris.SolarisOS"))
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
(set SolarisOperatingSystemFactory.__index SolarisOperatingSystemFactory)
(set SolarisOperatingSystemFactory.className "SolarisOperatingSystemFactory")
(set SolarisOperatingSystemFactory.javaClassName "org.allbinary.logic.system.os.solaris.SolarisOperatingSystemFactory")
(fn SolarisOperatingSystemFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn SolarisOperatingSystemFactory.getInstance []
  SolarisOperatingSystemFactory.instance_f)
(fn SolarisOperatingSystemFactory._jinit [self]
  (SolarisOperatingSystemFactory._init_fields self)
  self)
(fn SolarisOperatingSystemFactory.new [...]
  (var self (setmetatable {} SolarisOperatingSystemFactory))
  (SolarisOperatingSystemFactory._jinit self ...)
  self)
(fn SolarisOperatingSystemFactory.getOperatingSystemInstance [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var operatingSystems (OperatingSystems.getInstance))
      (var osName (: (SystemProperties.getInstance) "getName"))
      (var operatingSystemInterface nil)
      (if (rawequal (or (or (and (< osName operatingSystems.SOLARIS) (- 1)) (and (> osName operatingSystems.SOLARIS) 1)) 0) 0)
        (do
          (set operatingSystemInterface (SolarisOS.new)))
        (do
          (if (operatingSystems:isUnknownSpecificOSAllowed)
            (do
              (set operatingSystemInterface (SolarisOS.new)))
            (do
              (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Specific Solaris OS Not Supported: ") ((. (require "allbinary_java") "to_string") osName))) 0)))))
      (do
        (values "__jreturn" operatingSystemInterface)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)))
      NoOperatingSystem.NO_OPERATING_SYSTEM)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set SolarisOperatingSystemFactory.instance_f (SolarisOperatingSystemFactory.new))
SolarisOperatingSystemFactory

