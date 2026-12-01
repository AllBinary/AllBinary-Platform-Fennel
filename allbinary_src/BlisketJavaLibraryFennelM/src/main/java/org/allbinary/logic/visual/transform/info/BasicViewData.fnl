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
;; package org.allbinary.logic.visual.transform.info
(var BasicViewData {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.BasicViewData" BasicViewData)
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
(set BasicViewData.__index BasicViewData)
(set BasicViewData.className "BasicViewData")
(set BasicViewData.javaClassName "org.allbinary.logic.visual.transform.info.BasicViewData")
(fn BasicViewData._init_fields [self]
  (set self.GENERICDIR "generic/")
  (set self.USERDIR (.. ((. (require "allbinary_java") "to_string") self.GENERICDIR) ((. (require "allbinary_java") "to_string") "user/")))
  (set self.ADDRESSDIR (.. ((. (require "allbinary_java") "to_string") self.USERDIR) ((. (require "allbinary_java") "to_string") "address/")))
  (set self.BILLINGADDRESSDIR (.. ((. (require "allbinary_java") "to_string") self.ADDRESSDIR) ((. (require "allbinary_java") "to_string") "billing/")))
  (set self.SHIPPINGADDRESSDIR (.. ((. (require "allbinary_java") "to_string") self.ADDRESSDIR) ((. (require "allbinary_java") "to_string") "shipping/")))
  (set self.COMMERCEDIR (.. ((. (require "allbinary_java") "to_string") self.USERDIR) ((. (require "allbinary_java") "to_string") "commerce/")))
  (set self.INVENTORYDIR (.. ((. (require "allbinary_java") "to_string") self.COMMERCEDIR) ((. (require "allbinary_java") "to_string") "inventory/")))
  (set self.BASKETDIR (.. ((. (require "allbinary_java") "to_string") self.INVENTORYDIR) ((. (require "allbinary_java") "to_string") "basket/")))
  (set self.ITEMDIR (.. ((. (require "allbinary_java") "to_string") self.INVENTORYDIR) ((. (require "allbinary_java") "to_string") "item/")))
  (set self.MONEYDIR (.. ((. (require "allbinary_java") "to_string") self.COMMERCEDIR) ((. (require "allbinary_java") "to_string") "money/")))
  (set self.SHIPPINGDIR (.. ((. (require "allbinary_java") "to_string") self.COMMERCEDIR) ((. (require "allbinary_java") "to_string") "shipping/")))
  (set self.ORDERDIR (.. ((. (require "allbinary_java") "to_string") self.INVENTORYDIR) ((. (require "allbinary_java") "to_string") "order/")))
  (set self.ORDEREMAILDIR (.. ((. (require "allbinary_java") "to_string") self.ORDERDIR) ((. (require "allbinary_java") "to_string") "email/")))
  (set self.ORDERHISTORYDIR (.. ((. (require "allbinary_java") "to_string") self.ORDERDIR) ((. (require "allbinary_java") "to_string") "history/")))
  (set self.ORDERREVIEWDIR (.. ((. (require "allbinary_java") "to_string") self.ORDERDIR) ((. (require "allbinary_java") "to_string") "review/")))
  (set self.PAYMENTDIR (.. ((. (require "allbinary_java") "to_string") self.MONEYDIR) ((. (require "allbinary_java") "to_string") "payment/")))
  (set self.GENERATIONDIR (.. ((. (require "allbinary_java") "to_string") self.GENERICDIR) ((. (require "allbinary_java") "to_string") "generation/")))
  (set self.PRODUCTSDIR (.. ((. (require "allbinary_java") "to_string") self.GENERICDIR) ((. (require "allbinary_java") "to_string") "products/")))
  (set self.IGNOREXMLXSL (.. ((. (require "allbinary_java") "to_string") self.GENERICDIR) ((. (require "allbinary_java") "to_string") "ignoreXmlView.xsl")))
  (set self.REVIEWORDERVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.ORDERREVIEWDIR) ((. (require "allbinary_java") "to_string") "reviewOrderView.xsl")))
  (set self.ORDERVIEWXSL self.REVIEWORDERVIEWXSL)
  (set self.INVENTORYXSL (.. ((. (require "allbinary_java") "to_string") self.INVENTORYDIR) ((. (require "allbinary_java") "to_string") "inventory.xsl")))
  (set self.BASKETXSL (.. ((. (require "allbinary_java") "to_string") self.BASKETDIR) ((. (require "allbinary_java") "to_string") "basket.xsl")))
  (set self.CHECKOUTBASKETXSL (.. ((. (require "allbinary_java") "to_string") self.BASKETDIR) ((. (require "allbinary_java") "to_string") "staticBasket.xsl")))
  (set self.MINIBASKETXSL (.. ((. (require "allbinary_java") "to_string") self.BASKETDIR) ((. (require "allbinary_java") "to_string") "miniBasket.xsl")))
  (set self.BILLINGADDRESSCHANGEFORMXSL (.. ((. (require "allbinary_java") "to_string") self.BILLINGADDRESSDIR) ((. (require "allbinary_java") "to_string") "billingAddressChangeForm.xsl")))
  (set self.BILLINGADDRESSINPUTFORMXSL (.. ((. (require "allbinary_java") "to_string") self.BILLINGADDRESSDIR) ((. (require "allbinary_java") "to_string") "billingAddressInputForm.xsl")))
  (set self.BILLINGADDRESSVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.BILLINGADDRESSDIR) ((. (require "allbinary_java") "to_string") "billingAddressView.xsl")))
  (set self.SHIPPINGADDRESSCHANGEFORMXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGADDRESSDIR) ((. (require "allbinary_java") "to_string") "shippingAddressChangeForm.xsl")))
  (set self.SHIPPINGADDRESSINPUTFORMXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGADDRESSDIR) ((. (require "allbinary_java") "to_string") "shippingAddressInputForm.xsl")))
  (set self.SHIPPINGADDRESSVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGADDRESSDIR) ((. (require "allbinary_java") "to_string") "shippingAddressView.xsl")))
  (set self.NEWTAXADDRESSXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGADDRESSDIR) ((. (require "allbinary_java") "to_string") "newTaxAddressView.xsl")))
  (set self.EDITTAXADDRESSXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGADDRESSDIR) ((. (require "allbinary_java") "to_string") "editTaxAddressView.xsl")))
  (set self.SHIPPINGMETHODSXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGDIR) ((. (require "allbinary_java") "to_string") "shippingMethods.xsl")))
  (set self.ORDERCUSTOMEREMAILVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.ORDEREMAILDIR) ((. (require "allbinary_java") "to_string") "orderCustomerEmailView.xsl")))
  (set self.ORDERMANAGEREMAILVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.ORDEREMAILDIR) ((. (require "allbinary_java") "to_string") "orderManagerEmailView.xsl")))
  (set self.EDITCUSTOMERXSL (.. ((. (require "allbinary_java") "to_string") self.USERDIR) ((. (require "allbinary_java") "to_string") "editCustomerInputForm.xsl")))
  (set self.ORDERHISTORYXSL (.. ((. (require "allbinary_java") "to_string") self.ORDERHISTORYDIR) ((. (require "allbinary_java") "to_string") "orderHistory.xsl")))
  (set self.PAYMENTVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.PAYMENTDIR) ((. (require "allbinary_java") "to_string") "paymentView.xsl")))
  (set self.SUMMARYXSL (.. ((. (require "allbinary_java") "to_string") self.ITEMDIR) ((. (require "allbinary_java") "to_string") "summary/summary.xsl")))
  (set self.PAYMENTGATEWAYOPTIONSXSL (.. ((. (require "allbinary_java") "to_string") self.PAYMENTDIR) ((. (require "allbinary_java") "to_string") "paymentGatewayOptions.xsl")))
  (set self.MAKEPAYMENTVIEWXSL (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") self.PAYMENTDIR) ((. (require "allbinary_java") "to_string") "invoice/"))) ((. (require "allbinary_java") "to_string") "makePayment.xsl"))))
(fn BasicViewData.getInstance []
  BasicViewData.instance_f)
(fn BasicViewData._jinit [self]
  (BasicViewData._init_fields self)
  self)
(fn BasicViewData.new [...]
  (var self (setmetatable {} BasicViewData))
  (BasicViewData._jinit self ...)
  self)
(set BasicViewData.instance_f (BasicViewData.new))
BasicViewData

