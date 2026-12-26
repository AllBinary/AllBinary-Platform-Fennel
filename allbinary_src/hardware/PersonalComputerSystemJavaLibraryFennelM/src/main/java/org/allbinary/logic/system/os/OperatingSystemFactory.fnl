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
(set OperatingSystemFactory.__index OperatingSystemFactory)
(set OperatingSystemFactory.className "OperatingSystemFactory")
(set OperatingSystemFactory.javaClassName "org.allbinary.logic.system.os.OperatingSystemFactory")
(fn OperatingSystemFactory._init_fields [self]
  (set self.lockObject_pOperatingSystemFactory {})
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pOperatingSystemFactory (CommonStrings.getInstance))
  (set self.genericOperatingSystem_pOperatingSystemFactory NoOperatingSystem.NO_OPERATING_SYSTEM)
  (set self.hasDetected_pOperatingSystemFactory false))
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
  (var jf_ret_24 false)
  (var jf_val_24 nil)
  (do
    (if (= self.lockObject_pOperatingSystemFactory nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (var operatingSystems (OperatingSystems.getInstance))
      (var systemProperties (SystemProperties.getInstance))
      (var osName (systemProperties:getName))
      (var osArch (systemProperties:getArch))
      (var osVersion (systemProperties:getVersion))
      (if (not self.hasDetected_pOperatingSystemFactory)
        (do
          (self.logUtil:putF (.. "osName: " ((. (require "allbinary_java") "to_string") osName)) self self.commonStrings_pOperatingSystemFactory.GET_INSTANCE)
          (set self.hasDetected_pOperatingSystemFactory true)
          (if (>= (- (or (string.find osName operatingSystems.LINUX 1 true) 0) 1) 0)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
                (do
                  (self.logUtil:putF "Found a Linux OS" self self.commonStrings_pOperatingSystemFactory.GET_INSTANCE)))
              (set self.genericOperatingSystem_pOperatingSystemFactory (: (LinuxOperatingSystemFactory.getInstance) "getOperatingSystemInstance"))) (>= (- (or (string.find osName operatingSystems.WINDOWS 1 true) 0) 1) 0)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
                (do
                  (self.logUtil:putF "Found a Windows OS" self self.commonStrings_pOperatingSystemFactory.GET_INSTANCE)))
              (set self.genericOperatingSystem_pOperatingSystemFactory (: (WindowsOperatingSystemFactory.getInstance) "getOperatingSystemInstance"))) (>= (- (or (string.find osName operatingSystems.SOLARIS 1 true) 0) 1) 0)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
                (do
                  (self.logUtil:putF "Found a Solaris OS" self self.commonStrings_pOperatingSystemFactory.GET_INSTANCE)))
              (set self.genericOperatingSystem_pOperatingSystemFactory (: (SolarisOperatingSystemFactory.getInstance) "getOperatingSystemInstance")))
            (do
              (error ((. (require "java.lang.Exception") "new") ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "OS Not Supported: ") "append" osName))) 0)))
          (var log (LogFactory.getInstanceF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "OperatingSystem Info: ") "append" (: (StringUtil.getInstance) "toString" self.genericOperatingSystem_pOperatingSystemFactory))) self self.commonStrings_pOperatingSystemFactory.GET_INSTANCE))
          (print ((. (require "allbinary_java") "to_string") log))
          (self.logUtil:putL log)))
      (do
        (values "__jreturn" self.genericOperatingSystem_pOperatingSystemFactory)))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
              (do
                (self.logUtil:put self.commonStrings_pOperatingSystemFactory.EXCEPTION self self.commonStrings_pOperatingSystemFactory.GET_INSTANCE e)))
            (set jf_ret_24 true) (set jf_val_24 NoOperatingSystem.NO_OPERATING_SYSTEM)))))
    (if jf_ret_24 jf_val_24
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(set OperatingSystemFactory.instance_f (OperatingSystemFactory.new))
OperatingSystemFactory

