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
;; package org.allbinary.business.user.address
(var BillingAddressData {})
(tset package.loaded "org.allbinary.business.user.address.BillingAddressData" BillingAddressData)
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
(set BillingAddressData.__index BillingAddressData)
(set BillingAddressData.className "BillingAddressData")
(set BillingAddressData.javaClassName "org.allbinary.business.user.address.BillingAddressData")
(fn BillingAddressData._jinit [self]
  self)
(fn BillingAddressData.new [...]
  (var self (setmetatable {} BillingAddressData))
  (BillingAddressData._jinit self ...)
  self)
(set BillingAddressData.MAX 255)
(set BillingAddressData.MIN 0)
(set BillingAddressData.MULTIPLE "BILLINGADDRESSES")
(set BillingAddressData.STATES "BILLINGADDRESS_STATES")
(set BillingAddressData.SETTOSHIPPINGADDRESS "Set To Shipping Address")
(set BillingAddressData.SELECT "Select Billing Address")
(set BillingAddressData.SETTOSHIPPINGADDRESSNAME "SETTOSHIPPINGADDRESS")
(set BillingAddressData.BILLINGADDRESSES "BILLINGADDRESSES")
(set BillingAddressData.BILLINGADDRESS "BILLINGADDRESS")
(set BillingAddressData.ID "BILLINGADDRESS_ID")
(set BillingAddressData.ADDRESS "BILLINGADDRESS_ADDRESS")
(set BillingAddressData.NAME "BILLINGADDRESS_NAME")
(set BillingAddressData.STREET "BILLINGADDRESS_STREET")
(set BillingAddressData.CITY "BILLINGADDRESS_CITY")
(set BillingAddressData.STATE "BILLINGADDRESS_STATE")
(set BillingAddressData.CODE "BILLINGADDRESS_CODE")
(set BillingAddressData.COUNTRY "BILLINGADDRESS_COUNTRY")
BillingAddressData

