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
(set RealTimeStoreFrontStatisticsView.__index RealTimeStoreFrontStatisticsView)
(set RealTimeStoreFrontStatisticsView.className "RealTimeStoreFrontStatisticsView")
(set RealTimeStoreFrontStatisticsView.javaClassName "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView")
(set RealTimeStoreFrontStatisticsView.java_implements " DomNodeInterface ")
(do
  (set RealTimeStoreFrontStatisticsView.java_interfaces (fn []
      [DomNodeInterface])))
(fn RealTimeStoreFrontStatisticsView._init_fields [self]
  (if (= self.storeFrontStatisticsInterface nil)
    (do
      (set self.storeFrontStatisticsInterface nil)))
  (if (= self.userRole nil)
    (do
      (set self.userRole nil))))
(fn RealTimeStoreFrontStatisticsView._jinit [self storeFrontStatisticsInterface userRole]
  (RealTimeStoreFrontStatisticsView._init_fields self)
  (set self.storeFrontStatisticsInterface storeFrontStatisticsInterface)
  (set self.userRole userRole)
  self)
(fn RealTimeStoreFrontStatisticsView.new [...]
  (var self (setmetatable {} RealTimeStoreFrontStatisticsView))
  (RealTimeStoreFrontStatisticsView._jinit self ...)
  self)
(fn RealTimeStoreFrontStatisticsView.toXmlNode [self document]
  (var node (document:createElement (. (StoreFrontStatisticsData.getInstance) "NAME")))
  (var storeFrontAdvertisementsStatisticsInterface (self.storeFrontStatisticsInterface:getAdvertisements))
  (var storeFrontAdvertisementsStatisticsDomNodeInterface (StoreFrontAdvertisementsStatisticsView.new storeFrontAdvertisementsStatisticsInterface))
  (node:appendChild (storeFrontAdvertisementsStatisticsDomNodeInterface:toXmlNode document))
  (var storeFrontInventoryStatisticsInterface (self.storeFrontStatisticsInterface:getInventory))
  (var storeFrontInventoryStatisticsDomNodeInterface (StoreFrontInventoryStatisticsView.new storeFrontInventoryStatisticsInterface))
  (node:appendChild (storeFrontInventoryStatisticsDomNodeInterface:toXmlNode document))
  (var storeFrontOrdersHistoryStatisticsInterface (self.storeFrontStatisticsInterface:getOrders))
  (var storeFrontOrdersHistoryStatisticsDomNodeInterface (StoreFrontOrdersHistoryStatisticsView.new storeFrontOrdersHistoryStatisticsInterface))
  (node:appendChild (storeFrontOrdersHistoryStatisticsDomNodeInterface:toXmlNode document))
  (if (rawequal self.userRole (. (UserRoleFactory.getInstance) "ADMINISTRATOR"))
    (do
      (var storeFrontUsersStatisticsInterface (self.storeFrontStatisticsInterface:getUsers))
      (var storeFrontUsersStatisticsDomNodeInterface (StoreFrontUsersStatisticsView.new storeFrontUsersStatisticsInterface))
      (node:appendChild (storeFrontUsersStatisticsDomNodeInterface:toXmlNode document))))
  node)
RealTimeStoreFrontStatisticsView

