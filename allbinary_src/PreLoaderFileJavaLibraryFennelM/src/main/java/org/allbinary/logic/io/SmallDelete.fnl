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
(var SmallDelete {})
(tset package.loaded "org.allbinary.logic.io.SmallDelete" SmallDelete)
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
(set SmallDelete.__index SmallDelete)
(set SmallDelete.className "SmallDelete")
(set SmallDelete.javaClassName "org.allbinary.logic.io.SmallDelete")
(fn SmallDelete._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pSmallDelete (CommonStrings.getInstance))
  (if (= self.fileName_pSmallDelete nil)
    (do
      (set self.fileName_pSmallDelete nil)))
  (if (= self.string__pSmallDelete nil)
    (do
      (set self.string__pSmallDelete nil))))
(fn SmallDelete._jinit [self fileName]
  (SmallDelete._init_fields self)
  (set self.fileName_pSmallDelete fileName)
  (set self.string__pSmallDelete (: (AbFileSystem.getInstance) "readAsString" fileName))
  self)
(fn SmallDelete.new [...]
  (var self (setmetatable {} SmallDelete))
  (SmallDelete._jinit self ...)
  self)
(fn SmallDelete.deleteAtStart [self start end_]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var beginIndex 0)
      (var endIndex 0)
      (set beginIndex (- (or (string.find self.string__pSmallDelete start 1 true) 0) 1))
      (set endIndex (- (or (string.find self.string__pSmallDelete end_ 1 true) 0) 1))
      (if (and (and (and (and (> endIndex beginIndex) (>= beginIndex 0)) (>= endIndex 0)) (< beginIndex 10)) (< endIndex 525))
        (do
          (var text (string.sub self.string__pSmallDelete (+ endIndex 1) (length self.string__pSmallDelete)))
          (var idFile (FileOutputStream.new self.fileName_pSmallDelete))
          (var idOutData (DataOutputStream.new idFile))
          (idOutData:writeBytes text)
          (do
            (values "__jreturn" true)))
        (do
          (do
            (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
            (do
              (self.logUtil:put self.commonStrings_pSmallDelete.EXCEPTION self "deleteAtStart" e)))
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
(fn SmallDelete.deleteBetween [self start end_ newText]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var beginIndex 0)
      (var endIndex 0)
      (set beginIndex (- (or (string.find self.string__pSmallDelete start 1 true) 0) 1))
      (set endIndex (- (or (string.find self.string__pSmallDelete end_ 1 true) 0) 1))
      (if (and (and (and (and (> endIndex beginIndex) (>= beginIndex 0)) (>= endIndex 0)) (< beginIndex 50)) (< endIndex 425))
        (do
          (var newStart (string.sub self.string__pSmallDelete (+ 0 1) beginIndex))
          (var text (string.sub self.string__pSmallDelete (+ (- (band (+ (+ endIndex (length end_)) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) (length self.string__pSmallDelete)))
          (var idFile (FileOutputStream.new self.fileName_pSmallDelete))
          (var idOutData (DataOutputStream.new idFile))
          (idOutData:writeBytes (.. ((. (require "allbinary_java") "to_string") newStart) (.. ((. (require "allbinary_java") "to_string") newText) ((. (require "allbinary_java") "to_string") text))))
          (do
            (values "__jreturn" true)))
        (do
          (do
            (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
            (do
              (self.logUtil:put self.commonStrings_pSmallDelete.EXCEPTION self "deleteAtStart" e)))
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
SmallDelete

