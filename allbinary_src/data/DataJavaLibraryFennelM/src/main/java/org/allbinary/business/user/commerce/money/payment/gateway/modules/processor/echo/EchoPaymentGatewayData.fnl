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

