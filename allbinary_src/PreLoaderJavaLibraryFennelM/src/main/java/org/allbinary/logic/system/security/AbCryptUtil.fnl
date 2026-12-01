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
;; package org.allbinary.logic.system.security
(var AbCryptUtil {})
(tset package.loaded "org.allbinary.logic.system.security.AbCryptUtil" AbCryptUtil)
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
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbCrypt (java_lazy "org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt"))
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
(set AbCryptUtil.__index AbCryptUtil)
(set AbCryptUtil.className "AbCryptUtil")
(set AbCryptUtil.javaClassName "org.allbinary.logic.system.security.AbCryptUtil")
(fn AbCryptUtil._init_fields [self]
  (set self.streamUtil (StreamUtil.getInstance)))
(fn AbCryptUtil.getInstance []
  AbCryptUtil.instance_f)
(fn AbCryptUtil._jinit [self]
  (AbCryptUtil._init_fields self)
  self)
(fn AbCryptUtil.new [...]
  (var self (setmetatable {} AbCryptUtil))
  (AbCryptUtil._jinit self ...)
  self)
(fn AbCryptUtil.decrypt [self inputStream key]
  (var outputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (set outputStream (self.streamUtil:get inputStream ((. (require "java.io.ByteArrayOutputStream") "new")) (java_typed_array "B" (java_new_array 0 16384))))
      (var abCrypt (AbCrypt.new (. (KeySpecFactory.getInstance) "DESEDE")))
      (abCrypt:init key)
      (do
        (values "__jreturn" (abCrypt:decrypt (outputStream:toByteArray)))))))
  (do
    (self.streamUtil:close outputStream)
    (self.streamUtil:close inputStream))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set AbCryptUtil.instance_f (AbCryptUtil.new))
AbCryptUtil

