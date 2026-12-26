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
;; package org.allbinary.logic.system.security.crypt.jcehelper
(var AbCrypt {})
(tset package.loaded "org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt" AbCrypt)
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
(var Security (java_lazy "java.security.Security"))
(var KeySpec (java_lazy "java.security.spec.KeySpec"))
(var Cipher (java_lazy "javax.crypto.Cipher"))
(var SecretKey (java_lazy "javax.crypto.SecretKey"))
(var SecretKeyFactory (java_lazy "javax.crypto.SecretKeyFactory"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var CryptInterface (java_lazy "org.allbinary.init.crypt.jcehelper.CryptInterface"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BouncyCastleProvider (java_lazy "org.bouncycastle.jce.provider.BouncyCastleProvider"))
(var BaseSecretComposite (java_lazy "org.allbinary.logic.system.security.crypt.jcehelper.BaseSecretComposite"))
(var KeySpecFactory (java_lazy "org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory"))
(var SecretComposite (java_lazy "org.allbinary.logic.system.security.crypt.jcehelper.SecretComposite"))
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
(set AbCrypt.__index AbCrypt)
(set AbCrypt.className "AbCrypt")
(set AbCrypt.javaClassName "org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt")
(set AbCrypt.java_implements " CryptInterface ")
(do
  (set AbCrypt.java_interfaces (fn []
      [CryptInterface])))
(fn AbCrypt._init_fields [self]
  (set self.tsUtil_pAbCrypt (TsUtil.getInstance))
  (set self.secretComposite_pAbCrypt BaseSecretComposite.NULL_SECRET_COMPOSITE)
  (if (= self.algorithm_pAbCrypt nil)
    (do
      (set self.algorithm_pAbCrypt nil))))
(fn AbCrypt._jinit [self algorithm]
  (AbCrypt._init_fields self)
  (set self.algorithm_pAbCrypt algorithm)
  self)
(fn AbCrypt.new [...]
  (var self (setmetatable {} AbCrypt))
  (AbCrypt._jinit self ...)
  self)
(fn AbCrypt.init [self keyAsString]
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var (try_ok try_error try_value) (pcall (fn []
      (Security.addProvider (BouncyCastleProvider.new))
      (values))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "Exception")
            (do
              (set try_ok true)
              (var e try_error)
              (PreLogUtil.putOE commonStrings.EXCEPTION self commonStrings.INIT e)))))
      (if (not try_ok)
        (do
          (error try_error 0)))
      (var key (self.tsUtil_pAbCrypt:getByteArray keyAsString))
      (var keySpec (: (KeySpecFactory.getInstance) "getInstance" self.algorithm_pAbCrypt key))
      (var keyFactory (SecretKeyFactory.getInstance self.algorithm_pAbCrypt))
      (var secretKey (keyFactory:generateSecret keySpec))
      (var cipher (Cipher.getInstance self.algorithm_pAbCrypt))
      (set self.secretComposite_pAbCrypt (SecretComposite.new secretKey cipher key)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE "init Failed" self commonStrings.INIT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn AbCrypt.encrypt [self array]
  (var jf_ret_23 false)
  (var jf_val_23 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self.secretComposite_pAbCrypt:encrypt array))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE "Encrypt Failed" self "encrypt" e)
          (set jf_ret_23 true) (set jf_val_23 (. (NullUtil.getInstance) "NULL_BYTE_ARRAY"))))))
  (if jf_ret_23 jf_val_23
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn AbCrypt.decrypt [self array]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self.secretComposite_pAbCrypt:decrypt array))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE "decrypt Failed" self "decrypt" e)
          (set jf_ret_25 true) (set jf_val_25 (. (NullUtil.getInstance) "NULL_BYTE_ARRAY"))))))
  (if jf_ret_25 jf_val_25
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
AbCrypt

