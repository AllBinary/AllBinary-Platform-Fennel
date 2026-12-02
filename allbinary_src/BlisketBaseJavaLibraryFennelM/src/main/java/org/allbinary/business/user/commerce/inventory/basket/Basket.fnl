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
;; package org.allbinary.business.user.commerce.inventory.basket
(var Basket {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.basket.Basket" Basket)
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
(var Serializable (java_lazy "java.io.Serializable"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var MoneyException (java_lazy "org.allbinary.business.user.commerce.money.MoneyException"))
(var InventoryEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity"))
(var InventoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var BasketInterface (require "org.allbinary.business.user.commerce.inventory.basket.BasketInterface"))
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
(set Basket.__index Basket)
(set Basket.className "Basket")
(set Basket.javaClassName "org.allbinary.business.user.commerce.inventory.basket.Basket")
(set Basket.java_implements " BasketInterface Serializable ")
(do
  (set Basket.java_interfaces (fn []
      [BasketInterface Serializable])))
(fn Basket._init_fields [self]
  (set self.items (: (StdUtil.getInstance) "createHashMap")))
(fn Basket._jinit [self]
  (Basket._init_fields self)
  self)
(fn Basket.new [...]
  (var self (setmetatable {} Basket))
  (Basket._jinit self ...)
  self)
(fn Basket.addItem [self id num]
  (if (self.items:containsKey id)
    (do
      (var oldNumStr (tostring (self.items:get id)))
      (var oldNumInt (tostring oldNumStr))
      (var numInt (tostring num))
      (var newNumInt (+ ((. (require "allbinary_java") "number_value") oldNumInt "intValue") ((. (require "allbinary_java") "number_value") numInt "intValue")))
      (self.items:put id (tostring newNumInt)))
    (do
      (self.items:put id num))))
(fn Basket.removeItem [self id]
  (self.items:remove id)
  (values))
(fn Basket.adjustItem [self id num]
  (if (> ((. (require "allbinary_java") "number_value") (tostring num) "intValue") 0)
    (do
      (self.items:put id num))
    (do
      (self.items:remove id))))
(fn Basket.getTotalWeight [self]
  (var itemsAndNumberInBasket (self:getItems))
  (var totalWeight (Money.new))
  (if (> (itemsAndNumberInBasket:size) 0)
    (do
      (var items (itemsAndNumberInBasket:keySet))
      (var product nil)
      (var weightFloat nil)
      (var itemArray (items:toArray))
      (var size (or itemArray.n (length itemArray)))
      (for [index 0 (- size 1)]
        (set product (tostring (. itemArray (+ index 1))))
        (set weightFloat (: (InventoryEntity.new) "getWeight" product))
        (set weightFloat (* (+ (self:getNumberOf product) 0.0) (+ weightFloat 0.0)))
        (totalWeight:add (tostring weightFloat)))))
  (tostring totalWeight))
(fn Basket.getNumberOfItems [self]
  (self.items:size))
(fn Basket.getIds [self]
  (var set_jf (self.items:keySet))
  set_jf)
(fn Basket.getItems [self]
  self.items)
(fn Basket.getNumberOf [self product]
  (var numStr (self.items:get product))
  (tostring numStr))
(fn Basket.getSubTotal [self]
  (var itemsAndNumberInBasket (self:getItems))
  (var subTotal (Money.new))
  (if (> (itemsAndNumberInBasket:size) 0)
    (do
      (var items (itemsAndNumberInBasket:keySet))
      (var inventoryEntityFactory (InventoryEntityFactory.getInstance))
      (var inventoryEntity (inventoryEntityFactory:getInventoryEntityInstance))
      (var itemArray (items:toArray))
      (var size (or itemArray.n (length itemArray)))
      (for [index 0 (- size 1)]
        (var product (tostring (. itemArray (+ index 1))))
        (var itemInterface (inventoryEntity:getItem product))
        (var productTotal (itemInterface:getPrice))
        (productTotal:multiply ((. (require "allbinary_java") "number_value") (self:getNumberOf product) "intValue"))
        (subTotal:add (tostring productTotal)))))
  subTotal)
Basket

