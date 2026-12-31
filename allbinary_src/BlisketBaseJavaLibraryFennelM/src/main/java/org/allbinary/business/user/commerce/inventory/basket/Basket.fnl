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
(set Basket.__index Basket)
(set Basket.className "Basket")
(set Basket.javaClassName "org.allbinary.business.user.commerce.inventory.basket.Basket")
(set Basket.java_implements " BasketInterface Serializable ")
(do
  (set Basket.java_interfaces (fn []
      [BasketInterface Serializable])))
(fn Basket._init_fields [self]
  (set self.items_pBasket (: (StdUtil.getInstance) "createHashMap")))
(fn Basket._jinit [self]
  (Basket._init_fields self)
  self)
(fn Basket.new [...]
  (var self (setmetatable {} Basket))
  (Basket._jinit self ...)
  self)
(fn Basket.addItem [self id num]
  (if (self.items_pBasket:containsKey id)
    (do
      (var oldNumStr ((. (require "allbinary_java") "new_string") (self.items_pBasket:get id)))
      (var oldNumInt ((. (require "java.lang.Integer") "valueOf") oldNumStr))
      (var numInt ((. (require "java.lang.Integer") "valueOf") num))
      (var newNumInt (- (band (+ (+ ((. (require "allbinary_java") "number_value") oldNumInt "intValue") ((. (require "allbinary_java") "number_value") numInt "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (self.items_pBasket:put id ((. (require "allbinary_java") "to_string") newNumInt)))
    (do
      (self.items_pBasket:put id num))))
(fn Basket.removeItem [self id]
  (self.items_pBasket:remove id)
  (values))
(fn Basket.adjustItem [self id num]
  (if (> ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") num) "intValue") 0)
    (do
      (self.items_pBasket:put id num))
    (do
      (self.items_pBasket:remove id))))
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
        (set product ((. (require "allbinary_java") "new_string") (. itemArray (+ index 1))))
        (set weightFloat (+ (: (InventoryEntity.new) "getWeight" product) 0.0))
        (set weightFloat (+ (* (+ (self:getNumberOf product) 0.0) (+ weightFloat 0.0)) 0.0))
        (totalWeight:add ((. (require "allbinary_java") "to_string") weightFloat)))))
  ((. (require "allbinary_java") "to_string") totalWeight))
(fn Basket.getNumberOfItems [self]
  (self.items_pBasket:size))
(fn Basket.getIds [self]
  (var set_jf (self.items_pBasket:keySet))
  set_jf)
(fn Basket.getItems [self]
  self.items_pBasket)
(fn Basket.getNumberOf [self product]
  (var numStr (self.items_pBasket:get product))
  ((. (require "java.lang.Integer") "valueOf") numStr))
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
        (var product ((. (require "allbinary_java") "new_string") (. itemArray (+ index 1))))
        (var itemInterface (inventoryEntity:getItem product))
        (var productTotal (itemInterface:getPrice))
        (productTotal:multiply ((. (require "allbinary_java") "number_value") (self:getNumberOf product) "intValue"))
        (subTotal:add ((. (require "allbinary_java") "to_string") productTotal)))))
  subTotal)
Basket

