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
;; package org.allbinary.business.context.modules.storefront.statistics
(var RealTimeStoreFrontStatistics {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics" RealTimeStoreFrontStatistics)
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
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var StoreFrontAdvertisementsStatistics (java_lazy "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatistics"))
(var StoreFrontAdvertisementsStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface"))
(var StoreFrontInventoryStatistics (java_lazy "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics"))
(var StoreFrontInventoryStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface"))
(var StoreFrontOrdersHistoryStatistics (java_lazy "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics"))
(var StoreFrontOrdersHistoryStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface"))
(var StoreFrontUsersStatistics (java_lazy "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics"))
(var StoreFrontUsersStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface"))
(var StoreFrontStatisticsInterface (require "org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsInterface"))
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
(set RealTimeStoreFrontStatistics.__index RealTimeStoreFrontStatistics)
(set RealTimeStoreFrontStatistics.className "RealTimeStoreFrontStatistics")
(set RealTimeStoreFrontStatistics.javaClassName "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics")
(set RealTimeStoreFrontStatistics.java_implements " StoreFrontStatisticsInterface ")
(do
  (set RealTimeStoreFrontStatistics.java_interfaces (fn []
      [StoreFrontStatisticsInterface])))
(fn RealTimeStoreFrontStatistics._init_fields [self]
  (if (= self.storeFrontAdvertisementsStatisticsInterface nil)
    (do
      (set self.storeFrontAdvertisementsStatisticsInterface nil)))
  (if (= self.storeFrontUsersStatisticsInterface nil)
    (do
      (set self.storeFrontUsersStatisticsInterface nil)))
  (if (= self.storeFrontInventoryStatisticsInterface nil)
    (do
      (set self.storeFrontInventoryStatisticsInterface nil)))
  (if (= self.storeFrontOrderHistoryStatisticsInterface nil)
    (do
      (set self.storeFrontOrderHistoryStatisticsInterface nil))))
(fn RealTimeStoreFrontStatistics._jinit [self storeFrontInterface]
  (RealTimeStoreFrontStatistics._init_fields self)
  (set self.storeFrontAdvertisementsStatisticsInterface (StoreFrontAdvertisementsStatistics.new storeFrontInterface))
  (set self.storeFrontUsersStatisticsInterface (StoreFrontUsersStatistics.new storeFrontInterface))
  (set self.storeFrontInventoryStatisticsInterface (StoreFrontInventoryStatistics.new storeFrontInterface))
  (set self.storeFrontOrderHistoryStatisticsInterface (StoreFrontOrdersHistoryStatistics.new storeFrontInterface))
  self)
(fn RealTimeStoreFrontStatistics.new [...]
  (var self (setmetatable {} RealTimeStoreFrontStatistics))
  (RealTimeStoreFrontStatistics._jinit self ...)
  self)
(fn RealTimeStoreFrontStatistics.getAdvertisements [self]
  self.storeFrontAdvertisementsStatisticsInterface)
(fn RealTimeStoreFrontStatistics.getUsers [self]
  self.storeFrontUsersStatisticsInterface)
(fn RealTimeStoreFrontStatistics.getInventory [self]
  self.storeFrontInventoryStatisticsInterface)
(fn RealTimeStoreFrontStatistics.getOrders [self]
  self.storeFrontOrderHistoryStatisticsInterface)
RealTimeStoreFrontStatistics

