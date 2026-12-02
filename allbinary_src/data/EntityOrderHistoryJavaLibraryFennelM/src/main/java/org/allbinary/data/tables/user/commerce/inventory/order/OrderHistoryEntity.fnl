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
;; package org.allbinary.data.tables.user.commerce.inventory.order
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var OrderHistoryEntity {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity" OrderHistoryEntity)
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
(var Calendar (java_lazy "java.util.Calendar"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Random (java_lazy "java.util.Random"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var HistoryDbInitInfo (java_lazy "org.allbinary.business.init.db.HistoryDbInitInfo"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var BillingAddressData (java_lazy "org.allbinary.business.user.address.BillingAddressData"))
(var ShippingAddressData (java_lazy "org.allbinary.business.user.address.ShippingAddressData"))
(var StreetAddress (java_lazy "org.allbinary.business.user.address.StreetAddress"))
(var Basket (java_lazy "org.allbinary.business.user.commerce.inventory.basket.Basket"))
(var BasketInterface (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketInterface"))
(var Order (java_lazy "org.allbinary.business.user.commerce.inventory.order.Order"))
(var OrderData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderData"))
(var OrderHistory (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistory"))
(var OrderHistoryData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var PaymentData (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentData"))
(var PaymentInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentInterface"))
(var TaxFactory (java_lazy "org.allbinary.business.user.commerce.money.tax.TaxFactory"))
(var ShippingMethodData (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethodData"))
(var ShippingMethods (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethods"))
(var ShippingInterface (java_lazy "org.allbinary.business.user.commerce.shipping.modules.ShippingInterface"))
(var OrderHistoryIdGenerator (java_lazy "org.allbinary.data.generator.OrderHistoryIdGenerator"))
(var TableDataFactory (java_lazy "org.allbinary.data.tables.TableDataFactory"))
(var BillingAddressesEntity (java_lazy "org.allbinary.data.tables.user.address.billing.BillingAddressesEntity"))
(var ShippingAddressesEntity (java_lazy "org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity"))
(var PaymentEntity (java_lazy "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var SuperCrypt (java_lazy "org.allbinary.logic.control.crypt.SuperCrypt"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var OrderHistoryEntityInterface (require "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface"))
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
(set OrderHistoryEntity.__index OrderHistoryEntity)
(set OrderHistoryEntity.className "OrderHistoryEntity")
(set OrderHistoryEntity.javaClassName "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity")
(setmetatable OrderHistoryEntity {"__index" AbSqlBean})
(set OrderHistoryEntity.java_implements " OrderHistoryEntityInterface ")
(do
  (set OrderHistoryEntity.java_interfaces (fn []
      [OrderHistoryEntityInterface])))
(fn OrderHistoryEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tableName "orderhistory"))
(fn OrderHistoryEntity._jinit [self]
  (java_super_init AbSqlBean self (HistoryDbInitInfo.new))
  (OrderHistoryEntity._init_fields self)
  (self:setTableName self.tableName)
  self)
(fn OrderHistoryEntity.new [...]
  (var self (setmetatable {} OrderHistoryEntity))
  (OrderHistoryEntity._jinit self ...)
  self)
(fn OrderHistoryEntity.insert_j2 [self userName order]
  (var vector (BasicArrayListD.new))
  (var (try_ok try_error try_value) (pcall (fn []
      (var paymentInterface (: (PaymentEntity.new) "getDefault" userName))
      (var billingAddress (: (BillingAddressesEntity.new userName) "getDefault"))
      (var shippingAddress (: (ShippingAddressesEntity.new userName) "getDefault"))
      (var abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
      (var storeFrontInterface (StoreFrontFactory.getInstance (order:getStoreName)))
      (var shippingInterface (: (ShippingMethods.new abeClientInformation storeFrontInterface) "getShippingInterface" (order:getShippingMethod)))
      (var shippingCost (shippingInterface:getCost order))
      (var basketInterface (order:getBasket))
      (var subTotal (basketInterface:getSubTotal))
      (var taxRate (: (: (TaxFactory.getInstance) "getInstance" abeClientInformation storeFrontInterface) "getTaxRate" shippingAddress storeFrontInterface))
      (var tax (Money.new))
      (var total (Money.new))
      (total:add (tostring shippingCost))
      (total:add (tostring subTotal))
      (tax:add (tostring total))
      (tax:multiply taxRate)
      (total:add (tostring tax))
      (var empty (. (StringUtil.getInstance) "EMPTY_STRING"))
      (vector:add (: (OrderHistoryIdGenerator.new) "getNext"))
      (var ZERO (. (TableDataFactory.getInstance) "ZERO_STRING"))
      (vector:add (order:getId))
      (vector:add userName)
      (vector:add (order:getStoreName))
      (var calendar (Calendar.getInstance))
      (var time (tostring (tostring (calendar:getTimeInMillis))))
      (vector:add ZERO)
      (vector:add time)
      (vector:add ZERO)
      (vector:add ZERO)
      (vector:add OrderHistoryData.PREPROCESSING)
      (vector:add (order:getPaymentMethod))
      (if (not (rawequal paymentInterface nil))
        (do
          (vector:add (paymentInterface:getName))
          (vector:add (paymentInterface:getType))
          (vector:add (paymentInterface:getExpiration))
          (var random (: (Random.new) "nextInt" SuperCrypt.KEYMAX))
          (vector:add (: (SuperCrypt.new random) "encrypt" (paymentInterface:getNumber)))
          (vector:add (tostring random)))
        (do
          (vector:add empty)
          (vector:add empty)
          (vector:add empty)
          (vector:add empty)
          (vector:add ZERO)))
      (if (not (rawequal billingAddress nil))
        (do
          (vector:add (billingAddress:getName))
          (vector:add (billingAddress:getStreet))
          (vector:add (billingAddress:getCity))
          (vector:add (billingAddress:getState))
          (vector:add (billingAddress:getCode))
          (vector:add (billingAddress:getCountry)))
        (do
          (vector:add empty)
          (vector:add empty)
          (vector:add empty)
          (vector:add empty)
          (vector:add empty)
          (vector:add empty)))
      (if (not (rawequal shippingAddress nil))
        (do
          (vector:add (shippingAddress:getName))
          (vector:add (shippingAddress:getStreet))
          (vector:add (shippingAddress:getCity))
          (vector:add (shippingAddress:getState))
          (vector:add (shippingAddress:getCode))
          (vector:add (shippingAddress:getCountry)))
        (do
          (vector:add empty)
          (vector:add empty)
          (vector:add empty)
          (vector:add empty)
          (vector:add empty)
          (vector:add empty)))
      (vector:add (order:getShippingMethod))
      (vector:add (tostring subTotal))
      (vector:add (tostring shippingCost))
      (vector:add (tostring tax))
      (vector:add (tostring total))
      (vector:add (order:getSpecial))
      (vector:add (order:getUserComments))
      (vector:add (order:getUserCancelComments))
      (vector:add (order:getStoreComments))
      (vector:add (order:getStoreCancelComments))
      (self:insert vector)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self self.INSERT))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Command Failed: ") ((. (require "allbinary_java") "to_string") vector)) self self.INSERT e))))))
(fn OrderHistoryEntity.insert_j1 [self values_jf]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super AbSqlBean "insert" 1) self values_jf)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self self.INSERT))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.INSERT e))))))
(fn OrderHistoryEntity.insert [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:insert_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:insert_j1 ...))
        (do
          (var parent (. (getmetatable OrderHistoryEntity) "__index"))
          (if parent.insert
            (do
              (parent.insert self ...))
            (do
              (error (.. "No method insert takes " (.. count " arguments")))
              (values))))))))
(set OrderHistoryEntity.insert__jdispatcher OrderHistoryEntity.insert)
(fn OrderHistoryEntity.setStatus [self orderId status]
  (var (try_ok try_error try_value) (pcall (fn []
      (var calendar (Calendar.getInstance))
      (var time (tostring (tostring (calendar:getTimeInMillis))))
      (var updateHashMap (: (StdUtil.getInstance) "createHashMap"))
      (updateHashMap:put OrderHistoryData.STATUS status)
      (if (rawequal (or (or (and (< status OrderHistoryData.CANCELLED) (- 1)) (and (> status OrderHistoryData.CANCELLED) 1)) 0) 0)
        (do
          (updateHashMap:put OrderHistoryData.CANCELDATE time)) (rawequal (or (or (and (< status OrderHistoryData.SHIPPED) (- 1)) (and (> status OrderHistoryData.SHIPPED) 1)) 0) 0)
        (do
          (updateHashMap:put OrderHistoryData.SHIPPEDDATE time)))
      ((java_super AbSqlBean "updateWhere" 3) self OrderData.ID orderId updateHashMap)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "setStatus" e))))))
(do
  (java_overload OrderHistoryEntity "setStatus" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))))))
(fn OrderHistoryEntity.setPaymentMethod [self orderId paymentMethod]
  (var (try_ok try_error try_value) (pcall (fn []
      (var calendar (Calendar.getInstance))
      (var time (tostring (tostring (calendar:getTimeInMillis))))
      (var updateHashMap (: (StdUtil.getInstance) "createHashMap"))
      (updateHashMap:put PaymentData.METHOD paymentMethod)
      (updateHashMap:put OrderHistoryData.TRANSDATE time)
      ((java_super AbSqlBean "updateWhere" 3) self OrderData.ID orderId updateHashMap)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "setPaymentMethod" e))))))
