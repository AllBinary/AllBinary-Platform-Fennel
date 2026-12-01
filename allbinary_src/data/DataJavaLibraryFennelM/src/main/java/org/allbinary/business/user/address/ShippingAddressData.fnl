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
(var ShippingAddressData {})
(tset package.loaded "org.allbinary.business.user.address.ShippingAddressData" ShippingAddressData)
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
(set ShippingAddressData.__index ShippingAddressData)
(set ShippingAddressData.className "ShippingAddressData")
(set ShippingAddressData.javaClassName "org.allbinary.business.user.address.ShippingAddressData")
(fn ShippingAddressData._jinit [self]
  self)
(fn ShippingAddressData.new [...]
  (var self (setmetatable {} ShippingAddressData))
  (ShippingAddressData._jinit self ...)
  self)
(set ShippingAddressData.SETTOBILLINGADDRESS "Set To Billing Address")
(set ShippingAddressData.SELECT "Select Shipping Address")
(set ShippingAddressData.SELECTNAME "SELECTSHIPPINGADDRESS")
(set ShippingAddressData.MULTIPLE "SHIPPINGADDRESSES")
(set ShippingAddressData.SHIPPINGADDRESSES "SHIPPINGADDRESSES")
(set ShippingAddressData.SHIPPINGADDRESS "SHIPPINGADDRESS")
(set ShippingAddressData.ID "SHIPPINGADDRESS_ID")
(set ShippingAddressData.ADDRESS "SHIPPINGADDRESS_ADDRESS")
(set ShippingAddressData.NAME "SHIPPINGADDRESS_NAME")
(set ShippingAddressData.STREET "SHIPPINGADDRESS_STREET")
(set ShippingAddressData.CITY "SHIPPINGADDRESS_CITY")
(set ShippingAddressData.STATE "SHIPPINGADDRESS_STATE")
(set ShippingAddressData.CODE "SHIPPINGADDRESS_CODE")
(set ShippingAddressData.COUNTRY "SHIPPINGADDRESS_COUNTRY")
(set ShippingAddressData.TAX "SHIPPINGADDRESS_TAX")
ShippingAddressData

