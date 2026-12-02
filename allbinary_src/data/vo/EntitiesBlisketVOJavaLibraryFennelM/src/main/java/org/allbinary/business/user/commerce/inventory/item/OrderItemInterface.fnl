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
;; package org.allbinary.business.user.commerce.inventory.item
(var OrderItemInterface {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.OrderItemInterface" OrderItemInterface)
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
(var ItemInterface (require "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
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
(set OrderItemInterface.__index OrderItemInterface)
(set OrderItemInterface.className "OrderItemInterface")
(set OrderItemInterface.javaClassName "org.allbinary.business.user.commerce.inventory.item.OrderItemInterface")
(setmetatable OrderItemInterface {"__index" ItemInterface})
(do
  (set OrderItemInterface.java_interfaces (fn []
      [ItemInterface])))
(fn OrderItemInterface.setGroup [self value]
  (error "abstract method setGroup")
  (values))
(fn OrderItemInterface.setTax [self value]
  (error "abstract method setTax")
  (values))
(fn OrderItemInterface.setShippingType [self value]
  (error "abstract method setShippingType")
  (values))
(fn OrderItemInterface.setShippingCost [self value]
  (error "abstract method setShippingCost")
  (values))
(fn OrderItemInterface.setShippingAddress [self value]
  (error "abstract method setShippingAddress")
  (values))
(fn OrderItemInterface.setSpecial [self value]
  (error "abstract method setSpecial")
  (values))
(fn OrderItemInterface.getGroup [self]
  (error "abstract method getGroup")
  (values))
(fn OrderItemInterface.getTax [self]
  (error "abstract method getTax")
  (values))
(fn OrderItemInterface.getShippingType [self]
  (error "abstract method getShippingType")
  (values))
(fn OrderItemInterface.getShippingCost [self]
  (error "abstract method getShippingCost")
  (values))
(fn OrderItemInterface.getShippingAddress [self]
  (error "abstract method getShippingAddress")
  (values))
(fn OrderItemInterface.getSpecial [self]
  (error "abstract method getSpecial")
  (values))
OrderItemInterface

