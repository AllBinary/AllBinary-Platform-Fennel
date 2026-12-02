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
(var StoreFrontOrdersHistoryStatisticsView {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsView" StoreFrontOrdersHistoryStatisticsView)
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
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var StoreFrontOrdersHistoryStatisticsData (java_lazy "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData"))
(var StoreFrontOrdersHistoryStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface"))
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
(set StoreFrontOrdersHistoryStatisticsView.__index StoreFrontOrdersHistoryStatisticsView)
(set StoreFrontOrdersHistoryStatisticsView.className "StoreFrontOrdersHistoryStatisticsView")
(set StoreFrontOrdersHistoryStatisticsView.javaClassName "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsView")
(set StoreFrontOrdersHistoryStatisticsView.java_implements " DomNodeInterface ")
(do
  (set StoreFrontOrdersHistoryStatisticsView.java_interfaces (fn []
      [DomNodeInterface])))
(fn StoreFrontOrdersHistoryStatisticsView._init_fields [self]
  (if (= self.storeFrontOrdersHistoryStatisticsInterface nil)
    (do
      (set self.storeFrontOrdersHistoryStatisticsInterface nil))))
(fn StoreFrontOrdersHistoryStatisticsView._jinit [self storeFrontOrdersHistoryStatisticsInterface]
  (StoreFrontOrdersHistoryStatisticsView._init_fields self)
  (set self.storeFrontOrdersHistoryStatisticsInterface storeFrontOrdersHistoryStatisticsInterface)
  self)
(fn StoreFrontOrdersHistoryStatisticsView.new [...]
  (var self (setmetatable {} StoreFrontOrdersHistoryStatisticsView))
  (StoreFrontOrdersHistoryStatisticsView._jinit self ...)
  self)
(fn StoreFrontOrdersHistoryStatisticsView.toXmlNode [self document]
  (var hashMap (self.storeFrontOrdersHistoryStatisticsInterface:toHashMap))
  (var node (ModDomHelper.createNameValueNodes document (. (StoreFrontOrdersHistoryStatisticsData.getInstance) "NAME") hashMap))
  node)
StoreFrontOrdersHistoryStatisticsView

