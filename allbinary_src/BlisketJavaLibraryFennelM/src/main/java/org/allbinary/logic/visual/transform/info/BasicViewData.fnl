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
(set BasicViewData.__index BasicViewData)
(set BasicViewData.className "BasicViewData")
(set BasicViewData.javaClassName "org.allbinary.logic.visual.transform.info.BasicViewData")
(fn BasicViewData._init_fields [self]
  (set self.GENERICDIR "generic/")
  (set self.USERDIR (.. ((. (require "allbinary_java") "to_string") self.GENERICDIR) "user/"))
  (set self.ADDRESSDIR (.. ((. (require "allbinary_java") "to_string") self.USERDIR) "address/"))
  (set self.BILLINGADDRESSDIR (.. ((. (require "allbinary_java") "to_string") self.ADDRESSDIR) "billing/"))
  (set self.SHIPPINGADDRESSDIR (.. ((. (require "allbinary_java") "to_string") self.ADDRESSDIR) "shipping/"))
  (set self.COMMERCEDIR (.. ((. (require "allbinary_java") "to_string") self.USERDIR) "commerce/"))
  (set self.INVENTORYDIR (.. ((. (require "allbinary_java") "to_string") self.COMMERCEDIR) "inventory/"))
  (set self.BASKETDIR (.. ((. (require "allbinary_java") "to_string") self.INVENTORYDIR) "basket/"))
  (set self.ITEMDIR (.. ((. (require "allbinary_java") "to_string") self.INVENTORYDIR) "item/"))
  (set self.MONEYDIR (.. ((. (require "allbinary_java") "to_string") self.COMMERCEDIR) "money/"))
  (set self.SHIPPINGDIR (.. ((. (require "allbinary_java") "to_string") self.COMMERCEDIR) "shipping/"))
  (set self.ORDERDIR (.. ((. (require "allbinary_java") "to_string") self.INVENTORYDIR) "order/"))
  (set self.ORDEREMAILDIR (.. ((. (require "allbinary_java") "to_string") self.ORDERDIR) "email/"))
  (set self.ORDERHISTORYDIR (.. ((. (require "allbinary_java") "to_string") self.ORDERDIR) "history/"))
  (set self.ORDERREVIEWDIR (.. ((. (require "allbinary_java") "to_string") self.ORDERDIR) "review/"))
  (set self.PAYMENTDIR (.. ((. (require "allbinary_java") "to_string") self.MONEYDIR) "payment/"))
  (set self.GENERATIONDIR (.. ((. (require "allbinary_java") "to_string") self.GENERICDIR) "generation/"))
  (set self.PRODUCTSDIR (.. ((. (require "allbinary_java") "to_string") self.GENERICDIR) "products/"))
  (set self.IGNOREXMLXSL (.. ((. (require "allbinary_java") "to_string") self.GENERICDIR) "ignoreXmlView.xsl"))
  (set self.REVIEWORDERVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.ORDERREVIEWDIR) "reviewOrderView.xsl"))
  (set self.ORDERVIEWXSL self.REVIEWORDERVIEWXSL)
  (set self.INVENTORYXSL (.. ((. (require "allbinary_java") "to_string") self.INVENTORYDIR) "inventory.xsl"))
  (set self.BASKETXSL (.. ((. (require "allbinary_java") "to_string") self.BASKETDIR) "basket.xsl"))
  (set self.CHECKOUTBASKETXSL (.. ((. (require "allbinary_java") "to_string") self.BASKETDIR) "staticBasket.xsl"))
  (set self.MINIBASKETXSL (.. ((. (require "allbinary_java") "to_string") self.BASKETDIR) "miniBasket.xsl"))
  (set self.BILLINGADDRESSCHANGEFORMXSL (.. ((. (require "allbinary_java") "to_string") self.BILLINGADDRESSDIR) "billingAddressChangeForm.xsl"))
  (set self.BILLINGADDRESSINPUTFORMXSL (.. ((. (require "allbinary_java") "to_string") self.BILLINGADDRESSDIR) "billingAddressInputForm.xsl"))
  (set self.BILLINGADDRESSVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.BILLINGADDRESSDIR) "billingAddressView.xsl"))
  (set self.SHIPPINGADDRESSCHANGEFORMXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGADDRESSDIR) "shippingAddressChangeForm.xsl"))
  (set self.SHIPPINGADDRESSINPUTFORMXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGADDRESSDIR) "shippingAddressInputForm.xsl"))
  (set self.SHIPPINGADDRESSVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGADDRESSDIR) "shippingAddressView.xsl"))
  (set self.NEWTAXADDRESSXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGADDRESSDIR) "newTaxAddressView.xsl"))
  (set self.EDITTAXADDRESSXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGADDRESSDIR) "editTaxAddressView.xsl"))
  (set self.SHIPPINGMETHODSXSL (.. ((. (require "allbinary_java") "to_string") self.SHIPPINGDIR) "shippingMethods.xsl"))
  (set self.ORDERCUSTOMEREMAILVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.ORDEREMAILDIR) "orderCustomerEmailView.xsl"))
  (set self.ORDERMANAGEREMAILVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.ORDEREMAILDIR) "orderManagerEmailView.xsl"))
  (set self.EDITCUSTOMERXSL (.. ((. (require "allbinary_java") "to_string") self.USERDIR) "editCustomerInputForm.xsl"))
  (set self.ORDERHISTORYXSL (.. ((. (require "allbinary_java") "to_string") self.ORDERHISTORYDIR) "orderHistory.xsl"))
  (set self.PAYMENTVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.PAYMENTDIR) "paymentView.xsl"))
  (set self.SUMMARYXSL (.. ((. (require "allbinary_java") "to_string") self.ITEMDIR) "summary/summary.xsl"))
  (set self.PAYMENTGATEWAYOPTIONSXSL (.. ((. (require "allbinary_java") "to_string") self.PAYMENTDIR) "paymentGatewayOptions.xsl"))
  (set self.MAKEPAYMENTVIEWXSL (.. ((. (require "allbinary_java") "to_string") self.PAYMENTDIR) (.. "invoice/" "makePayment.xsl"))))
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

