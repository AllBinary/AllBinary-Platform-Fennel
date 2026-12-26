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
;; package org.allbinary.business.user.commerce.money.payment.gateway
(var PaymentGatewayData {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData" PaymentGatewayData)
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
(set PaymentGatewayData.__index PaymentGatewayData)
(set PaymentGatewayData.className "PaymentGatewayData")
(set PaymentGatewayData.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData")
(fn PaymentGatewayData._init_fields [self]
  (if (= self.key_pPaymentGatewayData nil)
    (do
      (set self.key_pPaymentGatewayData nil))))
(fn PaymentGatewayData._jinit [self value]
  (PaymentGatewayData._init_fields self)
  (set self.key_pPaymentGatewayData value)
  self)
(fn PaymentGatewayData.new [...]
  (var self (setmetatable {} PaymentGatewayData))
  (PaymentGatewayData._jinit self ...)
  self)
(fn PaymentGatewayData.toString [self]
  self.key_pPaymentGatewayData)
(do
  (set PaymentGatewayData.__tostring (fn [self]
      (self:toString))))
(set PaymentGatewayData.CRYPTNUM 5)
(set PaymentGatewayData.ID (PaymentGatewayData.new "PAYMENTGATEWAY_ID"))
(set PaymentGatewayData.NAME (PaymentGatewayData.new "PAYMENTGATEWAY_NAME"))
(set PaymentGatewayData.VALUE (PaymentGatewayData.new "PAYMENTGATEWAY_VALUE"))
(set PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE (PaymentGatewayData.new "PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE"))
(set PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE (PaymentGatewayData.new "PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE"))
(set PaymentGatewayData.MODE (PaymentGatewayData.new "MODE"))
(set PaymentGatewayData.SERVERPROTOCOL (PaymentGatewayData.new "SERVERPROTOCOL"))
(set PaymentGatewayData.SERVER (PaymentGatewayData.new "SERVER"))
(set PaymentGatewayData.SERVERPORT (PaymentGatewayData.new "SERVERPORT"))
(set PaymentGatewayData.SERVERPATH (PaymentGatewayData.new "SERVERPATH"))
(set PaymentGatewayData.TESTPROTOCOL (PaymentGatewayData.new "TESTSERVERPROTOCOL"))
(set PaymentGatewayData.TESTSERVER (PaymentGatewayData.new "TESTSERVER"))
(set PaymentGatewayData.TESTPORT (PaymentGatewayData.new "TESTPORT"))
(set PaymentGatewayData.TESTPATH (PaymentGatewayData.new "TESTSERVERPATH"))
(set PaymentGatewayData.TIMEOUT (PaymentGatewayData.new "TIMEOUT"))
(set PaymentGatewayData.PROXYPROTOCOL (PaymentGatewayData.new "PROXYPROTOCOL"))
(set PaymentGatewayData.PROXYSERVER (PaymentGatewayData.new "PROXYSERVER"))
(set PaymentGatewayData.PROXYPATH (PaymentGatewayData.new "PROXYPATH"))
(set PaymentGatewayData.PROXYUSERNAME (PaymentGatewayData.new "PROXYUSERNAME"))
(set PaymentGatewayData.PROXYPASSWORD (PaymentGatewayData.new "PROXYPASSWORD"))
(set PaymentGatewayData.PROXYPORT (PaymentGatewayData.new "PROXYPORT"))
(set PaymentGatewayData.PROXYTIMEOUT (PaymentGatewayData.new "PROXYTIMEOUT"))
(set PaymentGatewayData.SPECIAL1 (PaymentGatewayData.new "SPECIAL1"))
(set PaymentGatewayData.SPECIAL2 (PaymentGatewayData.new "SPECIAL2"))
(set PaymentGatewayData.SPECIAL3 (PaymentGatewayData.new "SPECIAL3"))
(set PaymentGatewayData.SPECIAL4 (PaymentGatewayData.new "SPECIAL4"))
(set PaymentGatewayData.SPECIAL5 (PaymentGatewayData.new "SPECIAL5"))
(set PaymentGatewayData.SPECIAL6 (PaymentGatewayData.new "SPECIAL6"))
(set PaymentGatewayData.SPECIAL7 (PaymentGatewayData.new "SPECIAL7"))
(set PaymentGatewayData.SPECIAL8 (PaymentGatewayData.new "SPECIAL8"))
(set PaymentGatewayData.SPECIAL9 (PaymentGatewayData.new "SPECIAL9"))
PaymentGatewayData

