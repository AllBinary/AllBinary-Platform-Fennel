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
(var StoreFrontInventoryStatisticsData {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData" StoreFrontInventoryStatisticsData)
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
(set StoreFrontInventoryStatisticsData.__index StoreFrontInventoryStatisticsData)
(set StoreFrontInventoryStatisticsData.className "StoreFrontInventoryStatisticsData")
(set StoreFrontInventoryStatisticsData.javaClassName "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData")
(fn StoreFrontInventoryStatisticsData._init_fields [self]
  (set self.NAME "STOREFRONT_INVENTORY_STATISTICS_NAME")
  (set self.NUMBEROFITEMS "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS")
  (set self.TOTALVALUE "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE"))
(fn StoreFrontInventoryStatisticsData.getInstance []
  StoreFrontInventoryStatisticsData.instance_f)
(fn StoreFrontInventoryStatisticsData._jinit [self]
  (StoreFrontInventoryStatisticsData._init_fields self)
  self)
(fn StoreFrontInventoryStatisticsData.new [...]
  (var self (setmetatable {} StoreFrontInventoryStatisticsData))
  (StoreFrontInventoryStatisticsData._jinit self ...)
  self)
(set StoreFrontInventoryStatisticsData.instance_f (StoreFrontInventoryStatisticsData.new))
StoreFrontInventoryStatisticsData

