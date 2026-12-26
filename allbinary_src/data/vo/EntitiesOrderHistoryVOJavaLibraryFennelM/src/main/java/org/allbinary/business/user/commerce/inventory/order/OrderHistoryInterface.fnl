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
(var StreetAddress (java_lazy "org.allbinary.business.user.address.StreetAddress"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var Payment (java_lazy "org.allbinary.business.user.commerce.money.payment.Payment"))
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