(do
  (java_overload OrderHistoryEntity "setPaymentMethod" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))))))
(fn OrderHistoryEntity.getStoreOrders [self storeFrontInterface]
  (var orderReviewVector (BasicArrayListD.new))
  (var whereHashMap (: (StdUtil.getInstance) "createHashMap"))
  (whereHashMap:put (. (StoreFrontData.getInstance) "NAME") (storeFrontInterface:getName))
  (var orderHashMapVector ((java_super AbSqlBean "getRows" 1) self whereHashMap))
  (var size (orderHashMapVector:size))
  (for [i 0 (- size 1)]
    (var orderReviewHashMap (orderHashMapVector:get i))
    (var orderReview (OrderHistory.new (Basket.new) orderReviewHashMap))
    (orderReviewVector:add orderReview))
  orderReviewVector)
(do
  (java_overload OrderHistoryEntity "getStoreOrders" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StoreFrontInterface"))))))
(fn OrderHistoryEntity.getOrders_j1 [self userName]
  (var orderReviewVector (BasicArrayListD.new))
  (var whereHashMap (: (StdUtil.getInstance) "createHashMap"))
  (whereHashMap:put UserData.USERNAME userName)
  (var orderHashMapVector ((java_super AbSqlBean "getRows" 1) self whereHashMap))
  (var size (orderHashMapVector:size))
  (for [index 0 (- size 1)]
    (var orderReviewHashMap (orderHashMapVector:get index))
    (var orderReview (OrderHistory.new (Basket.new) orderReviewHashMap))
    (orderReviewVector:add orderReview))
  orderReviewVector)
(fn OrderHistoryEntity.getOrders_j3 [self status fromDate toDate]
  (var orderReviewVector (BasicArrayListD.new))
  (var whereHashMap (: (StdUtil.getInstance) "createHashMap"))
  (whereHashMap:put OrderHistoryData.STATUS status)
  (var orderHashMapVector ((java_super AbSqlBean "getRowsWhereBetween" 4) self whereHashMap OrderHistoryData.ORDERDATE fromDate toDate))
  (var size (orderHashMapVector:size))
  (for [index 0 (- size 1)]
    (var orderReviewHashMap (orderHashMapVector:get index))
    (var orderReview (OrderHistory.new (Basket.new) orderReviewHashMap))
    (orderReviewVector:add orderReview))
  orderReviewVector)
(fn OrderHistoryEntity.getOrders_j2 [self fromDate toDate]
  (var orderReviewVector (BasicArrayListD.new))
  (var orderHashMapVector ((java_super AbSqlBean "getRowsWhereBetween" 3) self OrderHistoryData.ORDERDATE fromDate toDate))
  (var size (orderHashMapVector:size))
  (for [index 0 (- size 1)]
    (var orderReviewHashMap (orderHashMapVector:get index))
    (var orderReview (OrderHistory.new (Basket.new) orderReviewHashMap))
    (orderReviewVector:add orderReview))
  orderReviewVector)
(fn OrderHistoryEntity.getOrders [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getOrders_j1 ...))
    (do
      (if (= count 3)
        (do
          (self:getOrders_j3 ...))
        (do
          (if (= count 2)
            (do
              (self:getOrders_j2 ...))
            (do
              (var parent (. (getmetatable OrderHistoryEntity) "__index"))
              (if parent.getOrders
                (do
                  (parent.getOrders self ...))
                (do
                  (error (.. "No method getOrders takes " (.. count " arguments")))
                  (values))))))))))
