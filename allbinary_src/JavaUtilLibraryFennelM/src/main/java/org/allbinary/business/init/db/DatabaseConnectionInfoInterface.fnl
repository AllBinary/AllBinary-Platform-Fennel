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
;; package org.allbinary.business.init.db
(var DatabaseConnectionInfoInterface {})
(tset package.loaded "org.allbinary.business.init.db.DatabaseConnectionInfoInterface" DatabaseConnectionInfoInterface)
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
(set DatabaseConnectionInfoInterface.__index DatabaseConnectionInfoInterface)
(set DatabaseConnectionInfoInterface.className "DatabaseConnectionInfoInterface")
(set DatabaseConnectionInfoInterface.javaClassName "org.allbinary.business.init.db.DatabaseConnectionInfoInterface")
(fn DatabaseConnectionInfoInterface.getUrl [self]
  (error "abstract method getUrl")
  (values))
(fn DatabaseConnectionInfoInterface.getJdbcDriver [self]
  (error "abstract method getJdbcDriver")
  (values))
(fn DatabaseConnectionInfoInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn DatabaseConnectionInfoInterface.getUserName [self]
  (error "abstract method getUserName")
  (values))
(fn DatabaseConnectionInfoInterface.getPassword [self]
  (error "abstract method getPassword")
  (values))
(fn DatabaseConnectionInfoInterface.getHost [self]
  (error "abstract method getHost")
  (values))
(fn DatabaseConnectionInfoInterface.getSchema [self]
  (error "abstract method getSchema")
  (values))
(fn DatabaseConnectionInfoInterface.getServer [self]
  (error "abstract method getServer")
  (values))
(fn DatabaseConnectionInfoInterface.getPort [self]
  (error "abstract method getPort")
  (values))
(fn DatabaseConnectionInfoInterface.setJdbcDriver [self value]
  (error "abstract method setJdbcDriver")
  (values))
(fn DatabaseConnectionInfoInterface.setName [self value]
  (error "abstract method setName")
  (values))
(fn DatabaseConnectionInfoInterface.setUserName [self value]
  (error "abstract method setUserName")
  (values))
(fn DatabaseConnectionInfoInterface.setPassword [self value]
  (error "abstract method setPassword")
  (values))
(fn DatabaseConnectionInfoInterface.setSchema [self value]
  (error "abstract method setSchema")
  (values))
(fn DatabaseConnectionInfoInterface.setServer [self value]
  (error "abstract method setServer")
  (values))
(fn DatabaseConnectionInfoInterface.setPort [self value]
  (error "abstract method setPort")
  (values))
(fn DatabaseConnectionInfoInterface.getUserNameKey [self]
  (error "abstract method getUserNameKey")
  (values))
(fn DatabaseConnectionInfoInterface.getPasswordKey [self]
  (error "abstract method getPasswordKey")
  (values))
DatabaseConnectionInfoInterface

