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
;; package org.allbinary.data.resource
(var ResourceUtil {})
(tset package.loaded "org.allbinary.data.resource.ResourceUtil" ResourceUtil)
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
(var FileInputStream (java_lazy "java.io.FileInputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set ResourceUtil.__index ResourceUtil)
(set ResourceUtil.className "ResourceUtil")
(set ResourceUtil.javaClassName "org.allbinary.data.resource.ResourceUtil")
(fn ResourceUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.path (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.ext (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn ResourceUtil.getInstance []
  ResourceUtil.instance_f)
(fn ResourceUtil._jinit [self]
  (ResourceUtil._init_fields self)
  self)
(fn ResourceUtil.new [...]
  (var self (setmetatable {} ResourceUtil))
  (ResourceUtil._jinit self ...)
  self)
(fn ResourceUtil.setLoadingPaths [self path ext]
  (set self.path path)
  (set self.ext ext))
(fn ResourceUtil.setClassLoader [self classLoader] nil)
(fn ResourceUtil.getResourceAsStream [self resource]
  (var inputStream (self:getResourceAsStreamAtStart resource 2))
  (if (rawequal inputStream nil)
    (do
      (set inputStream (self:getResourceAsStreamAtStart resource 1))
      (if (rawequal inputStream nil)
        (do
          (error ((. (require "java.lang.Exception") "new") (tostring (: (: (StringMaker.new) "append" "Unable to obtain: ") "append" resource))) 0)))))
  inputStream)
(fn ResourceUtil.getResourceAsStreamAtStart [self resource startIndex]
  (var inputStream (FileInputStream.new (tostring (: (: (: (StringMaker.new) "append" self.path) "append" resource) "append" self.ext))))
  (if (not (rawequal inputStream nil))
    (do
      (var byteArray (java_typed_array "B" (java_new_array 0 (inputStream:available))))
      (: (StreamUtil.getInstance) "getByteArray" inputStream ((. (require "java.io.ByteArrayOutputStream") "new")) byteArray)
      (ByteArrayInputStream.new byteArray))
    (do
      inputStream)))
(fn ResourceUtil.addResource [self resource value] nil)
(set ResourceUtil.instance_f (ResourceUtil.new))
ResourceUtil

