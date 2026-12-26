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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set AbPath.__index AbPath)
(set AbPath.className "AbPath")
(set AbPath.javaClassName "org.allbinary.logic.io.path.AbPath")
(fn AbPath._init_fields [self]
  (set self.commonSeps_pAbPath (CommonSeps.getInstance))
  (set self.abPathData_pAbPath (AbPathData.getInstance))
  (set self.abPathUtil_pAbPath (PathUtil.getInstance))
  (set self.EMPTY_STRING_pAbPath (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.schema self.EMPTY_STRING_pAbPath)
  (set self.path_pAbPath self.EMPTY_STRING_pAbPath)
  (set self.nameP self.EMPTY_STRING_pAbPath)
  (set self.hasSchemaP_pAbPath false)
  (set self.numberOfSeps_pAbPath 0))
(fn AbPath.createAbPath []
  (var (try_ok try_error try_value) (pcall (fn []
      (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
      (do
        (values "__jreturn" (AbPath.new EMPTY_STRING EMPTY_STRING))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var ex try_error)
          (error ((. (require "java.lang.RuntimeException") "new")) 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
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
      (set self.path_pAbPath (self.abPathUtil_pAbPath:adjustEnd (self.abPathUtil_pAbPath:adjust (self:getPathFromPath aPath)))))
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
  (set self.schema self.EMPTY_STRING_pAbPath)
  (self:setPath self.abPathData_pAbPath.SEPARATOR)
  (set self.nameP self.EMPTY_STRING_pAbPath))
(fn AbPath.getSchema [self aPath]
  (var beginIndex (- (or (string.find aPath self.commonSeps_pAbPath.COLON 1 true) 0) 1))
  (if (>= beginIndex 0)
    (do
      (set self.hasSchemaP_pAbPath true)
      (string.sub aPath (+ 0 1) beginIndex))
    (do
      (set self.hasSchemaP_pAbPath false)
      self.EMPTY_STRING_pAbPath)))
(fn AbPath.hasSchema [self]
  self.hasSchemaP_pAbPath)
(fn AbPath.getPathFromPath [self aPath]
  (var filePathData (FilePathData.getInstance))
  (var tempPath aPath)
  (if (not (pick-values 1 (self:hasSchema)))
    (do
      (set tempPath (self.abPathUtil_pAbPath:adjustStart tempPath)))
    (do
      (var beginIndex (- (or (string.find tempPath self.commonSeps_pAbPath.COLON 1 true) 0) 1))
      (if (>= beginIndex 0)
        (do
          (set beginIndex (- (band (+ (+ beginIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (while (or (rawequal (string.sub tempPath (+ beginIndex 1) (+ beginIndex 1)) self.abPathData_pAbPath.SEPARATORCHAR) (rawequal (string.sub tempPath (+ beginIndex 1) (+ beginIndex 1)) filePathData.SEPARATORCHAR))
            (set beginIndex (- (band (+ (+ beginIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (set self.numberOfSeps_pAbPath (- (band (+ (+ self.numberOfSeps_pAbPath 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (if (> self.numberOfSeps_pAbPath 2)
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
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set AbPath.__tostring (fn [self]
      (self:toString))))
(fn AbPath.toFileSystemString [self]
  (if (self:hasSchema)
    (do
      (var filePathData (FilePathData.getInstance))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.schema)
      (stringBuffer:append self.commonSeps_pAbPath.COLON)
      (stringBuffer:append filePathData.PATH_START)
      (stringBuffer:append (FilePathUtil.adjust (self:getPath)))
      (stringBuffer:append self.nameP)
      ((. (require "allbinary_java") "to_string") stringBuffer))
    (do
      (.. ((. (require "allbinary_java") "to_string") (FilePathUtil.adjust (self:getPath))) ((. (require "allbinary_java") "to_string") self.nameP)))))
(fn AbPath.getPath [self]
  self.path_pAbPath)
(fn AbPath.setPath [self path]
  (set self.path_pAbPath path))
(set AbPath.NETWORK_SEP ":/")
AbPath

