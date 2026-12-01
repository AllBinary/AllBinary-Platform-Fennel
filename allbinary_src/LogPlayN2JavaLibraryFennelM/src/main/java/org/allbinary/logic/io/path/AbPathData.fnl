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
(var AbPathData {})
(tset package.loaded "org.allbinary.logic.io.path.AbPathData" AbPathData)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var FilePathData (java_lazy "org.allbinary.logic.io.file.FilePathData"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set AbPathData.__index AbPathData)
(set AbPathData.className "AbPathData")
(set AbPathData.javaClassName "org.allbinary.logic.io.path.AbPathData")
(fn AbPathData._init_fields [self]
  (set self.EXTENSION_SEP (. (CommonSeps.getInstance) "PERIOD"))
  (set self.SEPARATORCHAR "/")
  (set self.SEPARATOR (. (CommonSeps.getInstance) "FORWARD_SLASH")))
(fn AbPathData.getInstance []
  AbPathData.instance_f)
(fn AbPathData._jinit [self]
  (AbPathData._init_fields self)
  self)
(fn AbPathData.new [...]
  (var self (setmetatable {} AbPathData))
  (AbPathData._jinit self ...)
  self)
(fn AbPathData.getExtensionIndex [self filePath]
  (var indexOfFileExtensionDelmiter (filePath:lastIndexOf self.EXTENSION_SEP))
  (var indexOfLatDelimiter (filePath:lastIndexOf self.SEPARATORCHAR))
  (if (< indexOfFileExtensionDelmiter 0)
    (do
      (- 1))
    (do
      (if (< indexOfFileExtensionDelmiter indexOfLatDelimiter)
        (do
          (- 1))
        (do
          indexOfFileExtensionDelmiter)))))
(fn AbPathData.getExtensionWithDot [self filePath]
  (var indexOfFileExtensionDelmiter (self:getExtensionIndex filePath))
  (var extension (. (StringUtil.getInstance) "EMPTY_STRING"))
  (if (>= indexOfFileExtensionDelmiter 0)
    (do
      (set extension (string.sub filePath (+ indexOfFileExtensionDelmiter 1)))))
  extension)
(fn AbPathData.getExtension [self filePath]
  (var indexOfFileExtensionDelmiter (self:getExtensionIndex filePath))
  (var extension (. (StringUtil.getInstance) "EMPTY_STRING"))
  (if (>= indexOfFileExtensionDelmiter 0)
    (do
      (set extension (string.sub filePath (+ (+ indexOfFileExtensionDelmiter 1) 1)))))
  extension)
(fn AbPathData.getNameFromPath [self path]
  (var endIndex (path:lastIndexOf self.SEPARATORCHAR))
  (if (< endIndex 0)
    (do
      (set endIndex (path:lastIndexOf (. (FilePathData.getInstance) "SEPARATORCHAR")))))
  (if (< endIndex 0)
    (do
      path)
    (do
      (if (rawequal (length path) (+ endIndex 1))
        (do
          (var categoryName (string.sub path (+ 0 1) endIndex))
          (self:getNameFromPath categoryName))
        (do
          (var categoryName (string.sub path (+ (+ endIndex 1) 1)))
          categoryName)))))
(fn AbPathData.removeNameFromPath [self path]
  (var endIndex (path:lastIndexOf self.SEPARATORCHAR))
  (if (< endIndex 0)
    (do
      (set endIndex (path:lastIndexOf (. (FilePathData.getInstance) "SEPARATORCHAR")))))
  (if (< endIndex 0)
    (do
      (. (StringUtil.getInstance) "EMPTY_STRING"))
    (do
      (if (rawequal (length path) (+ endIndex 1))
        (do
          (self:removeNameFromPath (string.sub path (+ 0 1) (- endIndex 1))))
        (do
          (var pathWithoutName (string.sub path (+ 0 1) endIndex))
          pathWithoutName)))))
(set AbPathData.instance_f (AbPathData.new))
AbPathData

