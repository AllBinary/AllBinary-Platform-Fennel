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
;; package views.generic.shipping
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ShippingMethodsView {})
(tset package.loaded "views.generic.shipping.ShippingMethodsView" ShippingMethodsView)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var StreetAddress (java_lazy "org.allbinary.business.user.address.StreetAddress"))
(var BasketInterface (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketInterface"))
(var OrderInterface (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderInterface"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var TaxFactory (java_lazy "org.allbinary.business.user.commerce.money.tax.TaxFactory"))
(var ShippingMethods (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethods"))
(var ShippingMethodsData (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethodsData"))
(var ShippingInterface (java_lazy "org.allbinary.business.user.commerce.shipping.modules.ShippingInterface"))
(var StreetAddressesEntityInterface (java_lazy "org.allbinary.data.tables.user.address.StreetAddressesEntityInterface"))
(var ShippingAddressesEntityFactory (java_lazy "org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var HttpStoreComponentView (require "views.business.context.modules.storefront.HttpStoreComponentView"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set ShippingMethodsView.__index ShippingMethodsView)
(set ShippingMethodsView.className "ShippingMethodsView")
(set ShippingMethodsView.javaClassName "views.generic.shipping.ShippingMethodsView")
(setmetatable ShippingMethodsView {"__index" HttpStoreComponentView})
(set ShippingMethodsView.java_implements " DomNodeInterface ")
(do
  (set ShippingMethodsView.java_interfaces (fn []
      [DomNodeInterface])))
(fn ShippingMethodsView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.shippingMethods nil)
    (do
      (set self.shippingMethods nil)))
  (if (= self.storeFrontInterface nil)
    (do
      (set self.storeFrontInterface nil))))
(fn ShippingMethodsView._jinit [self transformInfoInterface]
  (java_super_init HttpStoreComponentView self transformInfoInterface)
  (ShippingMethodsView._init_fields self)
  (set self.storeFrontInterface (StoreFrontFactory.getInstance (: (self:getTransformInfoInterface) "getStoreName")))
  (set self.shippingMethods (ShippingMethods.new self.abeClientInformation self.storeFrontInterface))
  self)
(fn ShippingMethodsView.new [...]
  (var self (setmetatable {} ShippingMethodsView))
  (ShippingMethodsView._jinit self ...)
  self)
(fn ShippingMethodsView.toXmlNode [self document]
  (var (try_ok try_error try_value) (pcall (fn []
      (var shippingMethodsNode (document:createElement ShippingMethodsData.SHIPPINGMETHODSORDERSUMMARIES))
      (var order (: (self:getWeblisketSession) "getOrder"))
      (var basket (: (: (self:getWeblisketSession) "getOrder") "getBasket"))
      (var shippingAddressesEntityInterface (: (ShippingAddressesEntityFactory.getInstance) "getInstance" (: (self:getWeblisketSession) "getUserName")))
      (var streetAddress (shippingAddressesEntityInterface:getDefault))
      (var shippingVector (self.shippingMethods:get))
      (var size (shippingVector:size))
      (for [index 0 (- size 1)]
        (var shippingMethodNode (document:createElement ShippingMethodsData.SHIPPINGMETHODORDERSUMMARY))
        (var shipping (shippingVector:get index))
        (var shippingView shipping)
        (shippingMethodNode:appendChild (shippingView:toXmlNode document))
        (var shippingCost (shipping:getCost order))
        (var subTotal (basket:getSubTotal))
        (var taxRate (: (: (TaxFactory.getInstance) "getInstance" self.abeClientInformation self.storeFrontInterface) "getTaxRate" streetAddress self.storeFrontInterface))
        (var tax (Money.new))
        (var total (Money.new))
        (total:add (tostring shippingCost))
        (total:add (tostring subTotal))
        (tax:add (tostring total))
        (tax:multiply taxRate)
        (total:add (tostring tax))
        (shippingMethodNode:appendChild (ModDomHelper.createNameValueNodes document ShippingMethodsData.SHIPPINGCOST (tostring shippingCost)))
        (shippingMethodNode:appendChild (ModDomHelper.createNameValueNodes document ShippingMethodsData.TAXRATE (tostring taxRate)))
        (shippingMethodNode:appendChild (ModDomHelper.createNameValueNodes document ShippingMethodsData.SUBTOTAL (tostring subTotal)))
        (shippingMethodNode:appendChild (ModDomHelper.createNameValueNodes document ShippingMethodsData.TAX (tostring tax)))
        (shippingMethodNode:appendChild (ModDomHelper.createNameValueNodes document ShippingMethodsData.TOTAL (tostring total)))
        (shippingMethodNode:appendChild (ModDomHelper.createNameValueNodes document (. (EntryData.getInstance) "DEFAULT") (: (self.shippingMethods:getDefault) "getName")))
        (shippingMethodsNode:appendChild shippingMethodNode))
      (do
        (values "__jreturn" shippingMethodsNode)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "XSLLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "toXmlNode" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(do
  (java_overload ShippingMethodsView "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn ShippingMethodsView.addDomNodeInterfaces [self]
  (self:addDomNodeInterface self)
  (values))
(java_overload ShippingMethodsView "addDomNodeInterfaces" 0)
(fn ShippingMethodsView.view [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:addDomNodeInterfaces)
      (do
        (values "__jreturn" ((java_super HttpStoreComponentView "view" 0) self))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to view ShippingMethods")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "view()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload ShippingMethodsView "view" 0)
ShippingMethodsView

