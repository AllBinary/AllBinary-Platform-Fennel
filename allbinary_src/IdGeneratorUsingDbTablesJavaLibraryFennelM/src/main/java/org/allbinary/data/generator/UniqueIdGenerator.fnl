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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var IdGeneratorEntity (java_lazy "org.allbinary.data.tables.generator.IdGeneratorEntity"))
(var IdGeneratorEntityFactory (java_lazy "org.allbinary.data.tables.generator.IdGeneratorEntityFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
  (if (= self.idGeneratorEntity_pUniqueIdGenerator nil)
    (do
      (set self.idGeneratorEntity_pUniqueIdGenerator nil)))
  (if (= self.name_f_pUniqueIdGenerator nil)
    (do
      (set self.name_f_pUniqueIdGenerator nil))))
(fn UniqueIdGenerator._jinit [self]
  (UniqueIdGenerator._init_fields self)
  (set self.idGeneratorEntity_pUniqueIdGenerator (IdGeneratorEntityFactory.getInstance))
  self)
(fn UniqueIdGenerator.new [...]
  (var self (setmetatable {} UniqueIdGenerator))
  (UniqueIdGenerator._jinit self ...)
  self)
(fn UniqueIdGenerator.initialize [self value]
  (var (try_ok try_error try_value) (pcall (fn []
      (var vector (BasicArrayListD.new))
      (vector:add self.name_f_pUniqueIdGenerator)
      (vector:add ((. (require "allbinary_java") "to_string") ((. (require "java.lang.Long") "valueOf") value)))
      (self.idGeneratorEntity_pUniqueIdGenerator:insert vector)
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
    (set self.name_f_pUniqueIdGenerator name)))
(fn UniqueIdGenerator.getNext [self]
  (var jf_ret_23 false)
  (var jf_val_23 nil)
  (do
    (if (= self.lockObject_pUniqueIdGenerator nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (var idLong (self.idGeneratorEntity_pUniqueIdGenerator:get self.name_f_pUniqueIdGenerator))
      (var newValue ((. (require "java.lang.Long") "valueOf") (+ ((. (require "allbinary_java") "number_value") idLong "longValue") 1)))
      (self.idGeneratorEntity_pUniqueIdGenerator:update self.name_f_pUniqueIdGenerator newValue)
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") idLong))))))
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
                (self.logUtil:put commonStrings.EXCEPTION self "getNext" e)))
            (set jf_ret_23 true) (set jf_val_23 "Error")))))
    (if jf_ret_23 jf_val_23
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(set UniqueIdGenerator.EXT ".unq")
UniqueIdGenerator

