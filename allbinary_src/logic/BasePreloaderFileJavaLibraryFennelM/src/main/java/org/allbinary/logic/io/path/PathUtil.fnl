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
(var PathUtil {})
(tset package.loaded "org.allbinary.logic.io.path.PathUtil" PathUtil)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var AbFilePath (java_lazy "org.allbinary.logic.io.path.AbFilePath"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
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
(set PathUtil.__index PathUtil)
(set PathUtil.className "PathUtil")
(set PathUtil.javaClassName "org.allbinary.logic.io.path.PathUtil")
(fn PathUtil._init_fields [self]
  (set self.abPathData_pPathUtil (AbPathData.getInstance))
  (set self.filePathData_pPathUtil (FilePathData.getInstance)))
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
  (self.abPathData_pPathUtil:getExtension ((. (require "allbinary_java") "to_string") abFilePath)))
(fn PathUtil.getExtensionWithAbPath [self abPath]
  (self.abPathData_pPathUtil:getExtension ((. (require "allbinary_java") "to_string") abPath)))
(fn PathUtil.getWithoutExtensionWithAbFilePath [self abFilePath]
  (self:getWithoutExtension ((. (require "allbinary_java") "to_string") abFilePath)))
(fn PathUtil.getWithoutExtensionWithAbPath [self abPath]
  (self:getWithoutExtension ((. (require "allbinary_java") "to_string") abPath)))
(fn PathUtil.getWithoutExtension [self filePath]
  (var indexOfFileExtensionDelmiter (self.abPathData_pPathUtil:getExtensionIndex filePath))
  (var pathWithoutExtension filePath)
  (if (>= indexOfFileExtensionDelmiter 0)
    (do
      (set pathWithoutExtension (string.sub filePath (+ 0 1) indexOfFileExtensionDelmiter))))
  pathWithoutExtension)
(fn PathUtil.isValid [self path]
  (var jf_ret_24 false)
  (var jf_val_24 nil)
  (if (self:isValidStart path)
    (do
      (if (self:isValidEnd path)
        (do
          (set jf_ret_24 true) (set jf_val_24 true)))))
  (if jf_ret_24 jf_val_24
    (do
    false)))
(fn PathUtil.isValidStart [self path]
  (if (or (rawequal (string.sub path (+ 0 1) (+ 0 1)) self.abPathData_pPathUtil.SEPARATORCHAR) (rawequal (string.sub path (+ 0 1) (+ 0 1)) "."))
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
      (if (rawequal ((fn [java_s java_c]
      (string.sub java_s (+ java_c 1) (+ java_c 1))) path (- (length path) 1)) self.abPathData_pPathUtil.SEPARATORCHAR)
        (do
          true)
        (do
          false)))))
(fn PathUtil.adjustStart [self path]
  (var path path)
  (if (not (pick-values 1 (self:isValidStart path)))
    (do
      (set path (.. ((. (require "allbinary_java") "to_string") self.abPathData_pPathUtil.SEPARATOR) ((. (require "allbinary_java") "to_string") path)))))
  path)
(fn PathUtil.adjustEnd [self path]
  (var path path)
  (if (not (pick-values 1 (self:isValidEnd path)))
    (do
      (set path (.. ((. (require "allbinary_java") "to_string") path) ((. (require "allbinary_java") "to_string") self.abPathData_pPathUtil.SEPARATOR)))))
  path)
(fn PathUtil.adjust [self path]
  (var path path)
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (stringValidationUtil:isEmpty path)
    (do
      self.abPathData_pPathUtil.SEPARATOR)
    (do
      (if (>= (- (or (string.find path "\\" 1 true) 0) 1) 0)
        (do
          (set path (path:replace "\\" self.abPathData_pPathUtil.SEPARATORCHAR))))
      path)))
(fn PathUtil.removeNameFromPath [self path]
  (var endIndex (path:lastIndexOf self.abPathData_pPathUtil.SEPARATOR))
  (if (< endIndex 0)
    (do
      (set endIndex (path:lastIndexOf self.filePathData_pPathUtil.SEPARATORCHAR))))
  (if (< endIndex 0)
    (do
      (AbPath.createAbPath))
    (do
      (if (rawequal (length path) (- (band (+ (+ endIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (do
          (self:removeNameFromPath (string.sub path (+ 0 1) (- (band (+ (- endIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (do
          (var pathWithoutName (string.sub path (+ 0 1) endIndex))
          (AbPath.new pathWithoutName (. (StringUtil.getInstance) "EMPTY_STRING")))))))
(set PathUtil.instance_f (PathUtil.new))
PathUtil

