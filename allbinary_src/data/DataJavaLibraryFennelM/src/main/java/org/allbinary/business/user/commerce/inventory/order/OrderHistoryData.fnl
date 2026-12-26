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

