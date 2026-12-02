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
;; package org.allbinary.business.context.modules.storefront
(var StoreFrontView {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.StoreFrontView" StoreFrontView)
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
(var BasketData (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketData"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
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
(set StoreFrontView.__index StoreFrontView)
(set StoreFrontView.className "StoreFrontView")
(set StoreFrontView.javaClassName "org.allbinary.business.context.modules.storefront.StoreFrontView")
(set StoreFrontView.java_implements " DomNodeInterface ")
(do
  (set StoreFrontView.java_interfaces (fn []
      [DomNodeInterface])))
(fn StoreFrontView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.storeFrontInterface nil)
    (do
      (set self.storeFrontInterface nil))))
(fn StoreFrontView._jinit [self storeFrontInterface]
  (StoreFrontView._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Constructing: StoreFrontView for: ") ((. (require "allbinary_java") "to_string") (storeFrontInterface:getName))) self commonStrings.GET_INSTANCE)))
  (set self.storeFrontInterface storeFrontInterface)
  self)
(fn StoreFrontView.new [...]
  (var self (setmetatable {} StoreFrontView))
  (StoreFrontView._jinit self ...)
  self)
(fn StoreFrontView.toXmlNode [self document]
  (var hashMap (self.storeFrontInterface:toHashMap))
  (var storeFrontData (StoreFrontData.getInstance))
  (hashMap:put storeFrontData.CURRENTHOMEHOSTNAME (self.storeFrontInterface:getCurrentHomeHostName))
  (hashMap:put storeFrontData.CURRENTHOMEHOSTNAMEPATH (self.storeFrontInterface:getCurrentHomeHostNamePath))
  (hashMap:put storeFrontData.CURRENTHOSTNAME (self.storeFrontInterface:getCurrentHostName))
  (hashMap:put storeFrontData.CURRENTHOSTNAMEPATH (self.storeFrontInterface:getCurrentHostNamePath))
  (hashMap:put BasketData.NAME (self.storeFrontInterface:getBasketName))
  (var node (ModDomHelper.createNameValueNodes document storeFrontData.NAME hashMap))
  node)
StoreFrontView

