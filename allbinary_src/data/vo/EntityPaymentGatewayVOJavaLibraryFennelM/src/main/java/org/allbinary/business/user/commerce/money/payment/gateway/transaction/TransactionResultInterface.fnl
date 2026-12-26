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
;; package org.allbinary.business.user.commerce.money.payment.gateway.transaction
(var TransactionResultInterface {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface" TransactionResultInterface)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set TransactionResultInterface.__index TransactionResultInterface)
(set TransactionResultInterface.className "TransactionResultInterface")
(set TransactionResultInterface.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface")
(fn TransactionResultInterface.toString [self]
  (error "abstract method toString")
  (values))
(do
  (set TransactionResultInterface.__tostring (fn [self]
      (self:toString))))
(fn TransactionResultInterface.getValues [self]
  (error "abstract method getValues")
  (values))
(fn TransactionResultInterface.getResult [self]
  (error "abstract method getResult")
  (values))
(fn TransactionResultInterface.getPnRef [self]
  (error "abstract method getPnRef")
  (values))
(fn TransactionResultInterface.getRespMsg [self]
  (error "abstract method getRespMsg")
  (values))
(fn TransactionResultInterface.getAvsAddr [self]
  (error "abstract method getAvsAddr")
  (values))
(fn TransactionResultInterface.getAvsZip [self]
  (error "abstract method getAvsZip")
  (values))
(fn TransactionResultInterface.getOrigResult [self]
  (error "abstract method getOrigResult")
  (values))
(fn TransactionResultInterface.getStatus [self]
  (error "abstract method getStatus")
  (values))
(fn TransactionResultInterface.getFraudCode [self]
  (error "abstract method getFraudCode")
  (values))
(fn TransactionResultInterface.getFraudMsg [self]
  (error "abstract method getFraudMsg")
  (values))
(fn TransactionResultInterface.getErrCode [self]
  (error "abstract method getErrCode")
  (values))
(fn TransactionResultInterface.getScore [self]
  (error "abstract method getScore")
  (values))
(fn TransactionResultInterface.getReason1 [self]
  (error "abstract method getReason1")
  (values))
(fn TransactionResultInterface.getReason2 [self]
  (error "abstract method getReason2")
  (values))
(fn TransactionResultInterface.getReason3 [self]
  (error "abstract method getReason3")
  (values))
(fn TransactionResultInterface.getException1 [self]
  (error "abstract method getException1")
  (values))
(fn TransactionResultInterface.getException2 [self]
  (error "abstract method getException2")
  (values))
(fn TransactionResultInterface.getException3 [self]
  (error "abstract method getException3")
  (values))
(fn TransactionResultInterface.getException4 [self]
  (error "abstract method getException4")
  (values))
(fn TransactionResultInterface.getException5 [self]
  (error "abstract method getException5")
  (values))
(fn TransactionResultInterface.getException6 [self]
  (error "abstract method getException6")
  (values))
(fn TransactionResultInterface.getException7 [self]
  (error "abstract method getException7")
  (values))
TransactionResultInterface

