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
;; package org.allbinary.business.context.modules.storefront.statistics.inventory
(var StoreFrontInventoryStatistics {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics" StoreFrontInventoryStatistics)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var InventoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory"))
(var InventoryEntityInterface (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StoreFrontInventoryStatisticsInterface (require "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface"))
(var StoreFrontInventoryStatisticsData (java_lazy "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData"))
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
(set StoreFrontInventoryStatistics.__index StoreFrontInventoryStatistics)
(set StoreFrontInventoryStatistics.className "StoreFrontInventoryStatistics")
(set StoreFrontInventoryStatistics.javaClassName "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics")
(set StoreFrontInventoryStatistics.java_implements " StoreFrontInventoryStatisticsInterface ")
(do
  (set StoreFrontInventoryStatistics.java_interfaces (fn []
      [StoreFrontInventoryStatisticsInterface])))
(fn StoreFrontInventoryStatistics._init_fields [self]
  (if (= self.totalNumberOfItems_pStoreFrontInventoryStatistics nil)
    (do
      (set self.totalNumberOfItems_pStoreFrontInventoryStatistics 0)))
  (if (= self.totalInventorySaleValueMoney_pStoreFrontInventoryStatistics nil)
    (do
      (set self.totalInventorySaleValueMoney_pStoreFrontInventoryStatistics nil))))
(fn StoreFrontInventoryStatistics._jinit [self storeFrontInterface]
  (StoreFrontInventoryStatistics._init_fields self)
  (set self.totalInventorySaleValueMoney_pStoreFrontInventoryStatistics (Money.new))
  (var inventoryEntityInterface (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance"))
  (var itemVector (inventoryEntityInterface:getItems storeFrontInterface))
  (var size (itemVector:size))
  (for [index 0 (- size 1)]
    (var itemInterface (itemVector:get index))
    (var numberInStock ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") (itemInterface:getNumber)) "intValue"))
    (set self.totalNumberOfItems_pStoreFrontInventoryStatistics (+ self.totalNumberOfItems_pStoreFrontInventoryStatistics numberInStock))
    (var itemPriceMoney (itemInterface:getPrice))
    (itemPriceMoney:multiply numberInStock)
    (self.totalInventorySaleValueMoney_pStoreFrontInventoryStatistics:add ((. (require "allbinary_java") "to_string") itemPriceMoney)))
  self)
(fn StoreFrontInventoryStatistics.new [...]
  (var self (setmetatable {} StoreFrontInventoryStatistics))
  (StoreFrontInventoryStatistics._jinit self ...)
  self)
(fn StoreFrontInventoryStatistics.getNumber [self]
  self.totalNumberOfItems_pStoreFrontInventoryStatistics)
(fn StoreFrontInventoryStatistics.getTotal [self]
  self.totalInventorySaleValueMoney_pStoreFrontInventoryStatistics)
(fn StoreFrontInventoryStatistics.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put (. (StoreFrontInventoryStatisticsData.getInstance) "NUMBEROFITEMS") ((. (require "allbinary_java") "to_string") (self:getNumber)))
  (hashMap:put (. (StoreFrontInventoryStatisticsData.getInstance) "TOTALVALUE") ((. (require "allbinary_java") "to_string") (self:getTotal)))
  hashMap)
(fn StoreFrontInventoryStatistics.toVector [self]
  nil)
(fn StoreFrontInventoryStatistics.getKey [self]
  nil)
StoreFrontInventoryStatistics

