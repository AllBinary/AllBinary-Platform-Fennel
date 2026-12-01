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
;; package org.allbinary.logic.system.security.licensing
(var SetLicenseInitInfo {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.SetLicenseInitInfo" SetLicenseInitInfo)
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
(var LicenseInitInfo (java_lazy "org.allbinary.business.init.LicenseInitInfo"))
(var LicenseInitInfoUtil (java_lazy "org.allbinary.business.init.LicenseInitInfoUtil"))
(var FileFactory (java_lazy "org.allbinary.logic.io.file.FileFactory"))
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var File (java_lazy "java.io.File"))
(var FileReader (java_lazy "java.io.FileReader"))
(var LineNumberReader (java_lazy "java.io.LineNumberReader"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var PrintLicenseInitInfo (java_lazy "org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo"))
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
(set SetLicenseInitInfo.__index SetLicenseInitInfo)
(set SetLicenseInitInfo.className "SetLicenseInitInfo")
(set SetLicenseInitInfo.javaClassName "org.allbinary.logic.system.security.licensing.SetLicenseInitInfo")
(fn SetLicenseInitInfo._init_fields [self]
  (set self.vector (BasicArrayListD.new)))
(fn SetLicenseInitInfo._jinit [self options]
  (SetLicenseInitInfo._init_fields self)
  (: (LicenseInitInfoUtil.getInstance) "setFilePath" (+ PrintLicenseInitInfo.PATH (. (PATH_GLOBALS.getInstance) "INIT_PATH")))
  (for [index 1 (- (or options.n (length options)) 1)]
    (self.vector:add (. options (+ index 1))))
  self)
(fn SetLicenseInitInfo.new [...]
  (var self (setmetatable {} SetLicenseInitInfo))
  (SetLicenseInitInfo._jinit self ...)
  self)
(fn SetLicenseInitInfo.getLicenseInitInfo [self]
  (var licenseInitInfoUtil (LicenseInitInfoUtil.getInstance))
  (if (: (FileFactory.getInstance) "isFile" licenseInitInfoUtil.INITFILENAME)
    (do
      (licenseInitInfoUtil:read))
    (do
      (LicenseInitInfo.new))))
(fn SetLicenseInitInfo.createNewLicenseInitInfo [self licenceServerVector]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal licenceServerVector nil)
        (do
          (error ((. (require "java.lang.Exception") "new") "null BasicArrayList Passed - Just Make Empty if you want") 0)))
      (var licenseInitInfo (self:getLicenseInitInfo))
      (print "License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")
      (licenseInitInfo:clearServers)
      (var file (File.new (.. ((. (require "allbinary_java") "to_string") PrintLicenseInitInfo.PATH) ((. (require "allbinary_java") "to_string") "licenseservers.txt"))))
      (var reader (FileReader.new file))
      (var lineNumberReader (LineNumberReader.new reader))
      (while (lineNumberReader:ready)
        (licenseInitInfo:addServer (lineNumberReader:readLine)))
      (: (LicenseInitInfoUtil.getInstance) "write" licenseInitInfo)
      (: (LicenseInitInfoUtil.getInstance) "read")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (io.write (tostring (.. ((. (require "allbinary_java") "to_string") "Error: ") ((. (require "allbinary_java") "to_string") e))))
      (print (debug.traceback (tostring e))))))
(fn SetLicenseInitInfo.main [args]
  (var initInfo (SetLicenseInitInfo.new args))
  (initInfo:createNewLicenseInitInfo (BasicArrayListD.new))
  (values))
(set SetLicenseInitInfo.stdinput (BufferedReader.new (InputStreamReader.new (. (require "java.lang.System") "in_"))))
SetLicenseInitInfo

