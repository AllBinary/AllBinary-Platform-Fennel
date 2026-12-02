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
(var StoreFrontInventoryStatisticsView {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView" StoreFrontInventoryStatisticsView)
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
(var StoreFrontInventoryStatisticsData (java_lazy "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData"))
(var StoreFrontInventoryStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface"))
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
(set StoreFrontInventoryStatisticsView.__index StoreFrontInventoryStatisticsView)
(set StoreFrontInventoryStatisticsView.className "StoreFrontInventoryStatisticsView")
(set StoreFrontInventoryStatisticsView.javaClassName "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView")
(set StoreFrontInventoryStatisticsView.java_implements " DomNodeInterface ")
(do
  (set StoreFrontInventoryStatisticsView.java_interfaces (fn []
      [DomNodeInterface])))
(fn StoreFrontInventoryStatisticsView._init_fields [self]
  (if (= self.storeFrontInventoryStatisticsInterface nil)
    (do
      (set self.storeFrontInventoryStatisticsInterface nil))))
(fn StoreFrontInventoryStatisticsView._jinit [self storeFrontInventoryStatisticsInterface]
  (StoreFrontInventoryStatisticsView._init_fields self)
  (set self.storeFrontInventoryStatisticsInterface storeFrontInventoryStatisticsInterface)
  self)
(fn StoreFrontInventoryStatisticsView.new [...]
  (var self (setmetatable {} StoreFrontInventoryStatisticsView))
  (StoreFrontInventoryStatisticsView._jinit self ...)
  self)
(fn StoreFrontInventoryStatisticsView.toXmlNode [self document]
  (var hashMap (self.storeFrontInventoryStatisticsInterface:toHashMap))
  (var node (ModDomHelper.createNameValueNodes document (. (StoreFrontInventoryStatisticsData.getInstance) "NAME") hashMap))
  node)
StoreFrontInventoryStatisticsView

