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
(set SimpleFileUtil.__index SimpleFileUtil)
(set SimpleFileUtil.className "SimpleFileUtil")
(set SimpleFileUtil.javaClassName "org.allbinary.logic.io.file.SimpleFileUtil")
(fn SimpleFileUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.NULL_WRITER (SimpleFileUtil.nullWriter))
  (set self.NULL_READER (SimpleFileUtil.nullReader))
  (set self.commonStrings_pSimpleFileUtil (CommonStrings.getInstance))
  (set self.nullUtil_pSimpleFileUtil (NullUtil.getInstance))
  (set self.streamUtil_pSimpleFileUtil (StreamUtil.getInstance)))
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
      (var byteArray self.nullUtil_pSimpleFileUtil.NULL_BYTE_ARRAY)
      (var (try_ok try_error try_value) (pcall (fn []
      (var outputStream2 ((. (require "java.io.ByteArrayOutputStream") "new") max))
      (set byteArray (self.streamUtil_pSimpleFileUtil:getByteArray inputStream outputStream2 byteArray1))
      (self.streamUtil_pSimpleFileUtil:close inputStream)
      (values))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "Exception")
            (do
              (set try_ok true)
              (var e try_error)
              (self.streamUtil_pSimpleFileUtil:close inputStream)
              (self.logUtil:put self.commonStrings_pSimpleFileUtil.EXCEPTION self self.commonStrings_pSimpleFileUtil.ADD e)))))
      (if (not try_ok)
        (do
          (error try_error 0)))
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
            (while (and (< index (- size 1)) (not (rawequal (. byteArray (+ index 1)) (- (band (+ ((. (require "allbinary_java") "char_code") "\n") 0x80) 0xFF) 0x80))))
              (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
            (if (rawequal includeReturnLine 0)
              (do
                (if (and (> index 0) (rawequal (. byteArray (+ (- index 1) 1)) (- (band (+ ((. (require "allbinary_java") "char_code") "\r") 0x80) 0xFF) 0x80)))
                  (do
                    (set returnLine 1))
                  (do
                    (set returnLine 0)))))
            (var s ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) byteArray startIndex (- (band (+ (- (- (+ index includeReturnLine) returnLine) startIndex) 0x80000000) 0xFFFFFFFF) 0x80000000)))
            (stringList:add s)
            (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
          stringList)))))
(fn SimpleFileUtil.createStringFromArrayOfStrings [self stringArray]
  (var stringMaker (StringMaker.new))
  (var size (or stringArray.n (length stringArray)))
  (for [index 0 (- size 1)]
    (stringMaker:append (. stringArray (+ index 1))))
  ((. (require "allbinary_java") "to_string") stringMaker))
(set SimpleFileUtil.instance_f (SimpleFileUtil.new))
SimpleFileUtil

