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
(var AbBasicCrypt {})
(tset package.loaded "org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt" AbBasicCrypt)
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
(var Provider (java_lazy "java.security.Provider"))
(var Security (java_lazy "java.security.Security"))
(var KeySpec (java_lazy "java.security.spec.KeySpec"))
(var Cipher (java_lazy "javax.crypto.Cipher"))
(var SecretKey (java_lazy "javax.crypto.SecretKey"))
(var SecretKeyFactory (java_lazy "javax.crypto.SecretKeyFactory"))
(var CryptInterface (java_lazy "org.allbinary.init.crypt.jcehelper.CryptInterface"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SunJCE (java_lazy "com.sun.crypto.provider.SunJCE"))
(var KeySpecFactory (java_lazy "org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory"))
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
(set AbBasicCrypt.__index AbBasicCrypt)
(set AbBasicCrypt.className "AbBasicCrypt")
(set AbBasicCrypt.javaClassName "org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt")
(set AbBasicCrypt.java_implements " CryptInterface ")
(do
  (set AbBasicCrypt.java_interfaces (fn []
      [CryptInterface])))
(fn AbBasicCrypt._init_fields [self]
  (if (= self.cipher_pAbBasicCrypt nil)
    (do
      (set self.cipher_pAbBasicCrypt nil)))
  (if (= self.secretKey_pAbBasicCrypt nil)
    (do
      (set self.secretKey_pAbBasicCrypt nil)))
  (if (= self.algorithm_pAbBasicCrypt nil)
    (do
      (set self.algorithm_pAbBasicCrypt nil)))
  (if (= self.key_pAbBasicCrypt nil)
    (do
      (set self.key_pAbBasicCrypt nil))))
(fn AbBasicCrypt._jinit [self algorithm key]
  (AbBasicCrypt._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.algorithm_pAbBasicCrypt algorithm)
      (set self.key_pAbBasicCrypt (key:getBytes))
      (self:init)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (PreLogUtil.putOE commonStrings.EXCEPTION self "AbCrypt(alg,key)" e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn AbBasicCrypt.new [...]
  (var self (setmetatable {} AbBasicCrypt))
  (AbBasicCrypt._jinit self ...)
  self)
(fn AbBasicCrypt.init [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var sunJce (SunJCE.new))
      (Security.addProvider sunJce)
      (var keySpec (: (KeySpecFactory.getInstance) "getInstance" self.algorithm_pAbBasicCrypt self.key_pAbBasicCrypt))
      (var keyFactory (SecretKeyFactory.getInstance self.algorithm_pAbBasicCrypt))
      (set self.secretKey_pAbBasicCrypt (keyFactory:generateSecret keySpec))
      (set self.cipher_pAbBasicCrypt (Cipher.getInstance self.algorithm_pAbBasicCrypt)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (PreLogUtil.putOE "init Failed" self commonStrings.INIT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn AbBasicCrypt.encrypt [self array]
  (var jf_ret_27 false)
  (var jf_val_27 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.cipher_pAbBasicCrypt:init Cipher.ENCRYPT_MODE self.secretKey_pAbBasicCrypt)
      (var ivArray (self.secretKey_pAbBasicCrypt:getEncoded))
      (var encrypted (self.cipher_pAbBasicCrypt:doFinal array))
      (var result (java_typed_array "B" (java_new_array 0 (- (band (+ (+ (or ivArray.n (length ivArray)) (or encrypted.n (length encrypted))) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (PreLogUtil.put (.. "ivArray Length: " ((. (require "allbinary_java") "to_string") (or ivArray.n (length ivArray)))) self "encrypt")
      (for [index 0 (- (or ivArray.n (length ivArray)) 1)]
        (tset result (+ index 1) (. ivArray (+ index 1))))
      (for [index 0 (- (or encrypted.n (length encrypted)) 1)]
        (tset result (+ (+ index (or ivArray.n (length ivArray))) 1) (. encrypted (+ index 1))))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE "Encrypt Failed" self "encrypt" e)
          (set jf_ret_27 true) (set jf_val_27 nil)))))
  (if jf_ret_27 jf_val_27
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn AbBasicCrypt.decrypt [self array]
  (var jf_ret_31 false)
  (var jf_val_31 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.cipher_pAbBasicCrypt:init Cipher.DECRYPT_MODE self.secretKey_pAbBasicCrypt)
      (var ivArray (java_typed_array "B" (java_new_array 0 8)))
      (for [index 0 (- 8 1)]
        (tset ivArray (+ index 1) (. array (+ index 1))))
      (PreLogUtil.put (.. "ivArray Length: " ((. (require "allbinary_java") "to_string") (or ivArray.n (length ivArray)))) self "encrypt")
      (var result (java_typed_array "B" (java_new_array 0 (- (or array.n (length array)) (or ivArray.n (length ivArray))))))
      (for [index (or ivArray.n (length ivArray)) (- (or array.n (length array)) 1)]
        (tset result (+ (- index (or ivArray.n (length ivArray))) 1) (. array (+ index 1))))
      (var decrypted (self.cipher_pAbBasicCrypt:doFinal result))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE "decrypt Failed" self "decrypt" e)
          (set jf_ret_31 true) (set jf_val_31 nil)))))
  (if jf_ret_31 jf_val_31
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
AbBasicCrypt

