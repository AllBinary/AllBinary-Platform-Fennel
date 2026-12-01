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
;; package org.allbinary.input.automation
(var ImageOutputData {})
(tset package.loaded "org.allbinary.input.automation.ImageOutputData" ImageOutputData)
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
(var FilePathData (java_lazy "org.allbinary.logic.io.file.FilePathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set ImageOutputData.__index ImageOutputData)
(set ImageOutputData.className "ImageOutputData")
(set ImageOutputData.javaClassName "org.allbinary.input.automation.ImageOutputData")
(fn ImageOutputData._jinit [self]
  self)
(fn ImageOutputData.new [...]
  (var self (setmetatable {} ImageOutputData))
  (ImageOutputData._jinit self ...)
  self)
(set ImageOutputData.SAVE_PATH (tostring (: (: (: (: (StringMaker.new) "append" ((. (require "java.lang.System") "getProperty") "user.dir")) "appendchar" (. (FilePathData.getInstance) "SEPARATORCHAR")) "append" "saves") "appendchar" (. (FilePathData.getInstance) "SEPARATORCHAR"))))
ImageOutputData

