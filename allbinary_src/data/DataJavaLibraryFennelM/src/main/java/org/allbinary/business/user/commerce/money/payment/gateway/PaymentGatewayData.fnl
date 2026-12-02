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
(set PaymentGatewayData.__index PaymentGatewayData)
(set PaymentGatewayData.className "PaymentGatewayData")
(set PaymentGatewayData.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData")
(fn PaymentGatewayData._init_fields [self]
  (if (= self.key nil)
    (do
      (set self.key nil))))
(fn PaymentGatewayData._jinit [self value]
  (PaymentGatewayData._init_fields self)
  (set self.key value)
  self)
(fn PaymentGatewayData.new [...]
  (var self (setmetatable {} PaymentGatewayData))
  (PaymentGatewayData._jinit self ...)
  self)
(fn PaymentGatewayData.toString [self]
  self.key)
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