(set OrderHistoryEntity.getOrders__jdispatcher OrderHistoryEntity.getOrders)
(fn OrderHistoryEntity.getOrder [self id]
  (var whereHashMap (: (StdUtil.getInstance) "createHashMap"))
  (whereHashMap:put OrderData.ID id)
  (var orderReviewHashMap ((java_super AbSqlBean "getRow" 1) self whereHashMap))
  (if (not (rawequal orderReviewHashMap nil))
    (do
      (var orderHistory (OrderHistory.new (Basket.new) orderReviewHashMap))
      orderHistory)
    (do
      nil)))
(do
  (java_overload OrderHistoryEntity "getOrder" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn OrderHistoryEntity.createTableStatement [self]
  (var entryData (EntryData.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "CREATE TABLE ")
  (stringBuffer:append self.tableName)
  (stringBuffer:append " (")
  (stringBuffer:append entryData.ID)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append OrderData.ID)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append UserData.USERNAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (. (StoreFrontData.getInstance) "NAME"))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append OrderHistoryData.SHIPPEDDATE)
  (stringBuffer:append " BIGINT(19) UNSIGNED ,")
  (stringBuffer:append OrderHistoryData.ORDERDATE)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append OrderHistoryData.TRANSDATE)
  (stringBuffer:append " BIGINT(19) UNSIGNED ,")
  (stringBuffer:append OrderHistoryData.CANCELDATE)
  (stringBuffer:append " BIGINT(19) UNSIGNED ,")
  (stringBuffer:append OrderHistoryData.STATUS)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append PaymentData.METHOD)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append PaymentData.NAME)
  (stringBuffer:append " VARCHAR(255) ,")
  (stringBuffer:append PaymentData.TYPE)
  (stringBuffer:append " VARCHAR(255) ,")
  (stringBuffer:append PaymentData.EXPIRATION)
  (stringBuffer:append " VARCHAR(255) ,")
  (stringBuffer:append PaymentData.NUMBER)
  (stringBuffer:append " VARCHAR(255) ,")
  (stringBuffer:append entryData.ENCRYPTION)
  (stringBuffer:append " BIGINT(19) UNSIGNED ,")
  (stringBuffer:append BillingAddressData.NAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append BillingAddressData.STREET)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append BillingAddressData.CITY)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append BillingAddressData.STATE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append BillingAddressData.CODE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append BillingAddressData.COUNTRY)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append ShippingAddressData.NAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append ShippingAddressData.STREET)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append ShippingAddressData.CITY)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append ShippingAddressData.STATE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append ShippingAddressData.CODE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append ShippingAddressData.COUNTRY)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append ShippingMethodData.NAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append OrderHistoryData.SUBTOTAL)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append OrderHistoryData.SHIPPINGCOST)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append OrderHistoryData.TAX)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append OrderHistoryData.TOTAL)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append entryData.SPECIAL)
  (stringBuffer:append " VARCHAR(255) ,")
  (stringBuffer:append OrderData.CUSTOMERCOMMENT)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append OrderData.CUSTOMERCANCELCOMMENT)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append OrderData.STORECOMMENT)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append OrderData.STORECANCELCOMMENT)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append "PRIMARY KEY(")
  (stringBuffer:append entryData.ID)
  (stringBuffer:append ") )")
  (tostring stringBuffer))
(java_overload OrderHistoryEntity "createTableStatement" 0)
(fn OrderHistoryEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload OrderHistoryEntity "createTable" 0)
(fn OrderHistoryEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload OrderHistoryEntity "dropTable" 0)
(fn OrderHistoryEntity.update [self whereHashMap orderHashMap]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:updateWhere whereHashMap orderHashMap)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0))))
(do
  (java_overload OrderHistoryEntity "update" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))) (or (= java_a2 nil) (java_is java_a2 "HashMap"))))))
OrderHistoryEntity

