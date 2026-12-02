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
(var StoreFrontOrdersHistoryStatisticsInterface {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface" StoreFrontOrdersHistoryStatisticsInterface)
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
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var TableMappingInterface (require "org.allbinary.data.tables.TableMappingInterface"))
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
(set StoreFrontOrdersHistoryStatisticsInterface.__index StoreFrontOrdersHistoryStatisticsInterface)
(set StoreFrontOrdersHistoryStatisticsInterface.className "StoreFrontOrdersHistoryStatisticsInterface")
(set StoreFrontOrdersHistoryStatisticsInterface.javaClassName "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface")
(setmetatable StoreFrontOrdersHistoryStatisticsInterface {"__index" TableMappingInterface})
(do
  (set StoreFrontOrdersHistoryStatisticsInterface.java_interfaces (fn []
      [TableMappingInterface])))
(fn StoreFrontOrdersHistoryStatisticsInterface.getNumberOfOrders [self]
  (error "abstract method getNumberOfOrders")
  (values))
(fn StoreFrontOrdersHistoryStatisticsInterface.getSubTotal [self]
  (error "abstract method getSubTotal")
  (values))
(fn StoreFrontOrdersHistoryStatisticsInterface.getShippingCost [self]
  (error "abstract method getShippingCost")
  (values))
(fn StoreFrontOrdersHistoryStatisticsInterface.getTaxes [self]
  (error "abstract method getTaxes")
  (values))
(fn StoreFrontOrdersHistoryStatisticsInterface.getTotal [self]
  (error "abstract method getTotal")
  (values))
StoreFrontOrdersHistoryStatisticsInterface

