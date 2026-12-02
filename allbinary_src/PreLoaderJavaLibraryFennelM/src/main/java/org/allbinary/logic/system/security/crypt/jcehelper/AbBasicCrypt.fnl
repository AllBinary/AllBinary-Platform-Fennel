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
(set AbBasicCrypt.__index AbBasicCrypt)
(set AbBasicCrypt.className "AbBasicCrypt")
(set AbBasicCrypt.javaClassName "org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt")
(set AbBasicCrypt.java_implements " CryptInterface ")
(do
  (set AbBasicCrypt.java_interfaces (fn []
      [CryptInterface])))
(fn AbBasicCrypt._init_fields [self]
  (if (= self.cipher nil)
    (do
      (set self.cipher nil)))
  (if (= self.secretKey nil)
    (do
      (set self.secretKey nil)))
  (if (= self.algorithm nil)
    (do
      (set self.algorithm nil)))
  (if (= self.key nil)
    (do
      (set self.key nil))))
(fn AbBasicCrypt._jinit [self algorithm key]
  (AbBasicCrypt._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.algorithm algorithm)
      (set self.key (key:getBytes))
      (self:init)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.putOE commonStrings.EXCEPTION self "AbCrypt(alg,key)" e)))
  self)
(fn AbBasicCrypt.new [...]
  (var self (setmetatable {} AbBasicCrypt))
  (AbBasicCrypt._jinit self ...)
  self)
(fn AbBasicCrypt.init [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var sunJce (SunJCE.new))
      (Security.addProvider sunJce)
      (var keySpec (: (KeySpecFactory.getInstance) "getInstance" self.algorithm self.key))
      (var keyFactory (SecretKeyFactory.getInstance self.algorithm))
      (set self.secretKey (keyFactory:generateSecret keySpec))
      (set self.cipher (Cipher.getInstance self.algorithm)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.putOE "init Failed" self commonStrings.INIT e))))
(fn AbBasicCrypt.encrypt [self array]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.cipher:init Cipher.ENCRYPT_MODE self.secretKey)
      (var ivArray (self.secretKey:getEncoded))
      (var encrypted (self.cipher:doFinal array))
      (var result (java_typed_array "B" (java_new_array 0 (+ (or ivArray.n (length ivArray)) (or encrypted.n (length encrypted))))))
      (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "ivArray Length: ") ((. (require "allbinary_java") "to_string") (or ivArray.n (length ivArray)))) self "encrypt")
      (for [index 0 (- (or ivArray.n (length ivArray)) 1)]
        (tset result (+ index 1) (. ivArray (+ index 1))))
      (for [index 0 (- (or encrypted.n (length encrypted)) 1)]
        (tset result (+ (+ index (or ivArray.n (length ivArray))) 1) (. encrypted (+ index 1))))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE "Encrypt Failed" self "encrypt" e)
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbBasicCrypt.decrypt [self array]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.cipher:init Cipher.DECRYPT_MODE self.secretKey)
      (var ivArray (java_typed_array "B" (java_new_array 0 8)))
      (for [index 0 (- 8 1)]
        (tset ivArray (+ index 1) (. array (+ index 1))))
      (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "ivArray Length: ") ((. (require "allbinary_java") "to_string") (or ivArray.n (length ivArray)))) self "encrypt")
      (var result (java_typed_array "B" (java_new_array 0 (- (or array.n (length array)) (or ivArray.n (length ivArray))))))
      (for [index (or ivArray.n (length ivArray)) (- (or array.n (length array)) 1)]
        (tset result (+ (- index (or ivArray.n (length ivArray))) 1) (. array (+ index 1))))
      (var decrypted (self.cipher:doFinal result))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE "decrypt Failed" self "decrypt" e)
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
AbBasicCrypt

