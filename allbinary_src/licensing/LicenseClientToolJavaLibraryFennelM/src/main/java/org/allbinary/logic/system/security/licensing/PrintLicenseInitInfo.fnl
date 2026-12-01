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
(var PrintLicenseInitInfo {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo" PrintLicenseInitInfo)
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
(var LicenseInitInfo (java_lazy "org.allbinary.business.init.LicenseInitInfo"))
(var LicenseInitInfoUtil (java_lazy "org.allbinary.business.init.LicenseInitInfoUtil"))
(var FileFactory (java_lazy "org.allbinary.logic.io.file.FileFactory"))
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set PrintLicenseInitInfo.__index PrintLicenseInitInfo)
(set PrintLicenseInitInfo.className "PrintLicenseInitInfo")
(set PrintLicenseInitInfo.javaClassName "org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo")
(fn PrintLicenseInitInfo._jinit [self options]
  (: (LicenseInitInfoUtil.getInstance) "setFilePath" (+ PrintLicenseInitInfo.PATH (. (PATH_GLOBALS.getInstance) "INIT_PATH")))
  self)
(fn PrintLicenseInitInfo.new [...]
  (var self (setmetatable {} PrintLicenseInitInfo))
  (PrintLicenseInitInfo._jinit self ...)
  self)
(fn PrintLicenseInitInfo.getLicenseInitInfo [self]
  (var licenseInitInfoUtil (LicenseInitInfoUtil.getInstance))
  (if (: (FileFactory.getInstance) "isFile" (licenseInitInfoUtil:getFilePath))
    (do
      (licenseInitInfoUtil:read))
    (do
      (print (.. ((. (require "allbinary_java") "to_string") "No Licence File at: ") ((. (require "allbinary_java") "to_string") (licenseInitInfoUtil:getFilePath))))
      (LicenseInitInfo.new))))
(fn PrintLicenseInitInfo.printInitInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var licenseInitInfo (self:getLicenseInitInfo))
      (print (.. ((. (require "allbinary_java") "to_string") "License ID: ") ((. (require "allbinary_java") "to_string") (licenseInitInfo:getLicenseId))))
      (var list_jf (licenseInitInfo:getServerList))
      (var size (list_jf:size))
      (for [index 0 (- size 1)]
        (print (.. ((. (require "allbinary_java") "to_string") "Lic Serv: ") ((. (require "allbinary_java") "to_string") (list_jf:get index))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (io.write (tostring (.. ((. (require "allbinary_java") "to_string") "Error: ") ((. (require "allbinary_java") "to_string") e))))
      (print (debug.traceback (tostring e))))))
(fn PrintLicenseInitInfo.main [args]
  (var initInfo (PrintLicenseInitInfo.new args))
  (initInfo:printInitInfo)
  (values))
(set PrintLicenseInitInfo.PATH "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\")
PrintLicenseInitInfo

