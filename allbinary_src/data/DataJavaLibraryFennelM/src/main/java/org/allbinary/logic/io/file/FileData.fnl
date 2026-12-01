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
;; package org.allbinary.logic.io.file
(var FileData {})
(tset package.loaded "org.allbinary.logic.io.file.FileData" FileData)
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
(set FileData.__index FileData)
(set FileData.className "FileData")
(set FileData.javaClassName "org.allbinary.logic.io.file.FileData")
(fn FileData._init_fields [self]
  (set self.NAME "FILE_NAME")
  (set self.ISFILE "FILE_ISFILE")
  (set self.ISDIRECTORY "FILE_ISDIRECTORY")
  (set self.ISHIDDEN "FILE_ISHIDDEN")
  (set self.ISABSOLUTE "FILE_ISABSOLUTE")
  (set self.ROOT_NAME "FILE_ROOT_NAME")
  (set self.PATH "FILE_PATH")
  (set self.ABSOLUTE_PATH "FILE_ABSOLUTE_PATH")
  (set self.CANONICAL_PATH "FILE_CANONICAL_PATH")
  (set self.PARENT "FILE_PARENT")
  (set self.MINLEN 1)
  (set self.MAXLEN 120)
  (set self.MAXIMAGEFILESIZE 1048576)
  (set self.MINIMAGEFILESIZE 32)
  (set self.MAXDOWNLOADABLEFILESIZE (* 1048576 20))
  (set self.MINDOWNLOADABLEFILESIZE 1))
(fn FileData.getInstance []
  FileData.instance_f)
(fn FileData._jinit [self]
  (FileData._init_fields self)
  self)
(fn FileData.new [...]
  (var self (setmetatable {} FileData))
  (FileData._jinit self ...)
  self)
(set FileData.instance_f (FileData.new))
FileData

