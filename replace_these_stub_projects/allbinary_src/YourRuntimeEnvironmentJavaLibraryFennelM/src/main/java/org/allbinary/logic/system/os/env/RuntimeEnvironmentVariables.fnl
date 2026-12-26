;; Generated Code Do Not Modify
;; package org.allbinary.logic.system.os.env
(var RuntimeEnvironmentVariables {})
(tset package.loaded "org.allbinary.logic.system.os.env.RuntimeEnvironmentVariables" RuntimeEnvironmentVariables)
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
(var BufferedReader (java_lazy "java.io.BufferedReader"))
(var InputStreamReader (java_lazy "java.io.InputStreamReader"))
(var Properties (java_lazy "java.util.Properties"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var OperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.OperatingSystemFactory"))
(var OperatingSystems (java_lazy "org.allbinary.logic.system.os.OperatingSystems"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set RuntimeEnvironmentVariables.__index RuntimeEnvironmentVariables)
(set RuntimeEnvironmentVariables.className "RuntimeEnvironmentVariables")
(set RuntimeEnvironmentVariables.javaClassName "org.allbinary.logic.system.os.env.RuntimeEnvironmentVariables")
(fn RuntimeEnvironmentVariables._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn RuntimeEnvironmentVariables._jinit [self]
  (RuntimeEnvironmentVariables._init_fields self)
  self)
(fn RuntimeEnvironmentVariables.new [...]
  (var self (setmetatable {} RuntimeEnvironmentVariables))
  (RuntimeEnvironmentVariables._jinit self ...)
  self)
(fn RuntimeEnvironmentVariables.getTest1 [self]
  ((. (require "java.lang.System") "getProperty") "java.java.home"))
(fn RuntimeEnvironmentVariables.getVariable [self var_jf]
  (var environmentVariables (self:get))
  (environmentVariables:getProperty var_jf))
(fn RuntimeEnvironmentVariables.get [self]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var process nil)
      (var environmentVariables (Properties.new))
      (var operatingSystemInterface (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
      (var osName (operatingSystemInterface:getName))
      (var linuxCommand "env")
      (var windowsCommand "cmd.exe /c set")
      (var solarisCommand linuxCommand)
      (var operatingSystems (OperatingSystems.getInstance))
      (if (rawequal (or (or (and (< osName operatingSystems.LINUX) (- 1)) (and (> osName operatingSystems.LINUX) 1)) 0) 0)
        (do
          (set process (: ((. (require "java.lang.Runtime") "getRuntime")) "exec" linuxCommand))) (>= (- (or (string.find osName operatingSystems.WINDOWS 1 true) 0) 1) 0)
        (do
          (set process (: ((. (require "java.lang.Runtime") "getRuntime")) "exec" windowsCommand))) (rawequal (or (or (and (< osName operatingSystems.SOLARIS) (- 1)) (and (> osName operatingSystems.SOLARIS) 1)) 0) 0)
        (do
          (set process (: ((. (require "java.lang.Runtime") "getRuntime")) "exec" solarisCommand)))
        (do
          (error ((. (require "java.lang.Exception") "new")) 0)))
      (var processInputStreamReader (InputStreamReader.new (process:getInputStream)))
      (var bufferedReader (BufferedReader.new processInputStreamReader))
      (var keyValuePair nil)
      (while (not (rawequal (pick-values 1 ((fn []
      (var java_v (bufferedReader:readLine))
      (set keyValuePair java_v)
      java_v))) nil))
        (var index (- (or (string.find keyValuePair "=" 1 true) 0) 1))
        (var key (string.sub keyValuePair (+ 0 1) index))
        (var value (string.sub keyValuePair (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)))
        (environmentVariables:put key value))
      (do
        (values "__jreturn" environmentVariables)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "get()" e)))
          (set jf_ret_25 true) (set jf_val_25 nil)))))
  (if jf_ret_25 jf_val_25
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn RuntimeEnvironmentVariables.getTempDir [self]
  (var jf_ret_29 false)
  (var jf_val_29 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "java.io.tmpdir"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "getTempDir()" e)))
          (set jf_ret_29 true) (set jf_val_29 nil)))))
  (if jf_ret_29 jf_val_29
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn RuntimeEnvironmentVariables.getLibraryPath [self]
  (var jf_ret_31 false)
  (var jf_val_31 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "java.library.path"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "getLibraryPath()" e)))
          (set jf_ret_31 true) (set jf_val_31 nil)))))
  (if jf_ret_31 jf_val_31
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn RuntimeEnvironmentVariables.getClassPath [self]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "java.class.path"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "getClassPath()" e)))
          (set jf_ret_33 true) (set jf_val_33 nil)))))
  (if jf_ret_33 jf_val_33
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn RuntimeEnvironmentVariables.updateLibraryPath [self libPath]
  (var (try_ok try_error try_value) (pcall (fn []
      (var existingPath (self:getLibraryPath))
      ((. (require "java.lang.System") "setProperty") "java.library.path" (.. ((. (require "allbinary_java") "to_string") libPath) (.. ":" ((. (require "allbinary_java") "to_string") existingPath))))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "updateLibraryPath()" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn RuntimeEnvironmentVariables.getUserHome [self]
  (var jf_ret_37 false)
  (var jf_val_37 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "user.home"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "getUserHome()" e)))
          (set jf_ret_37 true) (set jf_val_37 nil)))))
  (if jf_ret_37 jf_val_37
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn RuntimeEnvironmentVariables.getUserDir [self]
  (var jf_ret_39 false)
  (var jf_val_39 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "user.dir"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "getUserDir()" e)))
          (set jf_ret_39 true) (set jf_val_39 nil)))))
  (if jf_ret_39 jf_val_39
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(tset RuntimeEnvironmentVariables "set" (fn [self]
  (var (try_ok try_error try_value) (pcall (fn [] nil)))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "get()" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0)))))
(fn RuntimeEnvironmentVariables.setVariable [self var_jf val]
  (var (try_ok try_error try_value) (pcall (fn []
      (var process nil)
      (var operatingSystemInterface (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
      (var operatingSystems (OperatingSystems.getInstance))
      (var osName (operatingSystemInterface:getName))
      (var windowsCommand (.. "cmd.exe /c set" (.. ((. (require "allbinary_java") "to_string") var_jf) (.. "=" ((. (require "allbinary_java") "to_string") val)))))
      (if (rawequal (or (or (and (< osName operatingSystems.LINUX) (- 1)) (and (> osName operatingSystems.LINUX) 1)) 0) 0)
        (do
          (error ((. (require "java.lang.Exception") "new")) 0)) (>= (- (or (string.find osName operatingSystems.WINDOWS 1 true) 0) 1) 0)
        (do
          (set process (: ((. (require "java.lang.Runtime") "getRuntime")) "exec" windowsCommand))) (rawequal (or (or (and (< osName operatingSystems.SOLARIS) (- 1)) (and (> osName operatingSystems.SOLARIS) 1)) 0) 0)
        (do
          (error ((. (require "java.lang.Exception") "new")) 0))
        (do
          (error ((. (require "java.lang.Exception") "new")) 0))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "setVariable()" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
RuntimeEnvironmentVariables

