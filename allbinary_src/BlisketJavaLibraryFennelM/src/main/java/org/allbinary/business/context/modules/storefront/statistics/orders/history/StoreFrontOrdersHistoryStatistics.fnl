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
(var StoreFrontOrdersHistoryStatistics {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics" StoreFrontOrdersHistoryStatistics)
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
(var OrderHistoryInterface (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var OrderHistoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory"))
(var OrderHistoryEntityInterface (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StoreFrontOrdersHistoryStatisticsInterface (require "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface"))
(var StoreFrontOrdersHistoryStatisticsData (java_lazy "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData"))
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
(set StoreFrontOrdersHistoryStatistics.__index StoreFrontOrdersHistoryStatistics)
(set StoreFrontOrdersHistoryStatistics.className "StoreFrontOrdersHistoryStatistics")
(set StoreFrontOrdersHistoryStatistics.javaClassName "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics")
(set StoreFrontOrdersHistoryStatistics.java_implements " StoreFrontOrdersHistoryStatisticsInterface ")
(do
  (set StoreFrontOrdersHistoryStatistics.java_interfaces (fn []
      [StoreFrontOrdersHistoryStatisticsInterface])))
(fn StoreFrontOrdersHistoryStatistics._init_fields [self]
  (if (= self.numberOfOrdersLong nil)
    (do
      (set self.numberOfOrdersLong nil)))
  (if (= self.subTotalMoney nil)
    (do
      (set self.subTotalMoney nil)))
  (if (= self.shippingCostMoney nil)
    (do
      (set self.shippingCostMoney nil)))
  (if (= self.taxesMoney nil)
    (do
      (set self.taxesMoney nil)))
  (if (= self.totalMoney nil)
    (do
      (set self.totalMoney nil))))
(fn StoreFrontOrdersHistoryStatistics._jinit [self storeFrontInterface]
  (StoreFrontOrdersHistoryStatistics._init_fields self)
  (set self.subTotalMoney (Money.new))
  (set self.shippingCostMoney (Money.new))
  (set self.taxesMoney (Money.new))
  (set self.totalMoney (Money.new))
  (var orderHistoryEntityInterface (OrderHistoryEntityFactory.getInstance))
  (var orderHistoryInterfaceVector (orderHistoryEntityInterface:getStoreOrders storeFrontInterface))
  (var numberOfOrders 0)
  (var orderHistoryInterface nil)
  (var size (orderHistoryInterfaceVector:size))
  (for [index 0 (- size 1)]
    (set orderHistoryInterface (orderHistoryInterfaceVector:get index))
    (set numberOfOrders (+ numberOfOrders 1))
    (self.subTotalMoney:add (orderHistoryInterface:getSubTotal))
    (self.shippingCostMoney:add (orderHistoryInterface:getShippingCost))
    (self.taxesMoney:add (orderHistoryInterface:getTaxes))
    (self.totalMoney:add (orderHistoryInterface:getTotal)))
  (set self.numberOfOrdersLong numberOfOrders)
  self)
(fn StoreFrontOrdersHistoryStatistics.new [...]
  (var self (setmetatable {} StoreFrontOrdersHistoryStatistics))
  (StoreFrontOrdersHistoryStatistics._jinit self ...)
  self)
(fn StoreFrontOrdersHistoryStatistics.getNumberOfOrders [self]
  self.numberOfOrdersLong)
(fn StoreFrontOrdersHistoryStatistics.getSubTotal [self]
  self.subTotalMoney)
(fn StoreFrontOrdersHistoryStatistics.getShippingCost [self]
  self.shippingCostMoney)
(fn StoreFrontOrdersHistoryStatistics.getTaxes [self]
  self.taxesMoney)
(fn StoreFrontOrdersHistoryStatistics.getTotal [self]
  self.totalMoney)
(fn StoreFrontOrdersHistoryStatistics.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var storeFrontOrdersHistoryStatisticsData (StoreFrontOrdersHistoryStatisticsData.getInstance))
  (hashMap:put storeFrontOrdersHistoryStatisticsData.NUMBEROFORDERS (tostring (self:getNumberOfOrders)))
  (hashMap:put storeFrontOrdersHistoryStatisticsData.SUBTOTAL (tostring (self:getSubTotal)))
  (hashMap:put storeFrontOrdersHistoryStatisticsData.SHIPPINGCOST (tostring (self:getShippingCost)))
  (hashMap:put storeFrontOrdersHistoryStatisticsData.TAXES (tostring (self:getTaxes)))
  (hashMap:put storeFrontOrdersHistoryStatisticsData.TOTAL (tostring (self:getTotal)))
  hashMap)
(fn StoreFrontOrdersHistoryStatistics.toVector [self]
  nil)
(fn StoreFrontOrdersHistoryStatistics.getKey [self]
  nil)
StoreFrontOrdersHistoryStatistics

