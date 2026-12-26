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
(var LicenseServerInitFileUtil {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.LicenseServerInitFileUtil" LicenseServerInitFileUtil)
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
(var InputStream (java_lazy "java.io.InputStream"))
(var OutputStream (java_lazy "java.io.OutputStream"))
(var LicenseInitInfoUtil (java_lazy "org.allbinary.business.init.LicenseInitInfoUtil"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var FileStreamFactory (java_lazy "org.allbinary.logic.io.FileStreamFactory"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var FileFactory (java_lazy "org.allbinary.logic.io.file.FileFactory"))
(var SimpleFileUtil (java_lazy "org.allbinary.logic.io.file.SimpleFileUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set LicenseServerInitFileUtil.__index LicenseServerInitFileUtil)
(set LicenseServerInitFileUtil.className "LicenseServerInitFileUtil")
(set LicenseServerInitFileUtil.javaClassName "org.allbinary.logic.system.security.licensing.LicenseServerInitFileUtil")
(fn LicenseServerInitFileUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pLicenseServerInitFileUtil (CommonStrings.getInstance))
  (set self.NULL_OUTPUT_STREAM_pLicenseServerInitFileUtil (SimpleFileUtil.nullOutputStream)))
(fn LicenseServerInitFileUtil._jinit [self]
  (LicenseServerInitFileUtil._init_fields self)
  self)
(fn LicenseServerInitFileUtil.new []
  (LicenseServerInitFileUtil._jinit (setmetatable {} LicenseServerInitFileUtil)))
(fn LicenseServerInitFileUtil.init [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var filePath (. (LicenseInitInfoUtil.getInstance) "INITFILENAME"))
      (: (LicenseInitInfoUtil.getInstance) "setFilePath" (. (StringUtil.getInstance) "EMPTY_STRING"))
      (if (: (FileFactory.getInstance) "isFile" filePath)
        (do
          (self.logUtil:putF "Using Existing License File" self self.commonStrings_pLicenseServerInitFileUtil.INIT))
        (do
          (self:write))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pLicenseServerInitFileUtil.EXCEPTION self self.commonStrings_pLicenseServerInitFileUtil.INIT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn LicenseServerInitFileUtil.write [self]
  (var fileOutputStream self.NULL_OUTPUT_STREAM_pLicenseServerInitFileUtil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var resourceUtil (ResourceUtil.getInstance))
      (var filePath (. (LicenseInitInfoUtil.getInstance) "INITFILENAME"))
      (var inputStream (resourceUtil:getResourceAsStream filePath))
      (self.logUtil:putF "Writing Default License File" self self.commonStrings_pLicenseServerInitFileUtil.INIT)
      (var fileStreamFactory (FileStreamFactory.getInstance))
      (set fileOutputStream (fileStreamFactory:getFileOutputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") filePath))
      (var b 0)
      (var index 0)
      (var jf_brk_22 false)
      (while (and (not jf_brk_22) true)
        (set b (inputStream:read))
        (if (rawequal b (- 1))
          (do
            (set jf_brk_22 true)))
        (when (not jf_brk_22)
          (fileOutputStream:write b)
          (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (self.logUtil:putF (.. "Wrote Bytes: " ((. (require "allbinary_java") "to_string") index)) self self.commonStrings_pLicenseServerInitFileUtil.INIT)
      (fileOutputStream:flush)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a23_0 jf_a23_1 jf_a23_2) (values (pcall (fn [e]
      (self.logUtil:put self.commonStrings_pLicenseServerInitFileUtil.EXCEPTION self self.commonStrings_pLicenseServerInitFileUtil.INIT e)
      (values)) try_error))] (set try_ok jf_a23_0) (set try_error jf_a23_1) (set try_value jf_a23_2))))))
  (do
    (: (StreamUtil.getInstance) "close" fileOutputStream))
  (if (not try_ok)
    (do
      (error try_error 0))))
LicenseServerInitFileUtil

