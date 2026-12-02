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
;; package org.allbinary.init.crypt.jcehelper
(var BasicCryptUtil {})
(tset package.loaded "org.allbinary.init.crypt.jcehelper.BasicCryptUtil" BasicCryptUtil)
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
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CryptInterface (java_lazy "org.allbinary.init.crypt.jcehelper.CryptInterface"))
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
(set BasicCryptUtil.__index BasicCryptUtil)
(set BasicCryptUtil.className "BasicCryptUtil")
(set BasicCryptUtil.javaClassName "org.allbinary.init.crypt.jcehelper.BasicCryptUtil")
(fn BasicCryptUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tsUtil (TsUtil.getInstance))
  (set self.XML_START "<?xml"))
(fn BasicCryptUtil._jinit [self]
  (BasicCryptUtil._init_fields self)
  self)
(fn BasicCryptUtil.new []
  (BasicCryptUtil._jinit (setmetatable {} BasicCryptUtil)))
(fn BasicCryptUtil.getInstance []
  BasicCryptUtil.instance_f)
(fn BasicCryptUtil.getDecryptedInputStream [self inputStream cryptInterface]
  (var buffer ((. (require "java.io.ByteArrayOutputStream") "new")))
  (var ch 0)
  (var jf_brk_13 false)
  (while (and (not jf_brk_13) true)
    (set ch (inputStream:read))
    (if (rawequal ch (- 1))
      (do
        (set jf_brk_13 true)))
    (when (not jf_brk_13)
      (buffer:write ch)))
  (var decrypted (cryptInterface:decrypt (buffer:toByteArray)))
  (var decryptedString ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) decrypted))
  (var index (- (or (string.find decryptedString self.XML_START 1 true) 0) 1))
  (if (> index 0)
    (do
      (set decryptedString (string.sub decryptedString (+ index 1)))))
  (ByteArrayInputStream.new (self.tsUtil:getByteArray decryptedString)))
(set BasicCryptUtil.instance_f (BasicCryptUtil.new))
BasicCryptUtil

