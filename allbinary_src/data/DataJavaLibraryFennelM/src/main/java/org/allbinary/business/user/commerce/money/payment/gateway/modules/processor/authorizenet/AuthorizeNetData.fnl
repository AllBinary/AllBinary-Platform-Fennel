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
;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet
(var AuthorizeNetData {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.AuthorizeNetData" AuthorizeNetData)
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
(set AuthorizeNetData.__index AuthorizeNetData)
(set AuthorizeNetData.className "AuthorizeNetData")
(set AuthorizeNetData.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.AuthorizeNetData")
(fn AuthorizeNetData._jinit [self]
  self)
(fn AuthorizeNetData.new [...]
  (var self (setmetatable {} AuthorizeNetData))
  (AuthorizeNetData._jinit self ...)
  self)
(set AuthorizeNetData.X_LOGIN "x_login")
(set AuthorizeNetData.X_TRAN_KEY "x_tran_key")
(set AuthorizeNetData.X_VERSION "x_version")
(set AuthorizeNetData.X_TEST_REQUEST "x_test_request")
(set AuthorizeNetData.X_RELAY_RESPONSE "x_relay_response")
(set AuthorizeNetData.X_DUPLICATE_WINDOW "x_duplicate_window")
(set AuthorizeNetData.X_FIRST_NAME "x_first_name")
(set AuthorizeNetData.X_LAST_NAME "x_last_name")
(set AuthorizeNetData.X_COMPANY "x_company")
(set AuthorizeNetData.X_ADDRESS "x_address")
(set AuthorizeNetData.X_CITY "x_city")
(set AuthorizeNetData.X_STATE "x_state")
(set AuthorizeNetData.X_ZIP "x_zip")
(set AuthorizeNetData.X_COUNTRY "x_country")
(set AuthorizeNetData.X_PHONE "x_phone")
(set AuthorizeNetData.X_FAX "x_fax")
(set AuthorizeNetData.X_CUST_ID "x_cust_id")
(set AuthorizeNetData.X_CUSTOMER_IP "x_customer_ip")
(set AuthorizeNetData.X_CUSTOMER_TAX_ID "x_customer_tax_id")
(set AuthorizeNetData.X_EMAIL_CUSTOMER "x_email_customer")
(set AuthorizeNetData.X_EMAIL "x_email")
(set AuthorizeNetData.X_EMAIL_MERCHANT "x_email_merchant")
(set AuthorizeNetData.X_INVOICE_NUM "x_invoice_num")
(set AuthorizeNetData.X_DESCRIPTION "x_description")
(set AuthorizeNetData.X_SHIP_TO_FIRST_NAME "x_ship_to_first_name")
(set AuthorizeNetData.X_SHIP_TO_LAST_NAME "x_ship_to_last_name")
(set AuthorizeNetData.X_SHIP_TO_COMPANY "x_ship_to_company")
(set AuthorizeNetData.X_SHIP_TO_ADDRESS "x_ship_to_address")
(set AuthorizeNetData.X_SHIP_TO_CITY "x_ship_to_city")
(set AuthorizeNetData.X_SHIP_TO_STATE "x_ship_to_state")
(set AuthorizeNetData.X_SHIP_TO_ZIP "x_ship_to_zip")
(set AuthorizeNetData.X_SHIP_TO_COUNTRY "x_ship_to_country")
(set AuthorizeNetData.X_AMOUNT "x_amount")
(set AuthorizeNetData.X_CURRENCY_CODE "x_currency_code")
(set AuthorizeNetData.X_METHOD "x_method")
(set AuthorizeNetData.X_TYPE "x_type")
(set AuthorizeNetData.X_RECURRING_BILLING "x_recurring_billing")
(set AuthorizeNetData.X_BANK_ABA_CODE "x_bank_aba_code")
(set AuthorizeNetData.X_BANK_ACCT_NUM "x_bank_acct_num")
(set AuthorizeNetData.X_BANK_ACCT_TYPE "x_bank_acct_type")
(set AuthorizeNetData.X_BANK_NAME "x_bank_name")
(set AuthorizeNetData.X_BANK_ACCT_NAME "x_bank_acct_name")
(set AuthorizeNetData.X_ECHECK_TYPE "x_echeck_type")
(set AuthorizeNetData.X_CARD_NUM "x_card_num")
(set AuthorizeNetData.X_EXP_DATE "x_exp_date")
(set AuthorizeNetData.X_CARD_CODE "x_card_code")
(set AuthorizeNetData.X_TRANS_ID "x_trans_id")
(set AuthorizeNetData.X_AUTH_CODE "x_auth_code")
(set AuthorizeNetData.X_PO_NUM "x_po_num")
(set AuthorizeNetData.X_TAX "x_tax")
(set AuthorizeNetData.X_TAX_EXEMPT "x_tax_exempt")
(set AuthorizeNetData.X_FREIGHT "x_freight")
(set AuthorizeNetData.X_DUTY "x_duty")
AuthorizeNetData

