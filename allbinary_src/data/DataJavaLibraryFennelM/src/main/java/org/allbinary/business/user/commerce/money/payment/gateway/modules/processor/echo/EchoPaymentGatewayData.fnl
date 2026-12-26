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
;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo
(var EchoPaymentGatewayData {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.EchoPaymentGatewayData" EchoPaymentGatewayData)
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
(set EchoPaymentGatewayData.__index EchoPaymentGatewayData)
(set EchoPaymentGatewayData.className "EchoPaymentGatewayData")
(set EchoPaymentGatewayData.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.EchoPaymentGatewayData")
(fn EchoPaymentGatewayData._jinit [self]
  self)
(fn EchoPaymentGatewayData.new [...]
  (var self (setmetatable {} EchoPaymentGatewayData))
  (EchoPaymentGatewayData._jinit self ...)
  self)
(set EchoPaymentGatewayData.TRANSACTION_TYPE "transaction_type")
(set EchoPaymentGatewayData.MERCHANT_ECHO_ID "merchant_echo_id")
(set EchoPaymentGatewayData.ORDER_TYPE "order_type")
(set EchoPaymentGatewayData.MERCHANT_PIN "merchant_pin")
(set EchoPaymentGatewayData.ISP_ECHO_ID "isp_echo_id")
(set EchoPaymentGatewayData.ISP_PIN "isp_pin")
(set EchoPaymentGatewayData.BILLING_IP_ADDRESS "billing_ip_address")
(set EchoPaymentGatewayData.MERCHANT_EMAIL "merchant_email")
(set EchoPaymentGatewayData.AUTHORIZATION "authorization")
(set EchoPaymentGatewayData.BILLING_PREFIX "billing_prefix")
(set EchoPaymentGatewayData.BILLING_NAME "billing_name")
(set EchoPaymentGatewayData.BILLING_FIRST_NAME "billing_first_name")
(set EchoPaymentGatewayData.BILLING_LAST_NAME "billing_last_name")
(set EchoPaymentGatewayData.BILLING_COMPANY_NAME "billing_company_name")
(set EchoPaymentGatewayData.BILLING_ADDRESS1 "billing_address1")
(set EchoPaymentGatewayData.BILLING_ADDRESS2 "billing_address2")
(set EchoPaymentGatewayData.BILLING_CITY "billing_city")
(set EchoPaymentGatewayData.BILLING_STATE "billing_state")
(set EchoPaymentGatewayData.BILLING_ZIP "billing_zip")
(set EchoPaymentGatewayData.BILLING_COUNTRY "billing_country")
(set EchoPaymentGatewayData.BILLING_PHONE "billing_phone")
(set EchoPaymentGatewayData.BILLING_FAX "billing_fax")
(set EchoPaymentGatewayData.BILLING_EMAIL "billing_email")
(set EchoPaymentGatewayData.CC_NUMBER "cc_number")
(set EchoPaymentGatewayData.CCEXP_MONTH "ccexp_month")
(set EchoPaymentGatewayData.CCEXP_YEAR "ccexp_year")
(set EchoPaymentGatewayData.CNP_RECURRING "cnp_recurring")
(set EchoPaymentGatewayData.cnp_security "cnp_security")
(set EchoPaymentGatewayData.COUNTER "counter")
(set EchoPaymentGatewayData.DEBUG "debug")
(set EchoPaymentGatewayData.EC_ACCOUNT "ec_account")
(set EchoPaymentGatewayData.EC_ACCOUNT_TYPE "ec_account_type")
(set EchoPaymentGatewayData.EC_ADDRESS1 "ec_address1")
(set EchoPaymentGatewayData.EC_ADDRESS2 "ec_address2")
(set EchoPaymentGatewayData.EC_BANK_NAME "ec_bank_name")
(set EchoPaymentGatewayData.EC_CITY "ec_city")
(set EchoPaymentGatewayData.EC_EMAIL "ec_email")
(set EchoPaymentGatewayData.EC_FIRST_NAME "ec_first_name")
(set EchoPaymentGatewayData.EC_ID_COUNTRY "ec_id_country")
(set EchoPaymentGatewayData.EC_ID_EXP_MM "ec_id_exp_mm")
(set EchoPaymentGatewayData.EC_ID_EXP_DD "ec_id_exp_dd")
(set EchoPaymentGatewayData.EC_ID_EXP_YY "ec_id_exp_yy")
(set EchoPaymentGatewayData.EC_ID_NUMBER "ec_id_number")
(set EchoPaymentGatewayData.EC_ID_STATE "ec_id_state")
(set EchoPaymentGatewayData.EC_ID_TYPE "ec_id_type")
(set EchoPaymentGatewayData.EC_LAST_NAME "ec_last_name")
(set EchoPaymentGatewayData.EC_BUSINESS_NAME "ec_BUSINESS_NAME")
(set EchoPaymentGatewayData.EC_LICENSE_NUMBER "ec_LICENSE_NUMBER")
(set EchoPaymentGatewayData.EC_LICENSE_STATE "ec_LICENSE_STATE")
(set EchoPaymentGatewayData.EC_MERCHANT_REF "ec_MERCHANT_REF")
(set EchoPaymentGatewayData.EC_NBDS_CODE "ec_NBDS_CODE")
(set EchoPaymentGatewayData.EC_OTHER_NAME "ec_other_name")
(set EchoPaymentGatewayData.EC_PAYEE "ec_payee")
(set EchoPaymentGatewayData.EC_PAYMENT_TYPE "ec_payment_type")
(set EchoPaymentGatewayData.EC_RT "ec_rt")
(set EchoPaymentGatewayData.EC_SERIAL_NUMBER "ec_serial_number")
(set EchoPaymentGatewayData.EC_STATE "ec_state")
(set EchoPaymentGatewayData.EC_TRANSACTION_DT "ec_transaction_dt")
(set EchoPaymentGatewayData.EC_ZIP "ec_zip")
(set EchoPaymentGatewayData.GRAND_TOTAL "grand_total")
(set EchoPaymentGatewayData.MERCHANT_TRACE_NBR "merchant_trace_nbr")
(set EchoPaymentGatewayData.ORDER_NUMBER "order_number")
(set EchoPaymentGatewayData.ORIGINAL_AMOUNT "original_amount")
(set EchoPaymentGatewayData.ORIGINAL_TRANDATE_MM "original_trandate_mm")
(set EchoPaymentGatewayData.ORIGINAL_TRANDATE_DD "original_trandate_dd")
(set EchoPaymentGatewayData.ORIGINAL_TRANDATE_YYYY "original_trandate_yyyy")
(set EchoPaymentGatewayData.ORIGINAL_REFERENCE "original_reference")
(set EchoPaymentGatewayData.PRODUCT_DESCRIPTION "product_description")
(set EchoPaymentGatewayData.PURCHASE_ORDER_NUMBER "purchase_order_number")
(set EchoPaymentGatewayData.SALES_TAX "sales_tax")
EchoPaymentGatewayData

