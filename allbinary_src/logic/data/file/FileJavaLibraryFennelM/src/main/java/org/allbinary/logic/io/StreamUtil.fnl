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
(var StreamUtil {})
(tset package.loaded "org.allbinary.logic.io.StreamUtil" StreamUtil)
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
(var Closeable (java_lazy "java.io.Closeable"))
(var InputStream (java_lazy "java.io.InputStream"))
(var OutputStream (java_lazy "java.io.OutputStream"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set StreamUtil.__index StreamUtil)
(set StreamUtil.className "StreamUtil")
(set StreamUtil.javaClassName "org.allbinary.logic.io.StreamUtil")
(fn StreamUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn StreamUtil.getInstance []
  StreamUtil.instance_f)
(fn StreamUtil._jinit [self]
  (StreamUtil._init_fields self)
  self)
(fn StreamUtil.new [...]
  (var self (setmetatable {} StreamUtil))
  (StreamUtil._jinit self ...)
  self)
(fn StreamUtil.get [self inputStream outputStream buffer]
  (var len 0)
  (var jf_brk_13 false)
  (while (and (not jf_brk_13) true)
    (set len (inputStream:read buffer 0 (or buffer.n (length buffer))))
    (if (not (rawequal len (- 1)))
      nil
      (do
        (set jf_brk_13 true)))
    (when (not jf_brk_13)
      (outputStream:write buffer 0 len)))
  outputStream)
(fn StreamUtil.getByteArray [self inputStream outputStream2 byteArray]
  (var outputStream outputStream2)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:get inputStream outputStream byteArray)
      (do
        (values "__jreturn" (outputStream:toByteArray))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (do
    (self:close outputStream))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn StreamUtil.close [self closeable]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal closeable nil))
        (do
          (closeable:close)))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.CLOSE e)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set StreamUtil.instance_f (StreamUtil.new))
StreamUtil

