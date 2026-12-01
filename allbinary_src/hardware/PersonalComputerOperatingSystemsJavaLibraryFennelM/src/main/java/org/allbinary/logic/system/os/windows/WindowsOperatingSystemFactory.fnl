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
              (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Specific Windows OS Not Supported: ") ((. (require "allbinary_java") "to_string") osName))) 0)))))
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
(set WindowsOperatingSystemFactory.instance_f (WindowsOperatingSystemFactory.new))
WindowsOperatingSystemFactory

