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
(var OrderItemsEntity {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity" OrderItemsEntity)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var ListIterator (java_lazy "java.util.ListIterator"))
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var HistoryDbInitInfo (java_lazy "org.allbinary.business.init.db.HistoryDbInitInfo"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var ShippingAddressData (java_lazy "org.allbinary.business.user.address.ShippingAddressData"))
(var BasketInterface (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketInterface"))
(var BasketReview (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketReview"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var Item (java_lazy "org.allbinary.business.user.commerce.inventory.item.Item"))
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
(var OrderData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderData"))
(var OrderHistoryData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData"))
(var OrderInterface (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderInterface"))
(var ShippingMethodData (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethodData"))
(var OrderItemIdGenerator (java_lazy "org.allbinary.data.generator.OrderItemIdGenerator"))
(var TableDataFactory (java_lazy "org.allbinary.data.tables.TableDataFactory"))
(var InventoryEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity"))
(var InventoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var OrderItemsEntityInterface (require "org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityInterface"))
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
(set OrderItemsEntity.__index OrderItemsEntity)
(set OrderItemsEntity.className "OrderItemsEntity")
(set OrderItemsEntity.javaClassName "org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity")
(setmetatable OrderItemsEntity {"__index" AbSqlBean})
(set OrderItemsEntity.java_implements " OrderItemsEntityInterface ")
(do
  (set OrderItemsEntity.java_interfaces (fn []
      [OrderItemsEntityInterface])))
(fn OrderItemsEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicItemData (BasicItemData.getInstance))
  (set self.tableName "orderitems"))
(fn OrderItemsEntity._jinit [self]
  (java_super_init AbSqlBean self (HistoryDbInitInfo.new))
  (OrderItemsEntity._init_fields self)
  (self:setTableName self.tableName)
  self)
(fn OrderItemsEntity.new [...]
  (var self (setmetatable {} OrderItemsEntity))
  (OrderItemsEntity._jinit self ...)
  self)
(fn OrderItemsEntity.insert_j2 [self userName order]
  (var vector (BasicArrayListD.new))
  (var (try_ok try_error try_value) (pcall (fn []
      (var basket (order:getBasket))
      (var items (basket:getIds))
      (var ZERO_STRING (. (TableDataFactory.getInstance) "ZERO_STRING"))
      (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
      (var inventoryEntity (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance"))
      (var itemsArray (items:toArray))
      (var itemsSize (or itemsArray.n (length itemsArray)))
      (for [i 0 (- itemsSize 1)]
        (var item (. itemsArray (+ i 1)))
        (var itemInterface (inventoryEntity:getItem item))
        (set vector (BasicArrayListD.new))
        (vector:add (: (OrderItemIdGenerator.new) "getNext"))
        (vector:add (order:getId))
        (vector:add (. (TableDataFactory.getInstance) "INTEGER_MAX_VALUE_STRING"))
        (vector:add userName)
        (vector:add (order:getStoreName))
        (vector:add (itemInterface:getId))
        (vector:add ((. (require "allbinary_java") "to_string") (basket:getNumberOf item)))
        (vector:add (itemInterface:getNewOrUsed))
        (vector:add (itemInterface:getSummary))
        (vector:add (itemInterface:getDistributor))
        (vector:add (itemInterface:getIdUsedByDistributor))
        (vector:add (itemInterface:getProducedBy))
        (vector:add (itemInterface:getProductionDate))
        (vector:add (itemInterface:getStartProductionDate))
        (vector:add (itemInterface:getDescription))
        (vector:add (itemInterface:getKeywords))
        (vector:add (itemInterface:getCategory))
        (vector:add (itemInterface:getType))
        (vector:add (itemInterface:getSmallImage))
        (vector:add (itemInterface:getMediumImage))
        (vector:add (itemInterface:getLargeImage))
        (vector:add (itemInterface:getWeight))
        (vector:add ((. (require "allbinary_java") "to_string") (itemInterface:getPrice)))
        (vector:add (itemInterface:getComment))
        (vector:add (itemInterface:getCustoms))
        (vector:add (itemInterface:getDownloads))
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add EMPTY_STRING)
        (vector:add ZERO_STRING)
        (vector:add ZERO_STRING)
        (vector:add ZERO_STRING)
        (vector:add ZERO_STRING)
        (self:insert vector))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. "Command Success Added: " ((. (require "allbinary_java") "to_string") (items:size))) self self.INSERT))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:put (.. "Command Failed: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") vector))) self self.INSERT e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn OrderItemsEntity.setStatus [self orderId groupId status]
  (var (try_ok try_error try_value) (pcall (fn []
      (var whereHashMap (: (StdUtil.getInstance) "createHashMap"))
      (var updateHashMap (: (StdUtil.getInstance) "createHashMap"))
      (whereHashMap:put OrderData.ID orderId)
      (whereHashMap:put ShippingMethodData.GROUP groupId)
      (updateHashMap:put OrderHistoryData.STATUS status)
      ((java_super AbSqlBean "updateWhere" 2) self whereHashMap updateHashMap)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:put self.commonStrings.FAILURE self "setStatus" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload OrderItemsEntity "setStatus" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (= (type java_a3) "string")))) "ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:String"))
(fn OrderItemsEntity.isEverythingShipped [self orderId]
  (var jf_ret_42 false)
  (var jf_val_42 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_43 false)
      (var jf_pack_43 nil)
      (var itemStatusVector ((java_super AbSqlBean "getColumnWhere" 3) self OrderHistoryData.STATUS OrderData.ID orderId))
      (var size (itemStatusVector:size))
      (for [index 0 (- size 1) &until jf_ret_43]
        (var status (itemStatusVector:get index))
        (if (not (rawequal (or (or (and (< status OrderHistoryData.SHIPPED) (- 1)) (and (> status OrderHistoryData.SHIPPED) 1)) 0) 0))
          (do
            (do
              (set jf_ret_43 true) (set jf_pack_43 (table.pack "__jreturn" false))))))
      (if jf_ret_43 (if jf_pack_43 (table.unpack jf_pack_43 1 jf_pack_43.n))
        (do
        (do
          (values "__jreturn" true)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:put self.commonStrings.FAILURE self "isEverythingShipped" e)))
          (set jf_ret_42 true) (set jf_val_42 false)))))
  (if jf_ret_42 jf_val_42
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(do
  (java_overload OrderItemsEntity "isEverythingShipped" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn OrderItemsEntity.getBasketReview [self orderId]
  (var jf_ret_47 false)
  (var jf_val_47 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var basketReview (BasketReview.new))
      (var keyValues (: (StdUtil.getInstance) "createHashMap"))
      (keyValues:put OrderData.ID orderId)
      (var items ((java_super AbSqlBean "getRows" 1) self keyValues))
      (var entryData (EntryData.getInstance))
      (if (and (not (rawequal items nil)) (> (items:size) 0))
        (do
          (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
          (var itemsArray (items:toArray))
          (var itemsSize (or itemsArray.n (length itemsArray)))
          (for [i 0 (- itemsSize 1)]
            (var itemHashMap (. itemsArray (+ i 1)))
            (itemHashMap:put self.basicItemData.INBASKETS EMPTY_STRING)
            (itemHashMap:put entryData.ENABLE EMPTY_STRING)
            (itemHashMap:put entryData.TIMECREATED EMPTY_STRING)
            (itemHashMap:put entryData.LASTMODIFIED EMPTY_STRING)
            (itemHashMap:put self.basicItemData.GROUPS EMPTY_STRING)
            (itemHashMap:put self.basicItemData.OPTIONS EMPTY_STRING)
            (itemHashMap:put self.basicItemData.PERMISSIONS EMPTY_STRING)
            (itemHashMap:put self.basicItemData.SPECIALS EMPTY_STRING)
            (var item (Item.new itemHashMap))
            (basketReview:addItem item))
          (do
            (values "__jreturn" basketReview)))
        (do
          (do
            (values "__jreturn" nil)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:put self.commonStrings.FAILURE self "getBasketReview" e)))
          (set jf_ret_47 true) (set jf_val_47 nil)))))
  (if jf_ret_47 jf_val_47
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(do
  (java_overload OrderItemsEntity "getBasketReview" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn OrderItemsEntity.createTableStatement [self]
  (var entryData (EntryData.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "CREATE TABLE ")
  (stringBuffer:append self.tableName)
  (stringBuffer:append " (")
  (stringBuffer:append entryData.ID)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append OrderData.ID)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append ShippingMethodData.GROUP)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append UserData.USERNAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (. (StoreFrontData.getInstance) "NAME"))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.ID)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.NUMBER)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.NEWORUSED)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.SUMMARY)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.DISTRIBUTOR)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.IDUSEDBYDISTRIBUTOR)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.PRODUCEDBY)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.PRODUCTIONDATE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.STARTPRODUCTIONDATE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.DESCRIPTION)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append self.basicItemData.KEYWORDS)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.CATEGORY)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.TYPE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.SMALLIMAGE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.MEDIUMIMAGE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.LARGEIMAGE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.WEIGHT)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.PRICE)
  (stringBuffer:append " VARCHAR(20) NOT NULL,")
  (stringBuffer:append self.basicItemData.COMMENT)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append self.basicItemData.CUSTOMS)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.basicItemData.DOWNLOADS)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append ShippingMethodData.COST)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append OrderHistoryData.TAX)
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
  (stringBuffer:append entryData.SPECIAL)
  (stringBuffer:append " VARCHAR(255) ,")
  (stringBuffer:append OrderHistoryData.STATUS)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append OrderHistoryData.CANCELINFO)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append OrderHistoryData.CANCELTYPE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append OrderHistoryData.SHIPPEDDATE)
  (stringBuffer:append " BIGINT(19) UNSIGNED ,")
  (stringBuffer:append OrderHistoryData.ORDERDATE)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append OrderHistoryData.TRANSDATE)
  (stringBuffer:append " BIGINT(19) UNSIGNED ,")
  (stringBuffer:append OrderHistoryData.CANCELDATE)
  (stringBuffer:append " BIGINT(19) UNSIGNED ,")
  (stringBuffer:append "PRIMARY KEY(")
  (stringBuffer:append entryData.ID)
  (stringBuffer:append ") )")
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload OrderItemsEntity "createTableStatement" 0 nil "")
(fn OrderItemsEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload OrderItemsEntity "createTable" 0 nil "")
(fn OrderItemsEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload OrderItemsEntity "dropTable" 0 nil "")
(fn OrderItemsEntity.insert_j1 [self values_jf]
  ((java_super AbSqlBean "insert" 1) self values_jf)
  (values))
(fn OrderItemsEntity.insert [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:insert_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:insert_j1 ...))
        (do
          (var parent (. (getmetatable OrderItemsEntity) "__index"))
          (if parent.insert
            (do
              (parent.insert self ...))
            (do
              (error (.. "No method insert takes " (.. count " arguments")))
              (values))))))))
(set OrderItemsEntity.insert__jdispatcher OrderItemsEntity.insert)
OrderItemsEntity

