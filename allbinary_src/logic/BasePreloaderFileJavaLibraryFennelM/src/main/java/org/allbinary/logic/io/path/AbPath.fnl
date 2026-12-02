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
(var AbPath {})
(tset package.loaded "org.allbinary.logic.io.path.AbPath" AbPath)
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
(var FilePathUtil (java_lazy "org.allbinary.logic.io.file.FilePathUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var PathUtil (java_lazy "org.allbinary.logic.io.path.PathUtil"))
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
(set AbPath.__index AbPath)
(set AbPath.className "AbPath")
(set AbPath.javaClassName "org.allbinary.logic.io.path.AbPath")
(fn AbPath._init_fields [self]
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.abPathData (AbPathData.getInstance))
  (set self.abPathUtil (PathUtil.getInstance))
  (set self.EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.schema self.EMPTY_STRING)
  (set self.path self.EMPTY_STRING)
  (set self.nameP self.EMPTY_STRING)
  (set self.hasSchemaP false)
  (set self.numberOfSeps 0))
(fn AbPath.createAbPath []
  (var (try_ok try_error try_value) (pcall (fn []
      (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
      (do
        (values "__jreturn" (AbPath.new EMPTY_STRING EMPTY_STRING))))))
  (if (not try_ok)
    (do
      (var ex try_error)
      (if (not= (type ex) "table")
        (do
          (set ex ((. (require "java.lang.RuntimeException") "new") (tostring ex)))))
      (error ((. (require "java.lang.RuntimeException") "new")) 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn AbPath._jinit [self aPath name]
  (AbPath._init_fields self)
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty aPath)))
    (do
      (set self.schema (self:getSchema aPath))
      (set self.nameP name)
      (set self.path (self.abPathUtil:adjustEnd (self.abPathUtil:adjust (self:getPathFromPath aPath)))))
    (do
      (self:init)
      (if (not (pick-values 1 (stringValidationUtil:isEmpty name)))
        (do
          (set self.nameP name)))))
  self)
(fn AbPath.new [...]
  (var self (setmetatable {} AbPath))
  (AbPath._jinit self ...)
  self)
(fn AbPath.init [self]
  (set self.schema self.EMPTY_STRING)
  (self:setPath self.abPathData.SEPARATOR)
  (set self.nameP self.EMPTY_STRING))
(fn AbPath.getSchema [self aPath]
  (var beginIndex (- (or (string.find aPath self.commonSeps.COLON 1 true) 0) 1))
  (if (>= beginIndex 0)
    (do
      (set self.hasSchemaP true)
      (string.sub aPath (+ 0 1) beginIndex))
    (do
      (set self.hasSchemaP false)
      self.EMPTY_STRING)))
(fn AbPath.hasSchema [self]
  self.hasSchemaP)
(fn AbPath.getPathFromPath [self aPath]
  (var filePathData (FilePathData.getInstance))
  (var tempPath aPath)
  (if (not (pick-values 1 (self:hasSchema)))
    (do
      (set tempPath (self.abPathUtil:adjustStart tempPath)))
    (do
      (var beginIndex (- (or (string.find tempPath self.commonSeps.COLON 1 true) 0) 1))
      (if (>= beginIndex 0)
        (do
          (set beginIndex (+ beginIndex 1))
          (while (or (rawequal (string.sub tempPath (+ beginIndex 1) (+ beginIndex 1)) self.abPathData.SEPARATORCHAR) (rawequal (string.sub tempPath (+ beginIndex 1) (+ beginIndex 1)) filePathData.SEPARATORCHAR))
            (set beginIndex (+ beginIndex 1))
            (set self.numberOfSeps (+ self.numberOfSeps 1))
            (if (> self.numberOfSeps 2)
              (do
                (error ((. (require "java.lang.Exception") "new") "Should Not Have More Than Two Seps") 0))))
          (set tempPath (string.sub tempPath (+ beginIndex 1) (length tempPath)))))))
  tempPath)
(fn AbPath.setName [self name]
  (set self.nameP name))
(fn AbPath.getName [self]
  self.nameP)
(fn AbPath.toString [self]
  (var stringBuffer (StringMaker.new))
  (if (self:hasSchema)
    (do
      (stringBuffer:append self.schema)
      (stringBuffer:append AbPath.NETWORK_SEP)))
  (stringBuffer:append (self:getPath))
  (stringBuffer:append self.nameP)
  (tostring stringBuffer))
(do
  (set AbPath.__tostring (fn [self]
      (self:toString))))
(fn AbPath.toFileSystemString [self]
  (if (self:hasSchema)
    (do
      (var filePathData (FilePathData.getInstance))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.schema)
      (stringBuffer:append self.commonSeps.COLON)
      (stringBuffer:append filePathData.PATH_START)
      (stringBuffer:append (FilePathUtil.adjust (self:getPath)))
      (stringBuffer:append self.nameP)
      (tostring stringBuffer))
    (do
      (.. ((. (require "allbinary_java") "to_string") (FilePathUtil.adjust (self:getPath))) ((. (require "allbinary_java") "to_string") self.nameP)))))
(fn AbPath.getPath [self]
  self.path)
(fn AbPath.setPath [self path]
  (set self.path path))
(set AbPath.NETWORK_SEP ":/")
AbPath

