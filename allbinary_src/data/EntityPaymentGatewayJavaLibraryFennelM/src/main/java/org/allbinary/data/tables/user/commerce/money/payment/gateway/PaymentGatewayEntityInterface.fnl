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
;; package org.allbinary.data.tables.user.commerce.money.payment.gateway
(var PaymentGatewayEntityInterface {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityInterface" PaymentGatewayEntityInterface)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var PaymentGatewayInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface"))
(var BasicPaymentType (java_lazy "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType"))
(var BasicDataTableInterface (require "org.allbinary.data.tables.BasicDataTableInterface"))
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
(set PaymentGatewayEntityInterface.__index PaymentGatewayEntityInterface)
(set PaymentGatewayEntityInterface.className "PaymentGatewayEntityInterface")
(set PaymentGatewayEntityInterface.javaClassName "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityInterface")
(setmetatable PaymentGatewayEntityInterface {"__index" BasicDataTableInterface})
(do
  (set PaymentGatewayEntityInterface.java_interfaces (fn []
      [BasicDataTableInterface])))
(fn PaymentGatewayEntityInterface.getPaymentGatewayInterface [self storeName paymentType]
  (error "abstract method getPaymentGatewayInterface")
  (values))
(fn PaymentGatewayEntityInterface.findPaymentTypeVectorByStore [self storeName]
  (error "abstract method findPaymentTypeVectorByStore")
  (values))
(fn PaymentGatewayEntityInterface.remove [self storeName paymentType]
  (error "abstract method remove")
  (values))
(fn PaymentGatewayEntityInterface.add [self paymentGatewayInterface]
  (error "abstract method add")
  (values))
(fn PaymentGatewayEntityInterface.update [self paymentGatewayInterface]
  (error "abstract method update")
  (values))
PaymentGatewayEntityInterface

