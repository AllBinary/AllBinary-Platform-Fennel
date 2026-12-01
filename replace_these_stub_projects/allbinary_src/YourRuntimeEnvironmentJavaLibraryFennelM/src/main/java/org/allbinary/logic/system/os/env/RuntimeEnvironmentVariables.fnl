;; Generated Code Do Not Modify
;; package org.allbinary.logic.system.os.env
(var RuntimeEnvironmentVariables {})
(tset package.loaded "org.allbinary.logic.system.os.env.RuntimeEnvironmentVariables" RuntimeEnvironmentVariables)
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
      (set keyValuePair (bufferedReader:readLine))
      keyValuePair))) nil))
        (var index (- (or (string.find keyValuePair "=" 1 true) 0) 1))
        (var key (string.sub keyValuePair (+ 0 1) index))
        (var value (string.sub keyValuePair (+ (+ index 1) 1)))
        (environmentVariables:put key value))
      (do
        (values "__jreturn" environmentVariables)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "get()" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn RuntimeEnvironmentVariables.getTempDir [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "java.io.tmpdir"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getTempDir()" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn RuntimeEnvironmentVariables.getLibraryPath [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "java.library.path"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getLibraryPath()" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn RuntimeEnvironmentVariables.getClassPath [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "java.class.path"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getClassPath()" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn RuntimeEnvironmentVariables.updateLibraryPath [self libPath]
  (var (try_ok try_error try_value) (pcall (fn []
      (var existingPath (self:getLibraryPath))
      ((. (require "java.lang.System") "setProperty") "java.library.path" (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") libPath) ((. (require "allbinary_java") "to_string") ":"))) ((. (require "allbinary_java") "to_string") existingPath)))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "updateLibraryPath()" e))))))
(fn RuntimeEnvironmentVariables.getUserHome [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "user.home"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getUserHome()" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn RuntimeEnvironmentVariables.getUserDir [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "user.dir"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getUserDir()" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(tset RuntimeEnvironmentVariables "set" (fn [self]
  (var (try_ok try_error try_value) (pcall (fn [] nil)))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "get()" e)))))))
(fn RuntimeEnvironmentVariables.setVariable [self var_jf val]
  (var (try_ok try_error try_value) (pcall (fn []
      (var process nil)
      (var operatingSystemInterface (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
      (var operatingSystems (OperatingSystems.getInstance))
      (var osName (operatingSystemInterface:getName))
      (var windowsCommand (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "cmd.exe /c set") ((. (require "allbinary_java") "to_string") var_jf))) ((. (require "allbinary_java") "to_string") "="))) ((. (require "allbinary_java") "to_string") val)))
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
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "setVariable()" e))))))
RuntimeEnvironmentVariables

