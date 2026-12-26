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
(var RealTimeStoreFrontStatisticsView {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView" RealTimeStoreFrontStatisticsView)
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
(var StoreFrontAdvertisementsStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface"))
(var StoreFrontAdvertisementsStatisticsView (java_lazy "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsView"))
(var StoreFrontInventoryStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface"))
(var StoreFrontInventoryStatisticsView (java_lazy "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView"))
(var StoreFrontOrdersHistoryStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface"))
(var StoreFrontOrdersHistoryStatisticsView (java_lazy "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsView"))
(var StoreFrontUsersStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface"))
(var StoreFrontUsersStatisticsView (java_lazy "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView"))
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
(var UserRoleFactory (java_lazy "org.allbinary.business.user.role.UserRoleFactory"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var StoreFrontStatisticsData (java_lazy "org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsData"))
(var StoreFrontStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsInterface"))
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
(set RealTimeStoreFrontStatisticsView.__index RealTimeStoreFrontStatisticsView)
(set RealTimeStoreFrontStatisticsView.className "RealTimeStoreFrontStatisticsView")
(set RealTimeStoreFrontStatisticsView.javaClassName "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView")
(set RealTimeStoreFrontStatisticsView.java_implements " DomNodeInterface ")
(do
  (set RealTimeStoreFrontStatisticsView.java_interfaces (fn []
      [DomNodeInterface])))
(fn RealTimeStoreFrontStatisticsView._init_fields [self]
  (if (= self.storeFrontStatisticsInterface_pRealTimeStoreFrontStatisticsView nil)
    (do
      (set self.storeFrontStatisticsInterface_pRealTimeStoreFrontStatisticsView nil)))
  (if (= self.userRole_pRealTimeStoreFrontStatisticsView nil)
    (do
      (set self.userRole_pRealTimeStoreFrontStatisticsView nil))))
(fn RealTimeStoreFrontStatisticsView._jinit [self storeFrontStatisticsInterface userRole]
  (RealTimeStoreFrontStatisticsView._init_fields self)
  (set self.storeFrontStatisticsInterface_pRealTimeStoreFrontStatisticsView storeFrontStatisticsInterface)
  (set self.userRole_pRealTimeStoreFrontStatisticsView userRole)
  self)
(fn RealTimeStoreFrontStatisticsView.new [...]
  (var self (setmetatable {} RealTimeStoreFrontStatisticsView))
  (RealTimeStoreFrontStatisticsView._jinit self ...)
  self)
(fn RealTimeStoreFrontStatisticsView.toXmlNode [self document]
  (var node (document:createElement (. (StoreFrontStatisticsData.getInstance) "NAME")))
  (var storeFrontAdvertisementsStatisticsInterface (self.storeFrontStatisticsInterface_pRealTimeStoreFrontStatisticsView:getAdvertisements))
  (var storeFrontAdvertisementsStatisticsDomNodeInterface (StoreFrontAdvertisementsStatisticsView.new storeFrontAdvertisementsStatisticsInterface))
  (node:appendChild (storeFrontAdvertisementsStatisticsDomNodeInterface:toXmlNode document))
  (var storeFrontInventoryStatisticsInterface (self.storeFrontStatisticsInterface_pRealTimeStoreFrontStatisticsView:getInventory))
  (var storeFrontInventoryStatisticsDomNodeInterface (StoreFrontInventoryStatisticsView.new storeFrontInventoryStatisticsInterface))
  (node:appendChild (storeFrontInventoryStatisticsDomNodeInterface:toXmlNode document))
  (var storeFrontOrdersHistoryStatisticsInterface (self.storeFrontStatisticsInterface_pRealTimeStoreFrontStatisticsView:getOrders))
  (var storeFrontOrdersHistoryStatisticsDomNodeInterface (StoreFrontOrdersHistoryStatisticsView.new storeFrontOrdersHistoryStatisticsInterface))
  (node:appendChild (storeFrontOrdersHistoryStatisticsDomNodeInterface:toXmlNode document))
  (if (rawequal self.userRole_pRealTimeStoreFrontStatisticsView (. (UserRoleFactory.getInstance) "ADMINISTRATOR"))
    (do
      (var storeFrontUsersStatisticsInterface (self.storeFrontStatisticsInterface_pRealTimeStoreFrontStatisticsView:getUsers))
      (var storeFrontUsersStatisticsDomNodeInterface (StoreFrontUsersStatisticsView.new storeFrontUsersStatisticsInterface))
      (node:appendChild (storeFrontUsersStatisticsDomNodeInterface:toXmlNode document))))
  node)
RealTimeStoreFrontStatisticsView

