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
(var OrderInterface {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.order.OrderInterface" OrderInterface)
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
(var BasketInterface (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketInterface"))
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
(set OrderInterface.__index OrderInterface)
(set OrderInterface.className "OrderInterface")
(set OrderInterface.javaClassName "org.allbinary.business.user.commerce.inventory.order.OrderInterface")
(fn OrderInterface.setShippingMethod [self shippingType]
  (error "abstract method setShippingMethod")
  (values))
(fn OrderInterface.setPaymentMethod [self value]
  (error "abstract method setPaymentMethod")
  (values))
(fn OrderInterface.setSpecial [self special]
  (error "abstract method setSpecial")
  (values))
(fn OrderInterface.setStoreName [self value]
  (error "abstract method setStoreName")
  (values))
(fn OrderInterface.setUserComments [self value]
  (error "abstract method setUserComments")
  (values))
(fn OrderInterface.setUserCancelComments [self value]
  (error "abstract method setUserCancelComments")
  (values))
(fn OrderInterface.setStoreComments [self value]
  (error "abstract method setStoreComments")
  (values))
(fn OrderInterface.setStoreCancelComments [self value]
  (error "abstract method setStoreCancelComments")
  (values))
(fn OrderInterface.getBasket [self]
  (error "abstract method getBasket")
  (values))
(fn OrderInterface.getShippingMethod [self]
  (error "abstract method getShippingMethod")
  (values))
(fn OrderInterface.getPaymentMethod [self]
  (error "abstract method getPaymentMethod")
  (values))
(fn OrderInterface.getSpecial [self]
  (error "abstract method getSpecial")
  (values))
(fn OrderInterface.getId [self]
  (error "abstract method getId")
  (values))
(fn OrderInterface.getStoreName [self]
  (error "abstract method getStoreName")
  (values))
(fn OrderInterface.getUserComments [self]
  (error "abstract method getUserComments")
  (values))
(fn OrderInterface.getUserCancelComments [self]
  (error "abstract method getUserCancelComments")
  (values))
(fn OrderInterface.getStoreComments [self]
  (error "abstract method getStoreComments")
  (values))
(fn OrderInterface.getStoreCancelComments [self]
  (error "abstract method getStoreCancelComments")
  (values))
OrderInterface

