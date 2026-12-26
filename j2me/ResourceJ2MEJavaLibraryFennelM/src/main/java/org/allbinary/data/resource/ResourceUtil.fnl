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
;; package org.allbinary.data.resource
(var ResourceUtil {})
(tset package.loaded "org.allbinary.data.resource.ResourceUtil" ResourceUtil)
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
(var InputStream (java_lazy "java.io.InputStream"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set ResourceUtil.__index ResourceUtil)
(set ResourceUtil.className "ResourceUtil")
(set ResourceUtil.javaClassName "org.allbinary.data.resource.ResourceUtil")
(fn ResourceUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn ResourceUtil.getInstance []
  ResourceUtil.instance_f)
(fn ResourceUtil._jinit [self]
  (ResourceUtil._init_fields self)
  self)
(fn ResourceUtil.new [...]
  (var self (setmetatable {} ResourceUtil))
  (ResourceUtil._jinit self ...)
  self)
(fn ResourceUtil.setLoadingPaths [self path ext]
  (self.logUtil:putF (. (CommonStrings.getInstance) "NOT_IMPLEMENTED") self "setLoadingPaths")
  (values))
(fn ResourceUtil.getResourceAsStream [self resource]
  (var inputStream ((. (require "java.lang.ClassLoader") "classResource") ((. (require "allbinary_java") "get_class") resource) resource true))
  (if (rawequal inputStream nil)
    (do
      (set inputStream (self:getResourceAsStreamAtStart resource 2))
      (if (rawequal inputStream nil)
        (do
          (set inputStream (self:getResourceAsStreamAtStart resource 1))
          (if (rawequal inputStream nil)
            (do
              (var stringMaker (StringMaker.new))
              (var index (resource:lastIndexOf "/"))
              (var resourcePath (string.sub resource (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)))
              (set inputStream ((. (require "java.lang.ClassLoader") "classResource") ((. (require "allbinary_java") "get_class") resource) resourcePath true))
              (if (rawequal inputStream nil)
                (do
                  (set resourcePath (string.sub resource (+ index 1)))
                  (set inputStream ((. (require "java.lang.ClassLoader") "classResource") ((. (require "allbinary_java") "get_class") resource) resourcePath true))
                  (if (rawequal inputStream nil)
                    (do
                      (var RES "res")
                      (set resourcePath ((. (require "allbinary_java") "to_string") (: (stringMaker:append RES) "append" (string.sub resource (+ index 1)))))
                      (set inputStream ((. (require "java.lang.ClassLoader") "classResource") ((. (require "allbinary_java") "get_class") resource) resourcePath true))
                      (if (rawequal inputStream nil)
                        (do
                          (stringMaker:delete 0 (: stringMaker "length"))
                          (set resourcePath ((. (require "allbinary_java") "to_string") (: (: (stringMaker:append "/") "append" RES) "append" (string.sub resource (+ index 1)))))
                          (set inputStream ((. (require "java.lang.ClassLoader") "classResource") ((. (require "allbinary_java") "get_class") resource) resourcePath true))
                          (var COLON (. (CommonSeps.getInstance) "COLON"))
                          (if (rawequal inputStream nil)
                            (do
                              (stringMaker:delete 0 (: stringMaker "length"))
                              (set resourcePath ((. (require "allbinary_java") "to_string") (: (: (stringMaker:append RES) "append" COLON) "append" (string.sub resource (+ index 1)))))
                              (set inputStream ((. (require "java.lang.ClassLoader") "classResource") ((. (require "allbinary_java") "get_class") resource) resourcePath true))
                              (if (rawequal inputStream nil)
                                (do
                                  (stringMaker:delete 0 (: stringMaker "length"))
                                  (set resourcePath ((. (require "allbinary_java") "to_string") (: (: (stringMaker:append RES) "append" COLON) "append" (string.sub resource (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)))))
                                  (set inputStream ((. (require "java.lang.ClassLoader") "classResource") ((. (require "allbinary_java") "get_class") resource) resourcePath true))
                                  (if (rawequal inputStream nil)
                                    (do
                                      (var RESOURCE_STRING "resource")
                                      (stringMaker:delete 0 (: stringMaker "length"))
                                      (set resourcePath ((. (require "allbinary_java") "to_string") (: (: (stringMaker:append RESOURCE_STRING) "append" COLON) "append" (string.sub resource (+ index 1)))))
                                      (set inputStream ((. (require "java.lang.ClassLoader") "classResource") ((. (require "allbinary_java") "get_class") resource) resourcePath true))
                                      (if (rawequal inputStream nil)
                                        (do
                                          (stringMaker:delete 0 (: stringMaker "length"))
                                          (set resourcePath ((. (require "allbinary_java") "to_string") (: (: (stringMaker:append RESOURCE_STRING) "append" COLON) "append" (string.sub resource (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)))))
                                          (set inputStream ((. (require "java.lang.ClassLoader") "classResource") ((. (require "allbinary_java") "get_class") resource) resourcePath true))
                                          (if (rawequal inputStream nil)
                                            (do
                                              (stringMaker:delete 0 (: stringMaker "length"))
                                              (error ((. (require "java.lang.Exception") "new") ((. (require "allbinary_java") "to_string") (: (stringMaker:append "Unable to obtain: ") "append" resource))) 0)))))))))))))))))))))))
  inputStream)
(fn ResourceUtil.getResourceAsStreamAtStart [self resource startIndex]
  (var stringMaker (StringMaker.new))
  (var index (- (or (string.find resource (. (CommonSeps.getInstance) "COLON") 1 true) 0) 1))
  (var resourcePath (string.sub resource (+ (- (band (+ (+ index startIndex) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)))
  (var inputStream ((. (require "java.lang.ClassLoader") "classResource") ((. (require "allbinary_java") "get_class") resource) resourcePath true))
  (if (not (rawequal inputStream nil))
    (do
      inputStream)
    (do
      inputStream)))
(fn ResourceUtil.addResource [self resource value] nil)
(set ResourceUtil.instance_f (ResourceUtil.new))
ResourceUtil

