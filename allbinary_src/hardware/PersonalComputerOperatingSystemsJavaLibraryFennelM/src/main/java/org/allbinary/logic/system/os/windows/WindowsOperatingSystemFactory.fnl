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
;; package org.allbinary.logic.system.os.windows
(var WindowsOperatingSystemFactory {})
(tset package.loaded "org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory" WindowsOperatingSystemFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var NoOperatingSystem (java_lazy "org.allbinary.logic.system.os.NoOperatingSystem"))
(var OperatingSystems (java_lazy "org.allbinary.logic.system.os.OperatingSystems"))
(var SystemProperties (java_lazy "org.allbinary.logic.system.os.SystemProperties"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var WindowsOS (java_lazy "org.allbinary.logic.system.os.windows.WindowsOS"))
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
(set WindowsOperatingSystemFactory.__index WindowsOperatingSystemFactory)
(set WindowsOperatingSystemFactory.className "WindowsOperatingSystemFactory")
(set WindowsOperatingSystemFactory.javaClassName "org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory")
(fn WindowsOperatingSystemFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn WindowsOperatingSystemFactory.getInstance []
  WindowsOperatingSystemFactory.instance_f)
(fn WindowsOperatingSystemFactory._jinit [self]
  (WindowsOperatingSystemFactory._init_fields self)
  self)
(fn WindowsOperatingSystemFactory.new [...]
  (var self (setmetatable {} WindowsOperatingSystemFactory))
  (WindowsOperatingSystemFactory._jinit self ...)
  self)
(fn WindowsOperatingSystemFactory.getOperatingSystemInstance [self]
  (var jf_ret_24 false)
  (var jf_val_24 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var operatingSystems (OperatingSystems.getInstance))
      (var osName (: (SystemProperties.getInstance) "getName"))
      (var operatingSystemInterface nil)
      (if (rawequal (or (or (and (< osName operatingSystems.WINDOWS_NT) (- 1)) (and (> osName operatingSystems.WINDOWS_NT) 1)) 0) 0)
        (do
          (set operatingSystemInterface (WindowsOS.new))) (rawequal (or (or (and (< osName operatingSystems.WINDOWS_10) (- 1)) (and (> osName operatingSystems.WINDOWS_10) 1)) 0) 0)
        (do
          (set operatingSystemInterface (WindowsOS.new))) (rawequal (or (or (and (< osName operatingSystems.WINDOWS_11) (- 1)) (and (> osName operatingSystems.WINDOWS_11) 1)) 0) 0)
        (do
          (set operatingSystemInterface (WindowsOS.new))) (rawequal (or (or (and (< osName operatingSystems.WINDOWS2000) (- 1)) (and (> osName operatingSystems.WINDOWS2000) 1)) 0) 0)
        (do
          (set operatingSystemInterface (WindowsOS.new))) (rawequal (or (or (and (< osName operatingSystems.WINDOWS_XP) (- 1)) (and (> osName operatingSystems.WINDOWS_XP) 1)) 0) 0)
        (do
          (set operatingSystemInterface (WindowsOS.new))) (rawequal (or (or (and (< osName operatingSystems.WINDOWS_VISTA) (- 1)) (and (> osName operatingSystems.WINDOWS_VISTA) 1)) 0) 0)
        (do
          (set operatingSystemInterface (WindowsOS.new)))
        (do
          (if (operatingSystems:isUnknownSpecificOSAllowed)
            (do
              (set operatingSystemInterface (WindowsOS.new)))
            (do
              (error ((. (require "java.lang.Exception") "new") (.. "Specific Windows OS Not Supported: " ((. (require "allbinary_java") "to_string") osName))) 0)))))
      (do
        (values "__jreturn" operatingSystemInterface)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
            (do
              (var commonStrings (CommonStrings.getInstance))
              (self.logUtil:put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)))
          (set jf_ret_24 true) (set jf_val_24 NoOperatingSystem.NO_OPERATING_SYSTEM)))))
  (if jf_ret_24 jf_val_24
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(set WindowsOperatingSystemFactory.instance_f (WindowsOperatingSystemFactory.new))
WindowsOperatingSystemFactory

