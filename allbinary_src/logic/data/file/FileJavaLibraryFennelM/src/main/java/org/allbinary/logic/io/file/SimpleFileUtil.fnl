;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.logic.io.file
(var SimpleFileUtil {})
(tset package.loaded "org.allbinary.logic.io.file.SimpleFileUtil" SimpleFileUtil)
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
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var OutputStream (java_lazy "java.io.OutputStream"))
(var Reader (java_lazy "java.io.Reader"))
(var Writer (java_lazy "java.io.Writer"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var NullOutputStream (java_lazy "org.allbinary.logic.io.NullOutputStream"))
(var NullReader (java_lazy "org.allbinary.logic.io.NullReader"))
(var NullWriter (java_lazy "org.allbinary.logic.io.NullWriter"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set SimpleFileUtil.__index SimpleFileUtil)
(set SimpleFileUtil.className "SimpleFileUtil")
(set SimpleFileUtil.javaClassName "org.allbinary.logic.io.file.SimpleFileUtil")
(fn SimpleFileUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.NULL_WRITER (SimpleFileUtil.nullWriter))
  (set self.NULL_READER (SimpleFileUtil.nullReader))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.nullUtil (NullUtil.getInstance))
  (set self.streamUtil (StreamUtil.getInstance)))
(fn SimpleFileUtil._jinit [self]
  (SimpleFileUtil._init_fields self)
  self)
(fn SimpleFileUtil.new []
  (SimpleFileUtil._jinit (setmetatable {} SimpleFileUtil)))
(fn SimpleFileUtil.getInstance []
  SimpleFileUtil.instance_f)
(fn SimpleFileUtil.nullOutputStream []
  NullOutputStream.NULL_OUTPUT_STREAM)
(fn SimpleFileUtil.nullWriter []
  NullWriter.NULL_WRITER)
(fn SimpleFileUtil.nullReader []
  NullReader.NULL_READER)
(fn SimpleFileUtil.loadFileAsList [self inputStream max byteArray1]
  (self:loadFileAsListReturnLine inputStream max byteArray1 0))
(fn SimpleFileUtil.loadFileAsListReturnLine [self inputStream max byteArray1 includeReturnLine]
  (var stringList (BasicArrayListD.new))
  (if (rawequal inputStream nil)
    (do
      stringList)
    (do
      (var byteArray self.nullUtil.NULL_BYTE_ARRAY)
      (var (try_ok try_error try_value) (pcall (fn []
      (var outputStream2 ((. (require "java.io.ByteArrayOutputStream") "new") max))
      (set byteArray (self.streamUtil:getByteArray inputStream outputStream2 byteArray1))
      (self.streamUtil:close inputStream)
      (values))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (self.streamUtil:close inputStream)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.ADD e)))
      (if (rawequal byteArray nil)
        (do
          stringList)
        (do
          (var size (or byteArray.n (length byteArray)))
          (var index 0)
          (var startIndex 0)
          (var returnLine 0)
          (while (< index size)
            (set startIndex index)
            (while (and (< index (- size 1)) (not (rawequal (. byteArray (+ index 1)) ((. (require "allbinary_java") "char_code") "\n"))))
              (set index (+ index 1)))
            (if (rawequal includeReturnLine 0)
              (do
                (if (and (> index 0) (rawequal (. byteArray (+ (- index 1) 1)) ((. (require "allbinary_java") "char_code") "\r")))
                  (do
                    (set returnLine 1))
                  (do
                    (set returnLine 0)))))
            (var s ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) byteArray startIndex (- (- (+ index includeReturnLine) returnLine) startIndex)))
            (stringList:add s)
            (set index (+ index 1)))
          stringList)))))
(fn SimpleFileUtil.createStringFromArrayOfStrings [self stringArray]
  (var stringMaker (StringMaker.new))
  (var size (or stringArray.n (length stringArray)))
  (for [index 0 (- size 1)]
    (stringMaker:append (. stringArray (+ index 1))))
  (tostring stringMaker))
(set SimpleFileUtil.instance_f (SimpleFileUtil.new))
SimpleFileUtil

