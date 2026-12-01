;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var FileUtil2 {})
(tset package.loaded "org.allbinary.logic.io.file.FileUtil2" FileUtil2)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFileInputStream (java_lazy "org.allbinary.logic.io.AbFileInputStream"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var SimpleFileUtil (java_lazy "org.allbinary.logic.io.file.SimpleFileUtil"))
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
(set FileUtil2.__index FileUtil2)
(set FileUtil2.className "FileUtil2")
(set FileUtil2.javaClassName "org.allbinary.logic.io.file.FileUtil2")
(fn FileUtil2._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.streamUtil (StreamUtil.getInstance)))
(fn FileUtil2.getInstance []
  FileUtil2.instance_f)
(fn FileUtil2._jinit [self]
  (FileUtil2._init_fields self)
  self)
(fn FileUtil2.new [...]
  (var self (setmetatable {} FileUtil2))
  (FileUtil2._jinit self ...)
  self)
(fn FileUtil2.loadFileAsList [self file max byteArray1]
  (var inputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (set inputStream (AbFileInputStream.createFromAbFile file)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.ADD e)))
  (: (SimpleFileUtil.getInstance) "loadFileAsList" inputStream max byteArray1))
(set FileUtil2.instance_f (FileUtil2.new))
FileUtil2

