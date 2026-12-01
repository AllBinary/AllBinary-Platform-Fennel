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
;; package org.allbinary.business.context.modules.storefront.statistics.orders.history
(var StoreFrontOrdersHistoryStatisticsData {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData" StoreFrontOrdersHistoryStatisticsData)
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
(set StoreFrontOrdersHistoryStatisticsData.__index StoreFrontOrdersHistoryStatisticsData)
(set StoreFrontOrdersHistoryStatisticsData.className "StoreFrontOrdersHistoryStatisticsData")
(set StoreFrontOrdersHistoryStatisticsData.javaClassName "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData")
(fn StoreFrontOrdersHistoryStatisticsData._init_fields [self]
  (set self.NAME "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME")
  (set self.NUMBEROFORDERS "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS")
  (set self.SUBTOTAL "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL")
  (set self.SHIPPINGCOST "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST")
  (set self.TAXES "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES")
  (set self.TOTAL "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL"))
(fn StoreFrontOrdersHistoryStatisticsData.getInstance []
  StoreFrontOrdersHistoryStatisticsData.instance_f)
(fn StoreFrontOrdersHistoryStatisticsData._jinit [self]
  (StoreFrontOrdersHistoryStatisticsData._init_fields self)
  self)
(fn StoreFrontOrdersHistoryStatisticsData.new [...]
  (var self (setmetatable {} StoreFrontOrdersHistoryStatisticsData))
  (StoreFrontOrdersHistoryStatisticsData._jinit self ...)
  self)
(set StoreFrontOrdersHistoryStatisticsData.instance_f (StoreFrontOrdersHistoryStatisticsData.new))
StoreFrontOrdersHistoryStatisticsData

