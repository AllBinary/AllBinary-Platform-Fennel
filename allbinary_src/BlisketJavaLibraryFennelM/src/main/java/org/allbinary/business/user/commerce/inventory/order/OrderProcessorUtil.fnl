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
(var OrderProcessorUtil {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.order.OrderProcessorUtil" OrderProcessorUtil)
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
(var OrderIdGenerator (java_lazy "org.allbinary.data.generator.OrderIdGenerator"))
(var OrderHistoryEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity"))
(var OrderItemsEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity"))
(var Order (java_lazy "org.allbinary.business.user.commerce.inventory.order.Order"))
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
(set OrderProcessorUtil.__index OrderProcessorUtil)
(set OrderProcessorUtil.className "OrderProcessorUtil")
(set OrderProcessorUtil.javaClassName "org.allbinary.business.user.commerce.inventory.order.OrderProcessorUtil")
(fn OrderProcessorUtil._init_fields [self]
  (set self.ORDER_PROCESSED "Order Processed"))
(fn OrderProcessorUtil._jinit [self]
  (OrderProcessorUtil._init_fields self)
  self)
(fn OrderProcessorUtil.new []
  (OrderProcessorUtil._jinit (setmetatable {} OrderProcessorUtil)))
(fn OrderProcessorUtil.getInstance []
  OrderProcessorUtil.instance_f)
(fn OrderProcessorUtil.process [self userName order]
  (var orderItems (OrderItemsEntity.new))
  (var orderHistory (OrderHistoryEntity.new))
  (order:setId (: (OrderIdGenerator.new) "getNext"))
  (orderItems:insert userName order)
  (orderHistory:insert userName order)
  self.ORDER_PROCESSED)
(set OrderProcessorUtil.instance_f (OrderProcessorUtil.new))
OrderProcessorUtil

