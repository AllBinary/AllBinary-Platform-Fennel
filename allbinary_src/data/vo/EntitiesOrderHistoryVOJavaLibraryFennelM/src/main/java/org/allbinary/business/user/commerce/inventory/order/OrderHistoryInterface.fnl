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
;; package org.allbinary.business.user.commerce.inventory.order
(var OrderHistoryInterface {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface" OrderHistoryInterface)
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
(var StreetAddress (java_lazy "org.allbinary.business.user.address.StreetAddress"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var Payment (java_lazy "org.allbinary.business.user.commerce.money.payment.Payment"))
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
(set OrderHistoryInterface.__index OrderHistoryInterface)
(set OrderHistoryInterface.className "OrderHistoryInterface")
(set OrderHistoryInterface.javaClassName "org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface")
(fn OrderHistoryInterface.setUserName [self value]
  (error "abstract method setUserName")
  (values))
(fn OrderHistoryInterface.setDefaultShippingAddress [self shippingAddress]
  (error "abstract method setDefaultShippingAddress")
  (values))
(fn OrderHistoryInterface.setBillingAddress [self billingAddress]
  (error "abstract method setBillingAddress")
  (values))
(fn OrderHistoryInterface.setPaymentInfo [self payment]
  (error "abstract method setPaymentInfo")
  (values))
(fn OrderHistoryInterface.setShipDate [self value]
  (error "abstract method setShipDate")
  (values))
(fn OrderHistoryInterface.setOrderDate [self value]
  (error "abstract method setOrderDate")
  (values))
(fn OrderHistoryInterface.setTransDate [self value]
  (error "abstract method setTransDate")
  (values))
(fn OrderHistoryInterface.setCancelDate [self value]
  (error "abstract method setCancelDate")
  (values))
(fn OrderHistoryInterface.setStatus [self value]
  (error "abstract method setStatus")
  (values))
(fn OrderHistoryInterface.setSubTotal [self value]
  (error "abstract method setSubTotal")
  (values))
(fn OrderHistoryInterface.setShippingCost [self value]
  (error "abstract method setShippingCost")
  (values))
(fn OrderHistoryInterface.setTaxes [self value]
  (error "abstract method setTaxes")
  (values))
(fn OrderHistoryInterface.setTotal [self value]
  (error "abstract method setTotal")
  (values))
(fn OrderHistoryInterface.getUserName [self]
  (error "abstract method getUserName")
  (values))
(fn OrderHistoryInterface.getShippingAddress [self]
  (error "abstract method getShippingAddress")
  (values))
(fn OrderHistoryInterface.getBillingAddress [self]
  (error "abstract method getBillingAddress")
  (values))
(fn OrderHistoryInterface.getPaymentInfo [self]
  (error "abstract method getPaymentInfo")
  (values))
(fn OrderHistoryInterface.getShipDate [self]
  (error "abstract method getShipDate")
  (values))
(fn OrderHistoryInterface.getOrderDate [self]
  (error "abstract method getOrderDate")
  (values))
(fn OrderHistoryInterface.getTransDate [self]
  (error "abstract method getTransDate")
  (values))
(fn OrderHistoryInterface.getCancelDate [self]
  (error "abstract method getCancelDate")
  (values))
(fn OrderHistoryInterface.getStatus [self]
  (error "abstract method getStatus")
  (values))
(fn OrderHistoryInterface.getSubTotal [self]
  (error "abstract method getSubTotal")
  (values))
(fn OrderHistoryInterface.getShippingCost [self]
  (error "abstract method getShippingCost")
  (values))
(fn OrderHistoryInterface.getTaxes [self]
  (error "abstract method getTaxes")
  (values))
(fn OrderHistoryInterface.getTotal [self]
  (error "abstract method getTotal")
  (values))
(fn OrderHistoryInterface.getPaymentMethod [self]
  (error "abstract method getPaymentMethod")
  (values))
OrderHistoryInterface

