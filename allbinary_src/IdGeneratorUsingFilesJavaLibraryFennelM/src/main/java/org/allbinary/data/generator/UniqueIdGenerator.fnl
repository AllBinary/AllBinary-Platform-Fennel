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
;; package org.allbinary.data.generator
(var UniqueIdGenerator {})
(tset package.loaded "org.allbinary.data.generator.UniqueIdGenerator" UniqueIdGenerator)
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
(var IOException (java_lazy "java.io.IOException"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbDataInputStream (java_lazy "org.allbinary.logic.io.AbDataInputStream"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var AbFileInputStream (java_lazy "org.allbinary.logic.io.AbFileInputStream"))
(var AbFileOutputStream (java_lazy "org.allbinary.logic.io.AbFileOutputStream"))
(var DataOutputStreamFactory (java_lazy "org.allbinary.logic.io.DataOutputStreamFactory"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var IdGeneratorInterface (require "org.allbinary.data.generator.IdGeneratorInterface"))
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
(set UniqueIdGenerator.__index UniqueIdGenerator)
(set UniqueIdGenerator.className "UniqueIdGenerator")
(set UniqueIdGenerator.javaClassName "org.allbinary.data.generator.UniqueIdGenerator")
(set UniqueIdGenerator.java_implements " IdGeneratorInterface ")
(do
  (set UniqueIdGenerator.java_interfaces (fn []
      [IdGeneratorInterface])))
(fn UniqueIdGenerator._init_fields [self]
  (set self.lockObject_pUniqueIdGenerator {})
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.newFile_pUniqueIdGenerator nil)
    (do
      (set self.newFile_pUniqueIdGenerator nil)))
  (set self.id_pUniqueIdGenerator 0))
(fn UniqueIdGenerator._jinit [self]
  (UniqueIdGenerator._init_fields self)
  self)
(fn UniqueIdGenerator.new [...]
  (var self (setmetatable {} UniqueIdGenerator))
  (UniqueIdGenerator._jinit self ...)
  self)
(fn UniqueIdGenerator.initialize [self value]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.newFile_pUniqueIdGenerator:createNewFile)
      (var idData (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" self.newFile_pUniqueIdGenerator))
      (idData:writeLong value)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
            (do
              (var commonStrings (CommonStrings.getInstance))
              (self.logUtil:put commonStrings.EXCEPTION self "initialize" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn UniqueIdGenerator.setFile [self filePathName name]
  (do
    (if (= self.lockObject_pUniqueIdGenerator nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.newFile_pUniqueIdGenerator (AbFile.createAbFile filePathName))))
(fn UniqueIdGenerator.getNext [self]
  (do
    (if (= self.lockObject_pUniqueIdGenerator nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var idData nil)
    (var idOutData nil)
    (var (try_ok try_error try_value) (pcall (fn []
      (var idFile (AbFileInputStream.createFromAbFile self.newFile_pUniqueIdGenerator))
      (set idData (AbDataInputStream.new idFile))
      (set self.id_pUniqueIdGenerator (idData:readLong))
      (var idOutFile (AbFileOutputStream.createFromAbFile self.newFile_pUniqueIdGenerator))
      (set idOutData (AbDataOutputStream.new idOutFile))
      (idOutData:writeLong (+ self.id_pUniqueIdGenerator 1))
      (var idLong self.id_pUniqueIdGenerator)
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") idLong))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (let [(jf_a25_0 jf_a25_1 jf_a25_2) (values (pcall (fn [e]
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "getNext" e)))
      (do
        (values "__jreturn" "Error"))) try_error))] (set try_ok jf_a25_0) (set try_error jf_a25_1) (set try_value jf_a25_2))))))
    (do
      (: (StreamUtil.getInstance) "close" idData)
      (: (StreamUtil.getInstance) "close" idOutData))
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values))))
(set UniqueIdGenerator.EXT ".unq")
UniqueIdGenerator

