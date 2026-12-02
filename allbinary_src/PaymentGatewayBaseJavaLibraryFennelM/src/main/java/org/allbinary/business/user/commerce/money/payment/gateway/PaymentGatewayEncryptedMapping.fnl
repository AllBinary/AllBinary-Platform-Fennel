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
(var PaymentGatewayEncryptedMapping {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping" PaymentGatewayEncryptedMapping)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TableMappingInterface (java_lazy "org.allbinary.data.tables.TableMappingInterface"))
(var PaymentGatewayInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface"))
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
(set PaymentGatewayEncryptedMapping.__index PaymentGatewayEncryptedMapping)
(set PaymentGatewayEncryptedMapping.className "PaymentGatewayEncryptedMapping")
(set PaymentGatewayEncryptedMapping.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping")
(set PaymentGatewayEncryptedMapping.java_implements " TableMappingInterface ")
(do
  (set PaymentGatewayEncryptedMapping.java_interfaces (fn []
      [TableMappingInterface])))
(fn PaymentGatewayEncryptedMapping._init_fields [self]
  (if (= self.paymentGatewayInterface nil)
    (do
      (set self.paymentGatewayInterface nil))))
(fn PaymentGatewayEncryptedMapping._jinit [self paymentGatewayInterface]
  (PaymentGatewayEncryptedMapping._init_fields self)
  (set self.paymentGatewayInterface paymentGatewayInterface)
  self)
(fn PaymentGatewayEncryptedMapping.new [...]
  (var self (setmetatable {} PaymentGatewayEncryptedMapping))
  (PaymentGatewayEncryptedMapping._jinit self ...)
  self)
(fn PaymentGatewayEncryptedMapping.toHashMap [self]
  (self.paymentGatewayInterface:toHashMap true))
(fn PaymentGatewayEncryptedMapping.toVector [self]
  (self.paymentGatewayInterface:toVector true))
(fn PaymentGatewayEncryptedMapping.getKey [self]
  (self.paymentGatewayInterface:getKey))
PaymentGatewayEncryptedMapping

