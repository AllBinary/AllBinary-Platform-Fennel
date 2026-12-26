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
(set RealTimeStoreFrontStatistics.__index RealTimeStoreFrontStatistics)
(set RealTimeStoreFrontStatistics.className "RealTimeStoreFrontStatistics")
(set RealTimeStoreFrontStatistics.javaClassName "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics")
(set RealTimeStoreFrontStatistics.java_implements " StoreFrontStatisticsInterface ")
(do
  (set RealTimeStoreFrontStatistics.java_interfaces (fn []
      [StoreFrontStatisticsInterface])))
(fn RealTimeStoreFrontStatistics._init_fields [self]
  (if (= self.storeFrontAdvertisementsStatisticsInterface_pRealTimeStoreFrontStatistics nil)
    (do
      (set self.storeFrontAdvertisementsStatisticsInterface_pRealTimeStoreFrontStatistics nil)))
  (if (= self.storeFrontUsersStatisticsInterface_pRealTimeStoreFrontStatistics nil)
    (do
      (set self.storeFrontUsersStatisticsInterface_pRealTimeStoreFrontStatistics nil)))
  (if (= self.storeFrontInventoryStatisticsInterface_pRealTimeStoreFrontStatistics nil)
    (do
      (set self.storeFrontInventoryStatisticsInterface_pRealTimeStoreFrontStatistics nil)))
  (if (= self.storeFrontOrderHistoryStatisticsInterface_pRealTimeStoreFrontStatistics nil)
    (do
      (set self.storeFrontOrderHistoryStatisticsInterface_pRealTimeStoreFrontStatistics nil))))
(fn RealTimeStoreFrontStatistics._jinit [self storeFrontInterface]
  (RealTimeStoreFrontStatistics._init_fields self)
  (set self.storeFrontAdvertisementsStatisticsInterface_pRealTimeStoreFrontStatistics (StoreFrontAdvertisementsStatistics.new storeFrontInterface))
  (set self.storeFrontUsersStatisticsInterface_pRealTimeStoreFrontStatistics (StoreFrontUsersStatistics.new storeFrontInterface))
  (set self.storeFrontInventoryStatisticsInterface_pRealTimeStoreFrontStatistics (StoreFrontInventoryStatistics.new storeFrontInterface))
  (set self.storeFrontOrderHistoryStatisticsInterface_pRealTimeStoreFrontStatistics (StoreFrontOrdersHistoryStatistics.new storeFrontInterface))
  self)
(fn RealTimeStoreFrontStatistics.new [...]
  (var self (setmetatable {} RealTimeStoreFrontStatistics))
  (RealTimeStoreFrontStatistics._jinit self ...)
  self)
(fn RealTimeStoreFrontStatistics.getAdvertisements [self]
  self.storeFrontAdvertisementsStatisticsInterface_pRealTimeStoreFrontStatistics)
(fn RealTimeStoreFrontStatistics.getUsers [self]
  self.storeFrontUsersStatisticsInterface_pRealTimeStoreFrontStatistics)
(fn RealTimeStoreFrontStatistics.getInventory [self]
  self.storeFrontInventoryStatisticsInterface_pRealTimeStoreFrontStatistics)
(fn RealTimeStoreFrontStatistics.getOrders [self]
  self.storeFrontOrderHistoryStatisticsInterface_pRealTimeStoreFrontStatistics)
RealTimeStoreFrontStatistics

