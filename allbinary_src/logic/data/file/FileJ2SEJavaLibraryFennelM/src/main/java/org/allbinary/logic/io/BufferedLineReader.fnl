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
(var BufferedLineReader {})
(tset package.loaded "org.allbinary.logic.io.BufferedLineReader" BufferedLineReader)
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
(var BufferedReader (java_lazy "java.io.BufferedReader"))
(var FileReader (java_lazy "java.io.FileReader"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbFileNativeUtil (java_lazy "org.allbinary.logic.io.file.AbFileNativeUtil"))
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
(set BufferedLineReader.__index BufferedLineReader)
(set BufferedLineReader.className "BufferedLineReader")
(set BufferedLineReader.javaClassName "org.allbinary.logic.io.BufferedLineReader")
(fn BufferedLineReader._init_fields [self]
  (if (= self.tmpIn nil)
    (do
      (set self.tmpIn nil))))
(fn BufferedLineReader._jinit [self file]
  (BufferedLineReader._init_fields self)
  (set self.tmpIn (BufferedReader.new (FileReader.new (AbFileNativeUtil.get file))))
  self)
(fn BufferedLineReader.new [...]
  (var self (setmetatable {} BufferedLineReader))
  (BufferedLineReader._jinit self ...)
  self)
(fn BufferedLineReader.readUpToLines [self readAheadIndex] nil)
(fn BufferedLineReader.readLine [self]
  (self.tmpIn:readLine))
(fn BufferedLineReader.ready [self]
  (self.tmpIn:ready))
(fn BufferedLineReader.getSize [self]
  0)
(fn BufferedLineReader.getCurrent [self]
  0)
BufferedLineReader

