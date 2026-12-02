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
;; package org.allbinary.business.user.commerce.inventory.order
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var OrderHistory {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.order.OrderHistory" OrderHistory)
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
(var Date (java_lazy "java.util.Date"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var BillingAddressData (java_lazy "org.allbinary.business.user.address.BillingAddressData"))
(var ShippingAddressData (java_lazy "org.allbinary.business.user.address.ShippingAddressData"))
(var StreetAddress (java_lazy "org.allbinary.business.user.address.StreetAddress"))
(var BasketInterface (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketInterface"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var MoneyException (java_lazy "org.allbinary.business.user.commerce.money.MoneyException"))
(var Payment (java_lazy "org.allbinary.business.user.commerce.money.payment.Payment"))
(var PaymentData (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentData"))
(var ShippingMethodData (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethodData"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var Order (require "org.allbinary.business.user.commerce.inventory.order.Order"))
(var OrderHistoryInterface (require "org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface"))
(var OrderData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderData"))
(var OrderHistoryData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData"))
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
(set OrderHistory.__index OrderHistory)
(set OrderHistory.className "OrderHistory")
(set OrderHistory.javaClassName "org.allbinary.business.user.commerce.inventory.order.OrderHistory")
(setmetatable OrderHistory {"__index" Order})
(set OrderHistory.java_implements " OrderHistoryInterface ")
(do
  (set OrderHistory.java_interfaces (fn []
      [OrderHistoryInterface])))
(fn OrderHistory._init_fields [self]
  (if (= self.userName nil)
    (do
      (set self.userName nil)))
  (if (= self.shippingAddress nil)
    (do
      (set self.shippingAddress nil)))
  (if (= self.billingAddress nil)
    (do
      (set self.billingAddress nil)))
  (if (= self.payment nil)
    (do
      (set self.payment nil)))
  (if (= self.shipDate nil)
    (do
      (set self.shipDate nil)))
  (if (= self.orderDate nil)
    (do
      (set self.orderDate nil)))
  (if (= self.transDate nil)
    (do
      (set self.transDate nil)))
  (if (= self.cancelDate nil)
    (do
      (set self.cancelDate nil)))
  (if (= self.status nil)
    (do
      (set self.status nil)))
  (if (= self.subTotal nil)
    (do
      (set self.subTotal nil)))
  (if (= self.shippingCost nil)
    (do
      (set self.shippingCost nil)))
  (if (= self.taxes nil)
    (do
      (set self.taxes nil)))
  (if (= self.total nil)
    (do
      (set self.total nil))))
(fn OrderHistory._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (OrderHistory._new1 self ...)) (= count 2)
    (do
      (OrderHistory._new2 self ...))
    (do
      (error (.. "No constructor of OrderHistory takes " (.. count " arguments")))
      (values))))
(fn OrderHistory.new [...]
  (var self (setmetatable {} OrderHistory))
  (OrderHistory._jinit self ...)
  self)
(fn OrderHistory._new2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "BasketInterface"))) (or (= java_a2 nil) (java_is java_a2 "OrderHistory")))
    (do
      (OrderHistory._new2_1 self ...))
    (do
      (OrderHistory._new2_2 self ...))))
(fn OrderHistory._new1 [self basketInterface]
  (java_super_init Order self basketInterface)
  (OrderHistory._init_fields self)
  self)
(fn OrderHistory._new2_1 [self basketInterface orderHistory]
  (java_super_init Order self (orderHistory:getStoreName) basketInterface (orderHistory:getId) (orderHistory:getShippingMethod) (orderHistory:getSpecial) (orderHistory:getPaymentMethod))
  (OrderHistory._init_fields self)
  (set self.userName (orderHistory:getUserName))
  (set self.shippingAddress (orderHistory:getShippingAddress))
  (set self.billingAddress (orderHistory:getBillingAddress))
  (set self.payment (orderHistory:getPaymentInfo))
  (set self.shipDate (orderHistory:getShipDate))
  (set self.orderDate (orderHistory:getOrderDate))
  (set self.transDate (orderHistory:getTransDate))
  (set self.cancelDate (orderHistory:getCancelDate))
  (set self.status (orderHistory:getStatus))
  (set self.subTotal (orderHistory:getSubTotal))
  (set self.shippingCost (orderHistory:getShippingCost))
  (set self.taxes (orderHistory:getTaxes))
  (set self.total (orderHistory:getTotal))
  ((java_super Order "setUserComments" 1) self (orderHistory:getUserComments))
  ((java_super Order "setUserCancelComments" 1) self (orderHistory:getUserCancelComments))
  ((java_super Order "setStoreComments" 1) self (orderHistory:getStoreComments))
  ((java_super Order "setStoreCancelComments" 1) self (orderHistory:getStoreCancelComments))
  self)
(fn OrderHistory._new2_2 [self basketInterface orderHistoryHashMap]
  (java_super_init Order self (orderHistoryHashMap:get (. (StoreFrontData.getInstance) "NAME")) basketInterface (orderHistoryHashMap:get OrderData.ID) (orderHistoryHashMap:get ShippingMethodData.NAME) (orderHistoryHashMap:get (. (EntryData.getInstance) "SPECIAL")) (orderHistoryHashMap:get PaymentData.METHOD))
  (OrderHistory._init_fields self)
  (set self.shippingAddress (StreetAddress.new (orderHistoryHashMap:get ShippingAddressData.NAME) (orderHistoryHashMap:get ShippingAddressData.STREET) (orderHistoryHashMap:get ShippingAddressData.CITY) (orderHistoryHashMap:get ShippingAddressData.STATE) (orderHistoryHashMap:get ShippingAddressData.CODE) (orderHistoryHashMap:get ShippingAddressData.COUNTRY)))
  (set self.billingAddress (StreetAddress.new (orderHistoryHashMap:get BillingAddressData.NAME) (orderHistoryHashMap:get BillingAddressData.STREET) (orderHistoryHashMap:get BillingAddressData.CITY) (orderHistoryHashMap:get BillingAddressData.STATE) (orderHistoryHashMap:get BillingAddressData.CODE) (orderHistoryHashMap:get BillingAddressData.COUNTRY)))
  (set self.payment (Payment.new orderHistoryHashMap))
  (set self.userName (orderHistoryHashMap:get UserData.USERNAME))
  (set self.orderDate (orderHistoryHashMap:get OrderHistoryData.ORDERDATE))
  (set self.shipDate (orderHistoryHashMap:get OrderHistoryData.SHIPPEDDATE))
  (set self.transDate (orderHistoryHashMap:get OrderHistoryData.TRANSDATE))
  (set self.cancelDate (orderHistoryHashMap:get OrderHistoryData.CANCELDATE))
  (set self.status (orderHistoryHashMap:get OrderHistoryData.STATUS))
  (set self.subTotal (Money.new (orderHistoryHashMap:get OrderHistoryData.SUBTOTAL)))
  (set self.total (Money.new (orderHistoryHashMap:get OrderHistoryData.TOTAL)))
  (set self.shippingCost (Money.new (orderHistoryHashMap:get OrderHistoryData.SHIPPINGCOST)))
  (set self.taxes (Money.new (orderHistoryHashMap:get OrderHistoryData.TAX)))
  ((java_super Order "setUserComments" 1) self (orderHistoryHashMap:get OrderData.CUSTOMERCOMMENT))
  ((java_super Order "setUserCancelComments" 1) self (orderHistoryHashMap:get OrderData.CUSTOMERCANCELCOMMENT))
  ((java_super Order "setStoreComments" 1) self (orderHistoryHashMap:get OrderData.STORECOMMENT))
  ((java_super Order "setStoreCancelComments" 1) self (orderHistoryHashMap:get OrderData.STORECANCELCOMMENT))
  self)
(fn OrderHistory.setUserName [self value]
  (set self.userName value))
(do
  (java_overload OrderHistory "setUserName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn OrderHistory.setDefaultShippingAddress [self shippingAddress]
  (set self.shippingAddress shippingAddress))
(do
  (java_overload OrderHistory "setDefaultShippingAddress" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StreetAddress"))))))
(fn OrderHistory.setBillingAddress [self billingAddress]
  (set self.billingAddress billingAddress))
(do
  (java_overload OrderHistory "setBillingAddress" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StreetAddress"))))))
(fn OrderHistory.setPaymentInfo [self payment]
  (set self.payment payment))
(do
  (java_overload OrderHistory "setPaymentInfo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Payment"))))))
(fn OrderHistory.setShipDate [self value]
  (set self.shipDate value))
(do
  (java_overload OrderHistory "setShipDate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn OrderHistory.setOrderDate [self value]
  (set self.orderDate value))
(do
  (java_overload OrderHistory "setOrderDate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn OrderHistory.setTransDate [self value]
  (set self.transDate value))
(do
  (java_overload OrderHistory "setTransDate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn OrderHistory.setCancelDate [self value]
  (set self.cancelDate value))
(do
  (java_overload OrderHistory "setCancelDate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn OrderHistory.setStatus [self value]
  (set self.status value))
(do
  (java_overload OrderHistory "setStatus" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn OrderHistory.setSubTotal [self value]
  (set self.subTotal value))
(do
  (java_overload OrderHistory "setSubTotal" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Money"))))))
(fn OrderHistory.setShippingCost [self value]
  (set self.shippingCost value))
(do
  (java_overload OrderHistory "setShippingCost" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Money"))))))
(fn OrderHistory.setTaxes [self value]
  (set self.taxes value))
(do
  (java_overload OrderHistory "setTaxes" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Money"))))))
(fn OrderHistory.setTotal [self value]
  (set self.total value))
(do
  (java_overload OrderHistory "setTotal" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Money"))))))
(fn OrderHistory.getUserName [self]
  self.userName)
(java_overload OrderHistory "getUserName" 0)
(fn OrderHistory.getShippingAddress [self]
  self.shippingAddress)
(java_overload OrderHistory "getShippingAddress" 0)
(fn OrderHistory.getBillingAddress [self]
  self.billingAddress)
(java_overload OrderHistory "getBillingAddress" 0)
(fn OrderHistory.getPaymentInfo [self]
  self.payment)
(java_overload OrderHistory "getPaymentInfo" 0)
(fn OrderHistory.getShipDate [self]
  self.shipDate)
(java_overload OrderHistory "getShipDate" 0)
(fn OrderHistory.getOrderDate [self]
  self.orderDate)
(java_overload OrderHistory "getOrderDate" 0)
(fn OrderHistory.getTransDate [self]
  self.transDate)
(java_overload OrderHistory "getTransDate" 0)
(fn OrderHistory.getCancelDate [self]
  self.cancelDate)
(java_overload OrderHistory "getCancelDate" 0)
(fn OrderHistory.getStatus [self]
  self.status)
(java_overload OrderHistory "getStatus" 0)
(fn OrderHistory.getSubTotal [self]
  self.subTotal)
(java_overload OrderHistory "getSubTotal" 0)
(fn OrderHistory.getShippingCost [self]
  self.shippingCost)
(java_overload OrderHistory "getShippingCost" 0)
(fn OrderHistory.getTaxes [self]
  self.taxes)
(java_overload OrderHistory "getTaxes" 0)
(fn OrderHistory.getTotal [self]
  self.total)
(java_overload OrderHistory "getTotal" 0)
(fn OrderHistory.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put UserData.USERNAME self.userName)
  (hashMap:put OrderHistoryData.ORDERDATE self.orderDate)
  (hashMap:put OrderHistoryData.SHIPPEDDATE self.shipDate)
  (hashMap:put OrderHistoryData.TRANSDATE self.transDate)
  (hashMap:put OrderHistoryData.CANCELDATE self.cancelDate)
  (hashMap:put OrderHistoryData.ORDERDATEFORMATTED (tostring (Date.new ((. (require "allbinary_java") "number_value") self.orderDate "longValue"))))
  (hashMap:put OrderHistoryData.SHIPPEDDATEFORMATTED (tostring (Date.new ((. (require "allbinary_java") "number_value") self.shipDate "longValue"))))
  (hashMap:put OrderHistoryData.TRANSDATEFORMATTED (tostring (Date.new ((. (require "allbinary_java") "number_value") self.transDate "longValue"))))
  (hashMap:put OrderHistoryData.CANCELDATEFORMATTED (tostring (Date.new ((. (require "allbinary_java") "number_value") self.cancelDate "longValue"))))
  (hashMap:put OrderHistoryData.STATUS self.status)
  (hashMap:put OrderHistoryData.SUBTOTAL (tostring self.subTotal))
  (hashMap:put OrderHistoryData.TOTAL (tostring self.total))
  (hashMap:put OrderHistoryData.SHIPPINGCOST (tostring self.shippingCost))
  (hashMap:put OrderHistoryData.TAX (tostring self.taxes))
  hashMap)
(java_overload OrderHistory "toHashMap" 0)
(fn OrderHistory.toXmlNode [self document]
  (var hashMap (self:toHashMap))
  (var keySet (hashMap:keySet))
  (var keyArray (keySet:toArray))
  (var size (or keyArray.n (length keyArray)))
  (var node (document:createElement OrderHistoryData.ORDERHISTORY))
  (node:appendChild ((java_super Order "toXmlNode" 1) self document))
  (var billingAddressNode (document:createElement BillingAddressData.BILLINGADDRESS))
  (billingAddressNode:appendChild (self.billingAddress:toXmlNode document))
  (var shippingAddressNode (document:createElement ShippingAddressData.SHIPPINGADDRESS))
  (shippingAddressNode:appendChild (self.shippingAddress:toXmlNode document))
  (node:appendChild billingAddressNode)
  (node:appendChild shippingAddressNode)
  (node:appendChild (self.payment:toXmlNode document))
  (for [i 0 (- size 1)]
    (var name (. keyArray (+ i 1)))
    (var value (hashMap:get name))
    (set value (: (StringUtil.getInstance) "getNonNull" value))
    (node:appendChild (ModDomHelper.createNameValueNodes document name value)))
  node)
(do
  (java_overload OrderHistory "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn OrderHistory.getPaymentMethod [self]
  ((java_super Order "getPaymentMethod" 0) self))
(java_overload OrderHistory "getPaymentMethod" 0)
OrderHistory

