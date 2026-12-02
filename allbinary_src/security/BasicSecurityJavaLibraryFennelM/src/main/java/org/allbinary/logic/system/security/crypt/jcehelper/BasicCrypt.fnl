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
(var BasicCrypt {})
(tset package.loaded "org.allbinary.logic.system.security.crypt.jcehelper.BasicCrypt" BasicCrypt)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var CryptInterface (java_lazy "org.allbinary.init.crypt.jcehelper.CryptInterface"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var ByteUtil (java_lazy "org.allbinary.logic.java.byteutil.ByteUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set BasicCrypt.__index BasicCrypt)
(set BasicCrypt.className "BasicCrypt")
(set BasicCrypt.javaClassName "org.allbinary.logic.system.security.crypt.jcehelper.BasicCrypt")
(set BasicCrypt.java_implements " CryptInterface ")
(do
  (set BasicCrypt.java_interfaces (fn []
      [CryptInterface])))
(fn BasicCrypt._init_fields [self]
  (set self.byteUtil (ByteUtil.getInstance))
  (if (= self.key nil)
    (do
      (set self.key nil))))
(fn BasicCrypt._jinit [self keyAsString]
  (BasicCrypt._init_fields self)
  (var key (. (NullUtil.getInstance) "NULL_BYTE_ARRAY"))
  (var (try_ok try_error try_value) (pcall (fn []
      (set key (: (TsUtil.getInstance) "getByteArray" keyAsString)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.putOE commonStrings.EXCEPTION self "AbCrypt(alg,key)" e)))
  (set self.key key)
  self)
(fn BasicCrypt.new [...]
  (var self (setmetatable {} BasicCrypt))
  (BasicCrypt._jinit self ...)
  self)
(fn BasicCrypt.encrypt [self array]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self:mutilate array))))))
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
(fn BasicCrypt.decrypt [self array]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self:mutilate array))))))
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
(fn BasicCrypt.mutilate [self array]
  (var array array)
  (var value 0)
  (for [index 0 (- (or self.key.n (length self.key)) 1)]
    (set value (. self.key (+ index 1)))
    (set array (self.byteUtil:xor array value)))
  array)
BasicCrypt

