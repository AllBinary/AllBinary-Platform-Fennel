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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set OrderHistory.__index OrderHistory)
(set OrderHistory.className "OrderHistory")
(set OrderHistory.javaClassName "org.allbinary.business.user.commerce.inventory.order.OrderHistory")
(setmetatable OrderHistory {"__index" Order})
(set OrderHistory.java_implements " OrderHistoryInterface ")
(do
  (set OrderHistory.java_interfaces (fn []
      [OrderHistoryInterface])))
(fn OrderHistory._init_fields [self]
  (if (= self.userName_pOrderHistory nil)
    (do
      (set self.userName_pOrderHistory nil)))
  (if (= self.shippingAddress_pOrderHistory nil)
    (do
      (set self.shippingAddress_pOrderHistory nil)))
  (if (= self.billingAddress_pOrderHistory nil)
    (do
      (set self.billingAddress_pOrderHistory nil)))
  (if (= self.payment_pOrderHistory nil)
    (do
      (set self.payment_pOrderHistory nil)))
  (if (= self.shipDate_pOrderHistory nil)
    (do
      (set self.shipDate_pOrderHistory nil)))
  (if (= self.orderDate_pOrderHistory nil)
    (do
      (set self.orderDate_pOrderHistory nil)))
  (if (= self.transDate_pOrderHistory nil)
    (do
      (set self.transDate_pOrderHistory nil)))
  (if (= self.cancelDate_pOrderHistory nil)
    (do
      (set self.cancelDate_pOrderHistory nil)))
  (if (= self.status_pOrderHistory nil)
    (do
      (set self.status_pOrderHistory nil)))
  (if (= self.subTotal_pOrderHistory nil)
    (do
      (set self.subTotal_pOrderHistory nil)))
  (if (= self.shippingCost_pOrderHistory nil)
    (do
      (set self.shippingCost_pOrderHistory nil)))
  (if (= self.taxes_pOrderHistory nil)
    (do
      (set self.taxes_pOrderHistory nil)))
  (if (= self.total_pOrderHistory nil)
    (do
      (set self.total_pOrderHistory nil))))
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
  (set self.userName_pOrderHistory (orderHistory:getUserName))
  (set self.shippingAddress_pOrderHistory (orderHistory:getShippingAddress))
  (set self.billingAddress_pOrderHistory (orderHistory:getBillingAddress))
  (set self.payment_pOrderHistory (orderHistory:getPaymentInfo))
  (set self.shipDate_pOrderHistory (orderHistory:getShipDate))
  (set self.orderDate_pOrderHistory (orderHistory:getOrderDate))
  (set self.transDate_pOrderHistory (orderHistory:getTransDate))
  (set self.cancelDate_pOrderHistory (orderHistory:getCancelDate))
  (set self.status_pOrderHistory (orderHistory:getStatus))
  (set self.subTotal_pOrderHistory (orderHistory:getSubTotal))
  (set self.shippingCost_pOrderHistory (orderHistory:getShippingCost))
  (set self.taxes_pOrderHistory (orderHistory:getTaxes))
  (set self.total_pOrderHistory (orderHistory:getTotal))
  ((java_super Order "setUserComments" 1) self (orderHistory:getUserComments))
  ((java_super Order "setUserCancelComments" 1) self (orderHistory:getUserCancelComments))
  ((java_super Order "setStoreComments" 1) self (orderHistory:getStoreComments))
  ((java_super Order "setStoreCancelComments" 1) self (orderHistory:getStoreCancelComments))
  self)
