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
(var UspsShippingModule {})
(tset package.loaded "org.allbinary.business.user.commerce.shipping.modules.UspsShippingModule" UspsShippingModule)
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
(var OrderInterface (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderInterface"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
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
(set UspsShippingModule.__index UspsShippingModule)
(set UspsShippingModule.className "UspsShippingModule")
(set UspsShippingModule.javaClassName "org.allbinary.business.user.commerce.shipping.modules.UspsShippingModule")
(set UspsShippingModule.java_implements " ShippingInterface ")
(do
  (set UspsShippingModule.java_interfaces (fn []
      [ShippingInterface])))
(fn UspsShippingModule._init_fields [self]
  (set self.name_f "USPS")
  (set self.description "Snail Mail"))
(fn UspsShippingModule._jinit [self]
  (UspsShippingModule._init_fields self)
  self)
(fn UspsShippingModule.new [...]
  (var self (setmetatable {} UspsShippingModule))
  (UspsShippingModule._jinit self ...)
  self)
(fn UspsShippingModule.getCost [self order]
  (Money.new))
(fn UspsShippingModule.getDescription [self]
  self.description)
(fn UspsShippingModule.getName [self]
  self.name_f)
UspsShippingModule

