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
;; package org.allbinary.business.context.modules.storefront.statistics.users
(var StoreFrontUsersStatisticsView {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView" StoreFrontUsersStatisticsView)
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
(var StoreFrontUsersStatisticsData (java_lazy "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsData"))
(var StoreFrontUsersStatisticsInterface (java_lazy "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface"))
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
(set StoreFrontUsersStatisticsView.__index StoreFrontUsersStatisticsView)
(set StoreFrontUsersStatisticsView.className "StoreFrontUsersStatisticsView")
(set StoreFrontUsersStatisticsView.javaClassName "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView")
(set StoreFrontUsersStatisticsView.java_implements " DomNodeInterface ")
(do
  (set StoreFrontUsersStatisticsView.java_interfaces (fn []
      [DomNodeInterface])))
(fn StoreFrontUsersStatisticsView._init_fields [self]
  (if (= self.storeFrontUsersStatisticsInterface nil)
    (do
      (set self.storeFrontUsersStatisticsInterface nil))))
(fn StoreFrontUsersStatisticsView._jinit [self storeFrontUsersStatisticsInterface]
  (StoreFrontUsersStatisticsView._init_fields self)
  (set self.storeFrontUsersStatisticsInterface storeFrontUsersStatisticsInterface)
  self)
(fn StoreFrontUsersStatisticsView.new [...]
  (var self (setmetatable {} StoreFrontUsersStatisticsView))
  (StoreFrontUsersStatisticsView._jinit self ...)
  self)
(fn StoreFrontUsersStatisticsView.toXmlNode [self document]
  (var hashMap (self.storeFrontUsersStatisticsInterface:toHashMap))
  (var node (ModDomHelper.createNameValueNodes document (. (StoreFrontUsersStatisticsData.getInstance) "NAME") hashMap))
  node)
StoreFrontUsersStatisticsView

