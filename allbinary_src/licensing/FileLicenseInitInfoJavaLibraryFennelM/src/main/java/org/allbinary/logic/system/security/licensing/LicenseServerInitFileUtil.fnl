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
(set LicenseServerInitFileUtil.__index LicenseServerInitFileUtil)
(set LicenseServerInitFileUtil.className "LicenseServerInitFileUtil")
(set LicenseServerInitFileUtil.javaClassName "org.allbinary.logic.system.security.licensing.LicenseServerInitFileUtil")
(fn LicenseServerInitFileUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.NULL_OUTPUT_STREAM (SimpleFileUtil.nullOutputStream)))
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
          (self.logUtil:putF "Using Existing License File" self self.commonStrings.INIT))
        (do
          (self:write))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.INIT e))))
(fn LicenseServerInitFileUtil.write [self]
  (var fileOutputStream self.NULL_OUTPUT_STREAM)
  (var (try_ok try_error try_value) (pcall (fn []
      (var resourceUtil (ResourceUtil.getInstance))
      (var filePath (. (LicenseInitInfoUtil.getInstance) "INITFILENAME"))
      (var inputStream (resourceUtil:getResourceAsStream filePath))
      (self.logUtil:putF "Writing Default License File" self self.commonStrings.INIT)
      (var fileStreamFactory (FileStreamFactory.getInstance))
      (set fileOutputStream (fileStreamFactory:getFileOutputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") filePath))
      (var b 0)
      (var index 0)
      (var jf_brk_15 false)
      (while (and (not jf_brk_15) true)
        (set b (inputStream:read))
        (if (rawequal b (- 1))
          (do
            (set jf_brk_15 true)))
        (when (not jf_brk_15)
          (fileOutputStream:write b)
          (set index (+ index 1))))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Wrote Bytes: ") ((. (require "allbinary_java") "to_string") index)) self self.commonStrings.INIT)
      (fileOutputStream:flush)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)))
  (do
    (: (StreamUtil.getInstance) "close" fileOutputStream)))
LicenseServerInitFileUtil

