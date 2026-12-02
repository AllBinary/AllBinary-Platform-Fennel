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
(set AbCrypt.__index AbCrypt)
(set AbCrypt.className "AbCrypt")
(set AbCrypt.javaClassName "org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt")
(set AbCrypt.java_implements " CryptInterface ")
(do
  (set AbCrypt.java_interfaces (fn []
      [CryptInterface])))
(fn AbCrypt._init_fields [self]
  (set self.tsUtil (TsUtil.getInstance))
  (set self.secretComposite BaseSecretComposite.NULL_SECRET_COMPOSITE)
  (if (= self.algorithm nil)
    (do
      (set self.algorithm nil))))
(fn AbCrypt._jinit [self algorithm]
  (AbCrypt._init_fields self)
  (set self.algorithm algorithm)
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
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (PreLogUtil.putOE commonStrings.EXCEPTION self commonStrings.INIT e)))
      (var key (self.tsUtil:getByteArray keyAsString))
      (var keySpec (: (KeySpecFactory.getInstance) "getInstance" self.algorithm key))
      (var keyFactory (SecretKeyFactory.getInstance self.algorithm))
      (var secretKey (keyFactory:generateSecret keySpec))
      (var cipher (Cipher.getInstance self.algorithm))
      (set self.secretComposite (SecretComposite.new secretKey cipher key)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE "init Failed" self commonStrings.INIT e))))
(fn AbCrypt.encrypt [self array]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self.secretComposite:encrypt array))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE "Encrypt Failed" self "encrypt" e)
      (. (NullUtil.getInstance) "NULL_BYTE_ARRAY"))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbCrypt.decrypt [self array]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self.secretComposite:decrypt array))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE "decrypt Failed" self "decrypt" e)
      (. (NullUtil.getInstance) "NULL_BYTE_ARRAY"))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
AbCrypt