(fn OrderHistory._new2_2 [self basketInterface orderHistoryHashMap]
  (java_super_init Order self (orderHistoryHashMap:get (. (StoreFrontData.getInstance) "NAME")) basketInterface (orderHistoryHashMap:get OrderData.ID) (orderHistoryHashMap:get ShippingMethodData.NAME) (orderHistoryHashMap:get (. (EntryData.getInstance) "SPECIAL")) (orderHistoryHashMap:get PaymentData.METHOD))
  (OrderHistory._init_fields self)
  (set self.shippingAddress_pOrderHistory (StreetAddress.new (orderHistoryHashMap:get ShippingAddressData.NAME) (orderHistoryHashMap:get ShippingAddressData.STREET) (orderHistoryHashMap:get ShippingAddressData.CITY) (orderHistoryHashMap:get ShippingAddressData.STATE) (orderHistoryHashMap:get ShippingAddressData.CODE) (orderHistoryHashMap:get ShippingAddressData.COUNTRY)))
  (set self.billingAddress_pOrderHistory (StreetAddress.new (orderHistoryHashMap:get BillingAddressData.NAME) (orderHistoryHashMap:get BillingAddressData.STREET) (orderHistoryHashMap:get BillingAddressData.CITY) (orderHistoryHashMap:get BillingAddressData.STATE) (orderHistoryHashMap:get BillingAddressData.CODE) (orderHistoryHashMap:get BillingAddressData.COUNTRY)))
  (set self.payment_pOrderHistory (Payment.new orderHistoryHashMap))
  (set self.userName_pOrderHistory (orderHistoryHashMap:get UserData.USERNAME))
  (set self.orderDate_pOrderHistory (orderHistoryHashMap:get OrderHistoryData.ORDERDATE))
  (set self.shipDate_pOrderHistory (orderHistoryHashMap:get OrderHistoryData.SHIPPEDDATE))
  (set self.transDate_pOrderHistory (orderHistoryHashMap:get OrderHistoryData.TRANSDATE))
  (set self.cancelDate_pOrderHistory (orderHistoryHashMap:get OrderHistoryData.CANCELDATE))
  (set self.status_pOrderHistory (orderHistoryHashMap:get OrderHistoryData.STATUS))
  (set self.subTotal_pOrderHistory (Money.new (orderHistoryHashMap:get OrderHistoryData.SUBTOTAL)))
  (set self.total_pOrderHistory (Money.new (orderHistoryHashMap:get OrderHistoryData.TOTAL)))
  (set self.shippingCost_pOrderHistory (Money.new (orderHistoryHashMap:get OrderHistoryData.SHIPPINGCOST)))
  (set self.taxes_pOrderHistory (Money.new (orderHistoryHashMap:get OrderHistoryData.TAX)))
  ((java_super Order "setUserComments" 1) self (orderHistoryHashMap:get OrderData.CUSTOMERCOMMENT))
  ((java_super Order "setUserCancelComments" 1) self (orderHistoryHashMap:get OrderData.CUSTOMERCANCELCOMMENT))
  ((java_super Order "setStoreComments" 1) self (orderHistoryHashMap:get OrderData.STORECOMMENT))
  ((java_super Order "setStoreCancelComments" 1) self (orderHistoryHashMap:get OrderData.STORECANCELCOMMENT))
  self)
(fn OrderHistory.setUserName [self value]
  (set self.userName_pOrderHistory value))
