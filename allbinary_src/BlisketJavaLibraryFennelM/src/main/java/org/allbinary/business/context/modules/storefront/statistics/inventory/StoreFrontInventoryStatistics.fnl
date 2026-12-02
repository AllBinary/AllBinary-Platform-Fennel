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
(set StoreFrontInventoryStatistics.__index StoreFrontInventoryStatistics)
(set StoreFrontInventoryStatistics.className "StoreFrontInventoryStatistics")
(set StoreFrontInventoryStatistics.javaClassName "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics")
(set StoreFrontInventoryStatistics.java_implements " StoreFrontInventoryStatisticsInterface ")
(do
  (set StoreFrontInventoryStatistics.java_interfaces (fn []
      [StoreFrontInventoryStatisticsInterface])))
(fn StoreFrontInventoryStatistics._init_fields [self]
  (if (= self.totalNumberOfItems nil)
    (do
      (set self.totalNumberOfItems 0)))
  (if (= self.totalInventorySaleValueMoney nil)
    (do
      (set self.totalInventorySaleValueMoney nil))))
(fn StoreFrontInventoryStatistics._jinit [self storeFrontInterface]
  (StoreFrontInventoryStatistics._init_fields self)
  (set self.totalInventorySaleValueMoney (Money.new))
  (var inventoryEntityInterface (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance"))
  (var itemVector (inventoryEntityInterface:getItems storeFrontInterface))
  (var size (itemVector:size))
  (for [index 0 (- size 1)]
    (var itemInterface (itemVector:get index))
    (var numberInStock ((. (require "allbinary_java") "number_value") (tostring (itemInterface:getNumber)) "intValue"))
    (set self.totalNumberOfItems (+ self.totalNumberOfItems numberInStock))
    (var itemPriceMoney (itemInterface:getPrice))
    (itemPriceMoney:multiply numberInStock)
    (self.totalInventorySaleValueMoney:add (tostring itemPriceMoney)))
  self)
(fn StoreFrontInventoryStatistics.new [...]
  (var self (setmetatable {} StoreFrontInventoryStatistics))
  (StoreFrontInventoryStatistics._jinit self ...)
  self)
(fn StoreFrontInventoryStatistics.getNumber [self]
  self.totalNumberOfItems)
(fn StoreFrontInventoryStatistics.getTotal [self]
  self.totalInventorySaleValueMoney)
(fn StoreFrontInventoryStatistics.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put (. (StoreFrontInventoryStatisticsData.getInstance) "NUMBEROFITEMS") (tostring (self:getNumber)))
  (hashMap:put (. (StoreFrontInventoryStatisticsData.getInstance) "TOTALVALUE") (tostring (self:getTotal)))
  hashMap)
(fn StoreFrontInventoryStatistics.toVector [self]
  nil)
(fn StoreFrontInventoryStatistics.getKey [self]
  nil)
StoreFrontInventoryStatistics

