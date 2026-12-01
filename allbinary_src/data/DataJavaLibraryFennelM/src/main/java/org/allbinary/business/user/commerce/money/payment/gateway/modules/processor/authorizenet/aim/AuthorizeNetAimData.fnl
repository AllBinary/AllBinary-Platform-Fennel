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
;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim
(var AuthorizeNetAimData {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim.AuthorizeNetAimData" AuthorizeNetAimData)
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
(set AuthorizeNetAimData.__index AuthorizeNetAimData)
(set AuthorizeNetAimData.className "AuthorizeNetAimData")
(set AuthorizeNetAimData.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim.AuthorizeNetAimData")
(fn AuthorizeNetAimData._jinit [self]
  self)
(fn AuthorizeNetAimData.new [...]
  (var self (setmetatable {} AuthorizeNetAimData))
  (AuthorizeNetAimData._jinit self ...)
  self)
(set AuthorizeNetAimData.X_DELIM_DATA "x_delim_data")
(set AuthorizeNetAimData.X_DELIM_CHAR "x_delim_char")
(set AuthorizeNetAimData.X_ENCAP_CHAR "x_encap_char")
(set AuthorizeNetAimData.X_AUTHENTICATION_INDICATOR "x_authentication_indicator")
(set AuthorizeNetAimData.X_CARDHOLDER_AUTHENTICATION_VALUE "x_cardholder_authentication_value")
(set AuthorizeNetAimData.X_DRIVERS_LICENSE_NUM "x_drivers_license_num")
(set AuthorizeNetAimData.X_DRIVERS_LICENSE_STATE "x_drivers_license_state")
(set AuthorizeNetAimData.X_DRIVERS_LICENSE_DOB "x_drivers_license_dob")
AuthorizeNetAimData

