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
(var BufferedIOUtil {})
(tset package.loaded "org.allbinary.logic.io.BufferedIOUtil" BufferedIOUtil)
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
(var BufferedWriter (java_lazy "java.io.BufferedWriter"))
(var FileReader (java_lazy "java.io.FileReader"))
(var FileWriter (java_lazy "java.io.FileWriter"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbFileNativeUtil (java_lazy "org.allbinary.logic.io.file.AbFileNativeUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set BufferedIOUtil.__index BufferedIOUtil)
(set BufferedIOUtil.className "BufferedIOUtil")
(set BufferedIOUtil.javaClassName "org.allbinary.logic.io.BufferedIOUtil")
(fn BufferedIOUtil._jinit [self]
  self)
(fn BufferedIOUtil.new []
  (BufferedIOUtil._jinit (setmetatable {} BufferedIOUtil)))
(fn BufferedIOUtil.copy [backupFile backupFileBak]
  (var line (. (StringUtil.getInstance) "EMPTY_STRING"))
  (var tmpOut (BufferedWriter.new (FileWriter.new (AbFileNativeUtil.get backupFileBak))))
  (var tmpIn (BufferedReader.new (FileReader.new (AbFileNativeUtil.get backupFile))))
  (while (tmpIn:ready)
    (set line (tmpIn:readLine))
    (tmpOut:write line 0 (length line))
    (tmpOut:newLine))
  (tmpOut:flush)
  (values))
BufferedIOUtil

