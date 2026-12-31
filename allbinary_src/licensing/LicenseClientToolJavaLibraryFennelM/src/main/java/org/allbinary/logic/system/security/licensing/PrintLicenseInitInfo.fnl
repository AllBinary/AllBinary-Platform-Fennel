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
(var LicenseInitInfo (java_lazy "org.allbinary.business.init.LicenseInitInfo"))
(var LicenseInitInfoUtil (java_lazy "org.allbinary.business.init.LicenseInitInfoUtil"))
(var FileFactory (java_lazy "org.allbinary.logic.io.file.FileFactory"))
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set PrintLicenseInitInfo.__index PrintLicenseInitInfo)
(set PrintLicenseInitInfo.className "PrintLicenseInitInfo")
(set PrintLicenseInitInfo.javaClassName "org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo")
(fn PrintLicenseInitInfo._jinit [self options]
  (: (LicenseInitInfoUtil.getInstance) "setFilePath" (.. ((. (require "allbinary_java") "to_string") PrintLicenseInitInfo.PATH) ((. (require "allbinary_java") "to_string") (. (PATH_GLOBALS.getInstance) "INIT_PATH"))))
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
      (print (.. "No Licence File at: " ((. (require "allbinary_java") "to_string") (licenseInitInfoUtil:getFilePath))))
      (LicenseInitInfo.new))))
(fn PrintLicenseInitInfo.printInitInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var licenseInitInfo (self:getLicenseInitInfo))
      (print (.. "License ID: " ((. (require "allbinary_java") "to_string") (licenseInitInfo:getLicenseId))))
      (var list_jf (licenseInitInfo:getServerList))
      (var size (list_jf:size))
      (for [index 0 (- size 1)]
        (print (.. "Lic Serv: " ((. (require "allbinary_java") "to_string") (list_jf:get index))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (io.write (tostring (.. "Error: " ((. (require "allbinary_java") "to_string") e))))
          (print (debug.traceback (tostring e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn PrintLicenseInitInfo.main [args]
  (var initInfo (PrintLicenseInitInfo.new args))
  (initInfo:printInitInfo)
  (values))
(set PrintLicenseInitInfo.PATH "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\")
PrintLicenseInitInfo