(do
  (java_overload OrderHistory "setUserName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn OrderHistory.setDefaultShippingAddress [self shippingAddress]
  (set self.shippingAddress_pOrderHistory shippingAddress))
(do
  (java_overload OrderHistory "setDefaultShippingAddress" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StreetAddress")))) "ClassOrInterfaceType:StreetAddress"))
(fn OrderHistory.setBillingAddress [self billingAddress]
  (set self.billingAddress_pOrderHistory billingAddress))
(do
  (java_overload OrderHistory "setBillingAddress" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StreetAddress")))) "ClassOrInterfaceType:StreetAddress"))
(fn OrderHistory.setPaymentInfo [self payment]
  (set self.payment_pOrderHistory payment))
(do
  (java_overload OrderHistory "setPaymentInfo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Payment")))) "ClassOrInterfaceType:Payment"))
(fn OrderHistory.setShipDate [self value]
  (set self.shipDate_pOrderHistory value))
(do
  (java_overload OrderHistory "setShipDate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn OrderHistory.setOrderDate [self value]
  (set self.orderDate_pOrderHistory value))
(do
  (java_overload OrderHistory "setOrderDate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn OrderHistory.setTransDate [self value]
  (set self.transDate_pOrderHistory value))
(do
  (java_overload OrderHistory "setTransDate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn OrderHistory.setCancelDate [self value]
  (set self.cancelDate_pOrderHistory value))
(do
  (java_overload OrderHistory "setCancelDate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn OrderHistory.setStatus [self value]
  (set self.status_pOrderHistory value))
(do
  (java_overload OrderHistory "setStatus" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn OrderHistory.setSubTotal [self value]
  (set self.subTotal_pOrderHistory value))
(do
  (java_overload OrderHistory "setSubTotal" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Money")))) "ClassOrInterfaceType:Money"))
(fn OrderHistory.setShippingCost [self value]
  (set self.shippingCost_pOrderHistory value))
(do
  (java_overload OrderHistory "setShippingCost" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Money")))) "ClassOrInterfaceType:Money"))
(fn OrderHistory.setTaxes [self value]
  (set self.taxes_pOrderHistory value))
(do
  (java_overload OrderHistory "setTaxes" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Money")))) "ClassOrInterfaceType:Money"))
(fn OrderHistory.setTotal [self value]
  (set self.total_pOrderHistory value))
(do
  (java_overload OrderHistory "setTotal" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Money")))) "ClassOrInterfaceType:Money"))
(fn OrderHistory.getUserName [self]
  self.userName_pOrderHistory)
(java_overload OrderHistory "getUserName" 0 nil "")
(fn OrderHistory.getShippingAddress [self]
  self.shippingAddress_pOrderHistory)
(java_overload OrderHistory "getShippingAddress" 0 nil "")
(fn OrderHistory.getBillingAddress [self]
  self.billingAddress_pOrderHistory)
(java_overload OrderHistory "getBillingAddress" 0 nil "")
(fn OrderHistory.getPaymentInfo [self]
  self.payment_pOrderHistory)
(java_overload OrderHistory "getPaymentInfo" 0 nil "")
(fn OrderHistory.getShipDate [self]
  self.shipDate_pOrderHistory)
(java_overload OrderHistory "getShipDate" 0 nil "")
(fn OrderHistory.getOrderDate [self]
  self.orderDate_pOrderHistory)
(java_overload OrderHistory "getOrderDate" 0 nil "")
(fn OrderHistory.getTransDate [self]
  self.transDate_pOrderHistory)
(java_overload OrderHistory "getTransDate" 0 nil "")
(fn OrderHistory.getCancelDate [self]
  self.cancelDate_pOrderHistory)
(java_overload OrderHistory "getCancelDate" 0 nil "")
(fn OrderHistory.getStatus [self]
  self.status_pOrderHistory)
(java_overload OrderHistory "getStatus" 0 nil "")
(fn OrderHistory.getSubTotal [self]
  self.subTotal_pOrderHistory)
(java_overload OrderHistory "getSubTotal" 0 nil "")
(fn OrderHistory.getShippingCost [self]
  self.shippingCost_pOrderHistory)
(java_overload OrderHistory "getShippingCost" 0 nil "")
(fn OrderHistory.getTaxes [self]
  self.taxes_pOrderHistory)
(java_overload OrderHistory "getTaxes" 0 nil "")
(fn OrderHistory.getTotal [self]
  self.total_pOrderHistory)
(java_overload OrderHistory "getTotal" 0 nil "")
(fn OrderHistory.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put UserData.USERNAME self.userName_pOrderHistory)
  (hashMap:put OrderHistoryData.ORDERDATE self.orderDate_pOrderHistory)
  (hashMap:put OrderHistoryData.SHIPPEDDATE self.shipDate_pOrderHistory)
  (hashMap:put OrderHistoryData.TRANSDATE self.transDate_pOrderHistory)
  (hashMap:put OrderHistoryData.CANCELDATE self.cancelDate_pOrderHistory)
  (hashMap:put OrderHistoryData.ORDERDATEFORMATTED ((. (require "allbinary_java") "to_string") (Date.new ((. (require "allbinary_java") "number_value") self.orderDate_pOrderHistory "longValue"))))
  (hashMap:put OrderHistoryData.SHIPPEDDATEFORMATTED ((. (require "allbinary_java") "to_string") (Date.new ((. (require "allbinary_java") "number_value") self.shipDate_pOrderHistory "longValue"))))
  (hashMap:put OrderHistoryData.TRANSDATEFORMATTED ((. (require "allbinary_java") "to_string") (Date.new ((. (require "allbinary_java") "number_value") self.transDate_pOrderHistory "longValue"))))
  (hashMap:put OrderHistoryData.CANCELDATEFORMATTED ((. (require "allbinary_java") "to_string") (Date.new ((. (require "allbinary_java") "number_value") self.cancelDate_pOrderHistory "longValue"))))
  (hashMap:put OrderHistoryData.STATUS self.status_pOrderHistory)
  (hashMap:put OrderHistoryData.SUBTOTAL ((. (require "allbinary_java") "to_string") self.subTotal_pOrderHistory))
  (hashMap:put OrderHistoryData.TOTAL ((. (require "allbinary_java") "to_string") self.total_pOrderHistory))
  (hashMap:put OrderHistoryData.SHIPPINGCOST ((. (require "allbinary_java") "to_string") self.shippingCost_pOrderHistory))
  (hashMap:put OrderHistoryData.TAX ((. (require "allbinary_java") "to_string") self.taxes_pOrderHistory))
  hashMap)
(java_overload OrderHistory "toHashMap" 0 nil "")
(fn OrderHistory.toXmlNode [self document]
  (var hashMap (self:toHashMap))
  (var keySet (hashMap:keySet))
  (var keyArray (keySet:toArray))
  (var size (or keyArray.n (length keyArray)))
  (var node (document:createElement OrderHistoryData.ORDERHISTORY))
  (node:appendChild ((java_super Order "toXmlNode" 1) self document))
  (var billingAddressNode (document:createElement BillingAddressData.BILLINGADDRESS))
  (billingAddressNode:appendChild (self.billingAddress_pOrderHistory:toXmlNode document))
  (var shippingAddressNode (document:createElement ShippingAddressData.SHIPPINGADDRESS))
  (shippingAddressNode:appendChild (self.shippingAddress_pOrderHistory:toXmlNode document))
  (node:appendChild billingAddressNode)
  (node:appendChild shippingAddressNode)
  (node:appendChild (self.payment_pOrderHistory:toXmlNode document))
  (for [i 0 (- size 1)]
    (var name (. keyArray (+ i 1)))
    (var value (hashMap:get name))
    (set value (: (StringUtil.getInstance) "getNonNull" value))
    (node:appendChild (ModDomHelper.createNameValueNodes document name value)))
  node)
(do
  (java_overload OrderHistory "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn OrderHistory.getPaymentMethod [self]
  ((java_super Order "getPaymentMethod" 0) self))
(java_overload OrderHistory "getPaymentMethod" 0 nil "")
OrderHistory

