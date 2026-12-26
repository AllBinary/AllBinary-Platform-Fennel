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
;; package org.allbinary.logic.io
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var SmallInsert {})
(tset package.loaded "org.allbinary.logic.io.SmallInsert" SmallInsert)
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
(var DataOutputStream (java_lazy "java.io.DataOutputStream"))
(var FileOutputStream (java_lazy "java.io.FileOutputStream"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFileSystem (java_lazy "org.allbinary.logic.io.file.AbFileSystem"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set SmallInsert.__index SmallInsert)
(set SmallInsert.className "SmallInsert")
(set SmallInsert.javaClassName "org.allbinary.logic.io.SmallInsert")
(fn SmallInsert._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pSmallInsert (CommonStrings.getInstance))
  (if (= self.fileName_pSmallInsert nil)
    (do
      (set self.fileName_pSmallInsert nil)))
  (if (= self.string__pSmallInsert nil)
    (do
      (set self.string__pSmallInsert nil))))
(fn SmallInsert._jinit [self fileName]
  (SmallInsert._init_fields self)
  (set self.fileName_pSmallInsert fileName)
  (set self.string__pSmallInsert (: (AbFileSystem.getInstance) "readAsString" fileName))
  self)
(fn SmallInsert.new [...]
  (var self (setmetatable {} SmallInsert))
  (SmallInsert._jinit self ...)
  self)
(fn SmallInsert.atBeginning [self text]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var idFile (FileOutputStream.new self.fileName_pSmallInsert))
      (var idOutData (DataOutputStream.new idFile))
      (idOutData:writeBytes (.. ((. (require "allbinary_java") "to_string") text) ((. (require "allbinary_java") "to_string") self.string__pSmallInsert)))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
            (do
              (self.logUtil:put self.commonStrings_pSmallInsert.EXCEPTION self "insertAtBeginning" e)))
          (set jf_ret_18 true) (set jf_val_18 false)))))
  (if jf_ret_18 jf_val_18
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn SmallInsert.after [self text after]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var index (- (or (string.find self.string__pSmallInsert after 1 true) 0) 1))
      (if (< index 0)
        (do
          (print (.. "No such start: " (.. ((. (require "allbinary_java") "to_string") after) (.. " in: " ((. (require "allbinary_java") "to_string") self.string__pSmallInsert)))))
          (do
            (values "__jreturn" false)))
        (do
          (set index (- (band (+ (+ index (length after)) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var start (string.sub self.string__pSmallInsert (+ 0 1) index))
          (var end_ (string.sub self.string__pSmallInsert (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) (length self.string__pSmallInsert)))
          (var idFile (FileOutputStream.new self.fileName_pSmallInsert))
          (var idOutData (DataOutputStream.new idFile))
          (idOutData:writeBytes (.. ((. (require "allbinary_java") "to_string") start) (.. ((. (require "allbinary_java") "to_string") text) ((. (require "allbinary_java") "to_string") end_))))
          (idOutData:close)
          (idFile:close)
          (do
            (values "__jreturn" true)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
            (do
              (self.logUtil:put self.commonStrings_pSmallInsert.EXCEPTION self "after" e)))
          (set jf_ret_20 true) (set jf_val_20 false)))))
  (if jf_ret_20 jf_val_20
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn SmallInsert.atEnd [self text]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var idFile (FileOutputStream.new self.fileName_pSmallInsert))
      (var idOutData (DataOutputStream.new idFile))
      (idOutData:writeBytes (.. ((. (require "allbinary_java") "to_string") self.string__pSmallInsert) ((. (require "allbinary_java") "to_string") text)))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
            (do
              (self.logUtil:put self.commonStrings_pSmallInsert.EXCEPTION self "insertAtEnd" e)))
          (set jf_ret_22 true) (set jf_val_22 false)))))
  (if jf_ret_22 jf_val_22
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
SmallInsert

