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
;; package org.allbinary.logic.io.file.zip
(var ZipFileUtil {})
(tset package.loaded "org.allbinary.logic.io.file.zip.ZipFileUtil" ZipFileUtil)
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
(var ZipEntry (java_lazy "java.util.zip.ZipEntry"))
(var ZipInputStream (java_lazy "java.util.zip.ZipInputStream"))
(var ZipOutputStream (java_lazy "java.util.zip.ZipOutputStream"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var AbFileInputStream (java_lazy "org.allbinary.logic.io.AbFileInputStream"))
(var AbFileOutputStream (java_lazy "org.allbinary.logic.io.AbFileOutputStream"))
(var DataOutputStreamFactory (java_lazy "org.allbinary.logic.io.DataOutputStreamFactory"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileUtil (java_lazy "org.allbinary.logic.io.file.FileUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set ZipFileUtil.__index ZipFileUtil)
(set ZipFileUtil.className "ZipFileUtil")
(set ZipFileUtil.javaClassName "org.allbinary.logic.io.file.zip.ZipFileUtil")
(fn ZipFileUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pZipFileUtil (CommonStrings.getInstance)))
(fn ZipFileUtil._jinit [self]
  (ZipFileUtil._init_fields self)
  self)
(fn ZipFileUtil.new []
  (ZipFileUtil._jinit (setmetatable {} ZipFileUtil)))
(fn ZipFileUtil.getInstance []
  ZipFileUtil.instance_f)
(fn ZipFileUtil.create [self outFilename fileBasicArrayList]
  (var (try_ok try_error try_value) (pcall (fn []
      (var zipFile (AbFile.createAbFile outFilename))
      (if (zipFile:exists)
        (do
          (zipFile:delete)))
      (zipFile:createNewFile)
      (var outputStream (ZipOutputStream.new (AbFileOutputStream.createFromAbFile zipFile)))
      (var streamUtil (StreamUtil.getInstance))
      (var stringBuffer (StringMaker.new))
      (var byteArray (java_typed_array "B" (java_new_array 0 16384)))
      (var fileInputStream nil)
      (var size (fileBasicArrayList:size))
      (var current 0)
      (for [i 0 (- size 1)]
        (var file (fileBasicArrayList:get i))
        (if (file:isDirectory)
          nil (file:isFile)
          (do
            (stringBuffer:delete 0 (: stringBuffer "length"))
            (stringBuffer:appendint current)
            (stringBuffer:append " Creating Zip File Entry: ")
            (stringBuffer:append (file:getPath))
            (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "create()")
            (var (try_ok try_error try_value) (pcall (fn []
      (set fileInputStream (AbFileInputStream.createFromAbFile file))
      (outputStream:putNextEntry (ZipEntry.new (file:getPath)))
      (streamUtil:get fileInputStream outputStream byteArray)
      (outputStream:closeEntry)
      (streamUtil:close fileInputStream)
      (values))))
            (if (not try_ok)
              (do
                (set try_error ((. (require "allbinary_java") "throwable") try_error))
                (if ((. (require "allbinary_java") "catches") try_error "Exception")
                  (do
                    (set try_ok true)
                    (var e try_error)
                    (self.logUtil:putF (.. "Skipping File (Probably Local): " ((. (require "allbinary_java") "to_string") (file:getPath))) self "create()")))))
            (if (not try_ok)
              (do
                (error try_error 0)))))
        (set current (- (band (+ (+ current 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (streamUtil:close outputStream)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pZipFileUtil.EXCEPTION self "create" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn ZipFileUtil.unzip [self path zipFile fileName]
  (var buffer (java_typed_array "B" (java_new_array 0 16384)))
  (var inputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (set inputStream (ZipInputStream.new (AbFileInputStream.createFromAbFile zipFile)))
      (var zipEntry nil)
      (var stringBuffer (StringMaker.new))
      (var fileUtil (FileUtil.getInstance))
      (while (not (rawequal (pick-values 1 ((fn []
      (var java_v (inputStream:getNextEntry))
      (set zipEntry java_v)
      java_v))) nil))
        (var entryName (zipEntry:getName))
        (if (zipEntry:isDirectory)
          nil
          (do
            (var entryFile (AbFile.createAbFile (.. ((. (require "allbinary_java") "to_string") path) ((. (require "allbinary_java") "to_string") entryName))))
            (stringBuffer:delete 0 (: stringBuffer "length"))
            (stringBuffer:append "ZipEntry Name: ")
            (stringBuffer:append entryName)
            (stringBuffer:append " isFile: ")
            (stringBuffer:appendboolean (entryFile:isFile))
            (stringBuffer:append " isDirectory: ")
            (stringBuffer:appendboolean (entryFile:isDirectory))
            (stringBuffer:append " getParent: ")
            (stringBuffer:append (entryFile:getParent))
            (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "unzip")
            (var dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" entryFile))
            (fileUtil:write inputStream dataOutputStream buffer)))
        (inputStream:closeEntry)))))
  (do
    (: (StreamUtil.getInstance) "close" inputStream))
  (if (not try_ok)
    (do
      (error try_error 0))))
(set ZipFileUtil.instance_f (ZipFileUtil.new))
ZipFileUtil

