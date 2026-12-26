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
(var OrderHistoryInterface (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var OrderHistoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory"))
(var OrderHistoryEntityInterface (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StoreFrontOrdersHistoryStatisticsInterface (require "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface"))
(var StoreFrontOrdersHistoryStatisticsData (java_lazy "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData"))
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
(set StoreFrontOrdersHistoryStatistics.__index StoreFrontOrdersHistoryStatistics)
(set StoreFrontOrdersHistoryStatistics.className "StoreFrontOrdersHistoryStatistics")
(set StoreFrontOrdersHistoryStatistics.javaClassName "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics")
(set StoreFrontOrdersHistoryStatistics.java_implements " StoreFrontOrdersHistoryStatisticsInterface ")
(do
  (set StoreFrontOrdersHistoryStatistics.java_interfaces (fn []
      [StoreFrontOrdersHistoryStatisticsInterface])))
(fn StoreFrontOrdersHistoryStatistics._init_fields [self]
  (if (= self.numberOfOrdersLong_pStoreFrontOrdersHistoryStatistics nil)
    (do
      (set self.numberOfOrdersLong_pStoreFrontOrdersHistoryStatistics nil)))
  (if (= self.subTotalMoney_pStoreFrontOrdersHistoryStatistics nil)
    (do
      (set self.subTotalMoney_pStoreFrontOrdersHistoryStatistics nil)))
  (if (= self.shippingCostMoney_pStoreFrontOrdersHistoryStatistics nil)
    (do
      (set self.shippingCostMoney_pStoreFrontOrdersHistoryStatistics nil)))
  (if (= self.taxesMoney_pStoreFrontOrdersHistoryStatistics nil)
    (do
      (set self.taxesMoney_pStoreFrontOrdersHistoryStatistics nil)))
  (if (= self.totalMoney_pStoreFrontOrdersHistoryStatistics nil)
    (do
      (set self.totalMoney_pStoreFrontOrdersHistoryStatistics nil))))
(fn StoreFrontOrdersHistoryStatistics._jinit [self storeFrontInterface]
  (StoreFrontOrdersHistoryStatistics._init_fields self)
  (set self.subTotalMoney_pStoreFrontOrdersHistoryStatistics (Money.new))
  (set self.shippingCostMoney_pStoreFrontOrdersHistoryStatistics (Money.new))
  (set self.taxesMoney_pStoreFrontOrdersHistoryStatistics (Money.new))
  (set self.totalMoney_pStoreFrontOrdersHistoryStatistics (Money.new))
  (var orderHistoryEntityInterface (OrderHistoryEntityFactory.getInstance))
  (var orderHistoryInterfaceVector (orderHistoryEntityInterface:getStoreOrders storeFrontInterface))
  (var numberOfOrders 0)
  (var orderHistoryInterface nil)
  (var size (orderHistoryInterfaceVector:size))
  (for [index 0 (- size 1)]
    (set orderHistoryInterface (orderHistoryInterfaceVector:get index))
    (set numberOfOrders (+ numberOfOrders 1))
    (self.subTotalMoney_pStoreFrontOrdersHistoryStatistics:add (orderHistoryInterface:getSubTotal))
    (self.shippingCostMoney_pStoreFrontOrdersHistoryStatistics:add (orderHistoryInterface:getShippingCost))
    (self.taxesMoney_pStoreFrontOrdersHistoryStatistics:add (orderHistoryInterface:getTaxes))
    (self.totalMoney_pStoreFrontOrdersHistoryStatistics:add (orderHistoryInterface:getTotal)))
  (set self.numberOfOrdersLong_pStoreFrontOrdersHistoryStatistics numberOfOrders)
  self)
(fn StoreFrontOrdersHistoryStatistics.new [...]
  (var self (setmetatable {} StoreFrontOrdersHistoryStatistics))
  (StoreFrontOrdersHistoryStatistics._jinit self ...)
  self)
(fn StoreFrontOrdersHistoryStatistics.getNumberOfOrders [self]
  self.numberOfOrdersLong_pStoreFrontOrdersHistoryStatistics)
(fn StoreFrontOrdersHistoryStatistics.getSubTotal [self]
  self.subTotalMoney_pStoreFrontOrdersHistoryStatistics)
(fn StoreFrontOrdersHistoryStatistics.getShippingCost [self]
  self.shippingCostMoney_pStoreFrontOrdersHistoryStatistics)
(fn StoreFrontOrdersHistoryStatistics.getTaxes [self]
  self.taxesMoney_pStoreFrontOrdersHistoryStatistics)
(fn StoreFrontOrdersHistoryStatistics.getTotal [self]
  self.totalMoney_pStoreFrontOrdersHistoryStatistics)
(fn StoreFrontOrdersHistoryStatistics.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var storeFrontOrdersHistoryStatisticsData (StoreFrontOrdersHistoryStatisticsData.getInstance))
  (hashMap:put storeFrontOrdersHistoryStatisticsData.NUMBEROFORDERS ((. (require "allbinary_java") "to_string") (self:getNumberOfOrders)))
  (hashMap:put storeFrontOrdersHistoryStatisticsData.SUBTOTAL ((. (require "allbinary_java") "to_string") (self:getSubTotal)))
  (hashMap:put storeFrontOrdersHistoryStatisticsData.SHIPPINGCOST ((. (require "allbinary_java") "to_string") (self:getShippingCost)))
  (hashMap:put storeFrontOrdersHistoryStatisticsData.TAXES ((. (require "allbinary_java") "to_string") (self:getTaxes)))
  (hashMap:put storeFrontOrdersHistoryStatisticsData.TOTAL ((. (require "allbinary_java") "to_string") (self:getTotal)))
  hashMap)
(fn StoreFrontOrdersHistoryStatistics.toVector [self]
  nil)
(fn StoreFrontOrdersHistoryStatistics.getKey [self]
  nil)
StoreFrontOrdersHistoryStatistics

