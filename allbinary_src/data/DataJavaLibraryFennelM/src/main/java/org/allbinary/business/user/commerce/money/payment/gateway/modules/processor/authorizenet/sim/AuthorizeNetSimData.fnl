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
;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim
(var AuthorizeNetSimData {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim.AuthorizeNetSimData" AuthorizeNetSimData)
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
(set AuthorizeNetSimData.__index AuthorizeNetSimData)
(set AuthorizeNetSimData.className "AuthorizeNetSimData")
(set AuthorizeNetSimData.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim.AuthorizeNetSimData")
(fn AuthorizeNetSimData._jinit [self]
  self)
(fn AuthorizeNetSimData.new [...]
  (var self (setmetatable {} AuthorizeNetSimData))
  (AuthorizeNetSimData._jinit self ...)
  self)
(set AuthorizeNetSimData.X_FP_HASH "x_fp_hash")
(set AuthorizeNetSimData.X_FP_SEQUENCE "x_fp_sequence")
(set AuthorizeNetSimData.X_FP_TIMESTAMP "x_fp_timestamp")
(set AuthorizeNetSimData.X_SHOW_FORM "x_show_form")
(set AuthorizeNetSimData.X_HEADER_HTML_PAYMENT_FORM "x_header_html_payment_form")
(set AuthorizeNetSimData.X_FOOTER_HTML_PAYMENT_FORM "x_footer_html_payment_form")
(set AuthorizeNetSimData.X_HEADER_HTML_RECEIPT "x_header_html_receipt")
(set AuthorizeNetSimData.X_FOOTER_HTML_RECEIPT "x_footer_html_receipt")
(set AuthorizeNetSimData.X_RECEIPT_LINK_TEXT "x_receipt_link_text")
(set AuthorizeNetSimData.X_RECEIPT_LINK_URL "x_receipt_link_url")
(set AuthorizeNetSimData.X_LOGO_URL "x_logo_url")
(set AuthorizeNetSimData.X_BACKGROUND_URL "x_background_url")
(set AuthorizeNetSimData.X_COLOR_BACKGROUND "x_color_background")
(set AuthorizeNetSimData.X_COLOR_LINK "x_color_link")
(set AuthorizeNetSimData.X_COLOR_TEXT "x_color_text")
(set AuthorizeNetSimData.X_RELAY_URL "x_relay_url")
AuthorizeNetSimData

