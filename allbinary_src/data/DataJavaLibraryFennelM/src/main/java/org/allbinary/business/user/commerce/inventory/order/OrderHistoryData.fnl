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
(var OrderHistoryData {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData" OrderHistoryData)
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
(set OrderHistoryData.__index OrderHistoryData)
(set OrderHistoryData.className "OrderHistoryData")
(set OrderHistoryData.javaClassName "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData")
(fn OrderHistoryData._jinit [self]
  self)
(fn OrderHistoryData.new []
  (OrderHistoryData._jinit (setmetatable {} OrderHistoryData)))
(set OrderHistoryData.MAXIDLEN 19)
(set OrderHistoryData.DATEDELTA "DATE_DELTA")
(set OrderHistoryData.DATETYPE "DATE_TYPE")
(set OrderHistoryData.TYPELONG "TYPE_LONG")
(set OrderHistoryData.TYPECAESAR "TYPE_CAESAR")
(set OrderHistoryData.TODATE "TO_DATE")
(set OrderHistoryData.FROMHOUR "FROM_HOUR")
(set OrderHistoryData.FROMDAY "FROM_DAY")
(set OrderHistoryData.FROMMONTH "FROM_MONTH")
(set OrderHistoryData.FROMYEAR "FROM_YEAR")
(set OrderHistoryData.TOHOUR "TO_HOUR")
(set OrderHistoryData.TODAY "TO_DAY")
(set OrderHistoryData.TOMONTH "TO_MONTH")
(set OrderHistoryData.TOYEAR "TO_YEAR")
(set OrderHistoryData.ORDERHISTORY "ORDERHISTORY")
(set OrderHistoryData.SHIPPEDDATE "ORDERHISTORY_SHIPPED_DATE")
(set OrderHistoryData.ORDERDATE "ORDERHISTORY_ORDER_DATE")
(set OrderHistoryData.TRANSDATE "ORDERHISTORY_TRANS_DATE")
(set OrderHistoryData.CANCELDATE "ORDERHISTORY_CANCEL_DATE")
(set OrderHistoryData.SHIPPEDDATEFORMATTED "ORDERHISTORY_SHIPPED_DATE_FORMATTED")
(set OrderHistoryData.ORDERDATEFORMATTED "ORDERHISTORY_ORDER_DATE_FORMATTED")
(set OrderHistoryData.TRANSDATEFORMATTED "ORDERHISTORY_TRANS_DATE_FORMATTED")
(set OrderHistoryData.CANCELDATEFORMATTED "ORDERHISTORY_CANCEL_DATE_FORMATTED")
(set OrderHistoryData.SUBTOTAL "ORDERHISTORY_SUB_TOTAL")
(set OrderHistoryData.SHIPPINGCOST "ORDERHISTORY_SHIPPING_COST")
(set OrderHistoryData.TAX "ORDERHISTORY_TAX")
(set OrderHistoryData.TOTAL "ORDERHISTORY_TOTAL")
(set OrderHistoryData.CANCELINFO "ORDERHISTORY_CANCEL_INFO")
(set OrderHistoryData.CANCELTYPE "ORDERHISTORY_CANCEL_TYPE")
(set OrderHistoryData.STATUS "ORDERHISTORY_STATUS")
(set OrderHistoryData.PREPROCESSINGNAME "PREPROCESSING")
(set OrderHistoryData.PROCESSINGNAME "PROCESSING")
(set OrderHistoryData.CANCELLEDNAME "CANCELLED")
(set OrderHistoryData.PARTIALLYSHIPPEDNAME "PARTIALLYSHIPPED")
(set OrderHistoryData.SHIPPEDNAME "SHIPPED")
(set OrderHistoryData.PREPROCESSING "Order Preprocessing")
(set OrderHistoryData.PROCESSING "Order Processing")
(set OrderHistoryData.CANCELLED "Order Cancelled")
(set OrderHistoryData.PARTIALLYSHIPPED "Order Partially Shipped")
(set OrderHistoryData.SHIPPED "Order Shipped")
(set OrderHistoryData.SETSTATUS "Set Status")
OrderHistoryData

