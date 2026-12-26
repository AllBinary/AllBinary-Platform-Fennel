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
(var PATH_GLOBALS {})
(tset package.loaded "org.allbinary.globals.PATH_GLOBALS" PATH_GLOBALS)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set PATH_GLOBALS.__index PATH_GLOBALS)
(set PATH_GLOBALS.className "PATH_GLOBALS")
(set PATH_GLOBALS.javaClassName "org.allbinary.globals.PATH_GLOBALS")
(fn PATH_GLOBALS._init_fields [self]
  (if (= self.DATA_PATH nil)
    (do
      (set self.DATA_PATH nil)))
  (if (= self.INIT_PATH nil)
    (do
      (set self.INIT_PATH nil)))
  (if (= self.VIEWS_PATH nil)
    (do
      (set self.VIEWS_PATH nil)))
  (if (= self.LOG_PATH nil)
    (do
      (set self.LOG_PATH nil)))
  (if (= self.BACKUP_PATH nil)
    (do
      (set self.BACKUP_PATH nil))))
(fn PATH_GLOBALS.getInstance []
  PATH_GLOBALS.instance_f)
(fn PATH_GLOBALS._jinit [self]
  (PATH_GLOBALS._init_fields self)
  (var stringBuffer (StringMaker.new))
  (var abPathData (AbPathData.getInstance))
  (stringBuffer:append "data")
  (stringBuffer:append abPathData.SEPARATOR)
  (set self.DATA_PATH ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.DATA_PATH)
  (stringBuffer:append (. (CommonStrings.getInstance) "INIT"))
  (stringBuffer:append abPathData.SEPARATOR)
  (set self.INIT_PATH ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.DATA_PATH)
  (stringBuffer:append "log")
  (stringBuffer:append abPathData.SEPARATOR)
  (set self.LOG_PATH ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.DATA_PATH)
  (stringBuffer:append "backup")
  (stringBuffer:append abPathData.SEPARATOR)
  (set self.BACKUP_PATH ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.INIT_PATH)
  (stringBuffer:append "views")
  (stringBuffer:append abPathData.SEPARATOR)
  (set self.VIEWS_PATH ((. (require "allbinary_java") "to_string") stringBuffer))
  self)
(fn PATH_GLOBALS.new [...]
  (var self (setmetatable {} PATH_GLOBALS))
  (PATH_GLOBALS._jinit self ...)
  self)
(set PATH_GLOBALS.instance_f (PATH_GLOBALS.new))
PATH_GLOBALS

