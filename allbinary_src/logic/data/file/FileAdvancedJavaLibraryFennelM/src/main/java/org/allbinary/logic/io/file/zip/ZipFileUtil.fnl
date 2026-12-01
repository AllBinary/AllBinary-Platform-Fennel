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
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set ZipFileUtil.__index ZipFileUtil)
(set ZipFileUtil.className "ZipFileUtil")
(set ZipFileUtil.javaClassName "org.allbinary.logic.io.file.zip.ZipFileUtil")
(fn ZipFileUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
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
            (self.logUtil:putF (tostring stringBuffer) self "create()")
            (var (try_ok try_error try_value) (pcall (fn []
      (set fileInputStream (AbFileInputStream.createFromAbFile file))
      (outputStream:putNextEntry (ZipEntry.new (file:getPath)))
      (streamUtil:get fileInputStream outputStream byteArray)
      (outputStream:closeEntry)
      (streamUtil:close fileInputStream)
      (values))))
            (if (not try_ok)
              (do
                (var e try_error)
                (if (not= (type e) "table")
                  (do
                    (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
                (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Skipping File (Probably Local): ") ((. (require "allbinary_java") "to_string") (file:getPath))) self "create()")))))
        (set current (+ current 1)))
      (streamUtil:close outputStream)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "create" e))))
(fn ZipFileUtil.unzip [self path zipFile fileName]
  (var buffer (java_typed_array "B" (java_new_array 0 16384)))
  (var inputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (set inputStream (ZipInputStream.new (AbFileInputStream.createFromAbFile zipFile)))
      (var zipEntry nil)
      (var stringBuffer (StringMaker.new))
      (var fileUtil (FileUtil.getInstance))
      (while (not (rawequal (pick-values 1 ((fn []
      (set zipEntry (inputStream:getNextEntry))
      zipEntry))) nil))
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
            (self.logUtil:putF (tostring stringBuffer) self "unzip")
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

