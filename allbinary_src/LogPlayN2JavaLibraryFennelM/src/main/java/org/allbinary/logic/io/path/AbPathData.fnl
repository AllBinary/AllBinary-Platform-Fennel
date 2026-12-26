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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var FilePathData (java_lazy "org.allbinary.logic.io.file.FilePathData"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
      (set extension (string.sub filePath (+ (- (band (+ (+ indexOfFileExtensionDelmiter 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)))))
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
      (if (rawequal (length path) (- (band (+ (+ endIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (do
          (var categoryName (string.sub path (+ 0 1) endIndex))
          (self:getNameFromPath categoryName))
        (do
          (var categoryName (string.sub path (+ (- (band (+ (+ endIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)))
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
      (if (rawequal (length path) (- (band (+ (+ endIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (do
          (self:removeNameFromPath (string.sub path (+ 0 1) (- (band (+ (- endIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (do
          (var pathWithoutName (string.sub path (+ 0 1) endIndex))
          pathWithoutName)))))
(set AbPathData.instance_f (AbPathData.new))
AbPathData

