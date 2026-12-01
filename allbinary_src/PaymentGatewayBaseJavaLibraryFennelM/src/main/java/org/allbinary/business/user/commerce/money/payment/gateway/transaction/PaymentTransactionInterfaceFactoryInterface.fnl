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
(var PaymentTransactionInterfaceFactoryInterface {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface" PaymentTransactionInterfaceFactoryInterface)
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
(var OrderHistory (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistory"))
(var TenderType (java_lazy "org.allbinary.business.user.commerce.money.payment.types.TenderType"))
(var PaymentTransactionInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface"))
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
(set PaymentTransactionInterfaceFactoryInterface.__index PaymentTransactionInterfaceFactoryInterface)
(set PaymentTransactionInterfaceFactoryInterface.className "PaymentTransactionInterfaceFactoryInterface")
(set PaymentTransactionInterfaceFactoryInterface.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface")
(fn PaymentTransactionInterfaceFactoryInterface.getInstance [self orderHistory]
  (error "abstract method getInstance")
  (values))
(fn PaymentTransactionInterfaceFactoryInterface.getSaleTransaction [self tenderType]
  (error "abstract method getSaleTransaction")
  (values))
(fn PaymentTransactionInterfaceFactoryInterface.getCreditTransaction [self tenderType]
  (error "abstract method getCreditTransaction")
  (values))
(fn PaymentTransactionInterfaceFactoryInterface.getAuthorizationTransaction [self tenderType]
  (error "abstract method getAuthorizationTransaction")
  (values))
(fn PaymentTransactionInterfaceFactoryInterface.getCaptureDelayedTransaction [self tenderType]
  (error "abstract method getCaptureDelayedTransaction")
  (values))
(fn PaymentTransactionInterfaceFactoryInterface.getVoidTransaction [self tenderType]
  (error "abstract method getVoidTransaction")
  (values))
(fn PaymentTransactionInterfaceFactoryInterface.getInquiryTransaction [self tenderType]
  (error "abstract method getInquiryTransaction")
  (values))
PaymentTransactionInterfaceFactoryInterface

