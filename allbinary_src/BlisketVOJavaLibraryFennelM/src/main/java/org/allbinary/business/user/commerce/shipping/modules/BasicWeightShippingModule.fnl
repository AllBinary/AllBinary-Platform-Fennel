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
;; package org.allbinary.business.user.commerce.shipping.modules
(var BasicWeightShippingModule {})
(tset package.loaded "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModule" BasicWeightShippingModule)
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
(var OrderInterface (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderInterface"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ShippingInterface (require "org.allbinary.business.user.commerce.shipping.modules.ShippingInterface"))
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
(set BasicWeightShippingModule.__index BasicWeightShippingModule)
(set BasicWeightShippingModule.className "BasicWeightShippingModule")
(set BasicWeightShippingModule.javaClassName "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModule")
(set BasicWeightShippingModule.java_implements " ShippingInterface ")
(do
  (set BasicWeightShippingModule.java_interfaces (fn []
      [ShippingInterface])))
(fn BasicWeightShippingModule._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.name_f "Basic Shipping (5 to 7 working days)")
  (set self.description "We will soon provide a variety of shipping methods."))
(fn BasicWeightShippingModule._jinit [self]
  (BasicWeightShippingModule._init_fields self)
  self)
(fn BasicWeightShippingModule.new [...]
  (var self (setmetatable {} BasicWeightShippingModule))
  (BasicWeightShippingModule._jinit self ...)
  self)
(fn BasicWeightShippingModule.getCost [self order]
  (var basket (order:getBasket))
  (var money (Money.new))
  (money:add (basket:getTotalWeight))
  (money:multiply 1)
  (money:add "3.50")
  money)
(fn BasicWeightShippingModule.getDescription [self]
  self.description)
(fn BasicWeightShippingModule.getName [self]
  self.name_f)
BasicWeightShippingModule

