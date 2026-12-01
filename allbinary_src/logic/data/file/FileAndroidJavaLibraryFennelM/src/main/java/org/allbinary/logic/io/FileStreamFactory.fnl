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
(var FileStreamFactory {})
(tset package.loaded "org.allbinary.logic.io.FileStreamFactory" FileStreamFactory)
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
(var Context (java_lazy "android.content.Context"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var AbFileInputStream (java_lazy "org.allbinary.logic.io.AbFileInputStream"))
(var AbFileOutputStream (java_lazy "org.allbinary.logic.io.AbFileOutputStream"))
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
(set FileStreamFactory.__index FileStreamFactory)
(set FileStreamFactory.className "FileStreamFactory")
(set FileStreamFactory.javaClassName "org.allbinary.logic.io.FileStreamFactory")
(fn FileStreamFactory._init_fields [self]
  (if (= self.context nil)
    (do
      (set self.context nil))))
(fn FileStreamFactory.getInstance []
  (if (rawequal FileStreamFactory.SINGLETON (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set FileStreamFactory.SINGLETON (FileStreamFactory.new (: (ResourceUtil.getInstance) "getContext")))))
  FileStreamFactory.SINGLETON)
(fn FileStreamFactory._jinit [self context]
  (FileStreamFactory._init_fields self)
  (set self.context context)
  self)
(fn FileStreamFactory.new [...]
  (var self (setmetatable {} FileStreamFactory))
  (FileStreamFactory._jinit self ...)
  self)
(fn FileStreamFactory.getFileInputStreamInstance [self path fileName]
  (AbFileInputStream.new (: (self:getContext) "openFileInput" fileName)))
(fn FileStreamFactory.getFileOutputStreamInstance [self path fileName]
  (var context (self:getContext))
  (context:deleteFile fileName)
  (AbFileOutputStream.new (context:openFileOutput fileName 0)))
(fn FileStreamFactory.delete [self path fileName]
  (: (self:getContext) "deleteFile" fileName)
  (values))
(fn FileStreamFactory.getContext [self]
  self.context)
(set FileStreamFactory.SINGLETON (. (NullUtil.getInstance) "NULL_OBJECT"))
FileStreamFactory

