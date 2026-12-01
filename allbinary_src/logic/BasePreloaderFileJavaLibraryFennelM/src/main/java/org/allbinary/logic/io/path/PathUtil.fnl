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
;; package org.allbinary.logic.io.path
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PathUtil {})
(tset package.loaded "org.allbinary.logic.io.path.PathUtil" PathUtil)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var AbFilePath (java_lazy "org.allbinary.logic.io.path.AbFilePath"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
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
(set PathUtil.__index PathUtil)
(set PathUtil.className "PathUtil")
(set PathUtil.javaClassName "org.allbinary.logic.io.path.PathUtil")
(fn PathUtil._init_fields [self]
  (set self.abPathData (AbPathData.getInstance))
  (set self.filePathData (FilePathData.getInstance)))
(fn PathUtil.getInstance []
  PathUtil.instance_f)
(fn PathUtil._jinit [self]
  (PathUtil._init_fields self)
  self)
(fn PathUtil.new [...]
  (var self (setmetatable {} PathUtil))
  (PathUtil._jinit self ...)
  self)
(fn PathUtil.getExtensionWithAbFilePath [self abFilePath]
  (self.abPathData:getExtension (tostring abFilePath)))
(fn PathUtil.getExtensionWithAbPath [self abPath]
  (self.abPathData:getExtension (tostring abPath)))
(fn PathUtil.getWithoutExtensionWithAbFilePath [self abFilePath]
  (self:getWithoutExtension (tostring abFilePath)))
(fn PathUtil.getWithoutExtensionWithAbPath [self abPath]
  (self:getWithoutExtension (tostring abPath)))
(fn PathUtil.getWithoutExtension [self filePath]
  (var indexOfFileExtensionDelmiter (self.abPathData:getExtensionIndex filePath))
  (var pathWithoutExtension filePath)
  (if (>= indexOfFileExtensionDelmiter 0)
    (do
      (set pathWithoutExtension (string.sub filePath (+ 0 1) indexOfFileExtensionDelmiter))))
  pathWithoutExtension)
(fn PathUtil.isValid [self path]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (if (self:isValidStart path)
    (do
      (if (self:isValidEnd path)
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))))
  (if jf_ret_17 jf_val_17
    (do
    false)))
(fn PathUtil.isValidStart [self path]
  (if (or (rawequal (string.sub path (+ 0 1) (+ 0 1)) self.abPathData.SEPARATORCHAR) (rawequal (string.sub path (+ 0 1) (+ 0 1)) "."))
    (do
      true)
    (do
      false)))
(fn PathUtil.isValidEnd [self path]
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (stringValidationUtil:isEmpty path)
    (do
      false)
    (do
      (if (rawequal (string.sub path (+ (- (length path) 1) 1) (+ (- (length path) 1) 1)) self.abPathData.SEPARATORCHAR)
        (do
          true)
        (do
          false)))))
(fn PathUtil.adjustStart [self path]
  (var path path)
  (if (not (pick-values 1 (self:isValidStart path)))
    (do
      (set path (.. ((. (require "allbinary_java") "to_string") self.abPathData.SEPARATOR) ((. (require "allbinary_java") "to_string") path)))))
  path)
(fn PathUtil.adjustEnd [self path]
  (var path path)
  (if (not (pick-values 1 (self:isValidEnd path)))
    (do
      (set path (.. ((. (require "allbinary_java") "to_string") path) ((. (require "allbinary_java") "to_string") self.abPathData.SEPARATOR)))))
  path)
(fn PathUtil.adjust [self path]
  (var path path)
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (stringValidationUtil:isEmpty path)
    (do
      self.abPathData.SEPARATOR)
    (do
      (if (>= (- (or (string.find path "\\" 1 true) 0) 1) 0)
        (do
          (set path (path:replace "\\" self.abPathData.SEPARATORCHAR))))
      path)))
(fn PathUtil.removeNameFromPath [self path]
  (var endIndex (path:lastIndexOf self.abPathData.SEPARATOR))
  (if (< endIndex 0)
    (do
      (set endIndex (path:lastIndexOf self.filePathData.SEPARATORCHAR))))
  (if (< endIndex 0)
    (do
      (AbPath.createAbPath))
    (do
      (if (rawequal (length path) (+ endIndex 1))
        (do
          (self:removeNameFromPath (string.sub path (+ 0 1) (- endIndex 1))))
        (do
          (var pathWithoutName (string.sub path (+ 0 1) endIndex))
          (AbPath.new pathWithoutName (. (StringUtil.getInstance) "EMPTY_STRING")))))))
(set PathUtil.instance_f (PathUtil.new))
PathUtil

