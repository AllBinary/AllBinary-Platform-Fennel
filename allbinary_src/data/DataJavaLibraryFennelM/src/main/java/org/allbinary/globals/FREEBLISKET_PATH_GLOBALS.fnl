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
;; package org.allbinary.globals
(var FREEBLISKET_PATH_GLOBALS {})
(tset package.loaded "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS" FREEBLISKET_PATH_GLOBALS)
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
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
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
(set FREEBLISKET_PATH_GLOBALS.__index FREEBLISKET_PATH_GLOBALS)
(set FREEBLISKET_PATH_GLOBALS.className "FREEBLISKET_PATH_GLOBALS")
(set FREEBLISKET_PATH_GLOBALS.javaClassName "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS")
(fn FREEBLISKET_PATH_GLOBALS._init_fields [self]
  (if (= self.INSTALLPATH nil)
    (do
      (set self.INSTALLPATH nil)))
  (if (= self.XSLPATH nil)
    (do
      (set self.XSLPATH nil)))
  (set self.TEMPLATEPATH (.. "template" ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR"))))
  (set self.STYLEPATH (.. ((. (require "allbinary_java") "to_string") self.TEMPLATEPATH) (.. "style" ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR")))))
  (set self.THEMEPATH (.. ((. (require "allbinary_java") "to_string") self.STYLEPATH) (.. "theme" ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR")))))
  (set self.DBINITPATH (.. ((. (require "allbinary_java") "to_string") (. (PATH_GLOBALS.getInstance) "INIT_PATH")) (.. "db" ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR")))))
  (set self.LINEDATAPATH (.. ((. (require "allbinary_java") "to_string") (. (PATH_GLOBALS.getInstance) "INIT_PATH")) (.. "lineData" ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR")))))
  (if (= self.CONFIGURATIONPATH nil)
    (do
      (set self.CONFIGURATIONPATH nil)))
  (if (= self.USERCONFIGURATIONPATH nil)
    (do
      (set self.USERCONFIGURATIONPATH nil)))
  (if (= self.CONTEXTCONFIGURATIONPATH nil)
    (do
      (set self.CONTEXTCONFIGURATIONPATH nil)))
  (set self.LICENSEERRORPAGE "LicensingError.jsp")
  (set self.ERRORPAGE "Error.jsp"))
(fn FREEBLISKET_PATH_GLOBALS.getInstance []
  FREEBLISKET_PATH_GLOBALS.instance_f)
(fn FREEBLISKET_PATH_GLOBALS._jinit [self]
  (FREEBLISKET_PATH_GLOBALS._init_fields self)
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "install")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.INSTALLPATH ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append (. (PATH_GLOBALS.getInstance) "INIT_PATH"))
  (stringBuffer:append "views")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.XSLPATH ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.XSLPATH)
  (stringBuffer:append "configuration")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.CONFIGURATIONPATH ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.CONFIGURATIONPATH)
  (stringBuffer:append "user")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.USERCONFIGURATIONPATH ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.CONFIGURATIONPATH)
  (stringBuffer:append "context")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.CONTEXTCONFIGURATIONPATH ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  self)
(fn FREEBLISKET_PATH_GLOBALS.new [...]
  (var self (setmetatable {} FREEBLISKET_PATH_GLOBALS))
  (FREEBLISKET_PATH_GLOBALS._jinit self ...)
  self)
(set FREEBLISKET_PATH_GLOBALS.instance_f (FREEBLISKET_PATH_GLOBALS.new))
FREEBLISKET_PATH_GLOBALS

