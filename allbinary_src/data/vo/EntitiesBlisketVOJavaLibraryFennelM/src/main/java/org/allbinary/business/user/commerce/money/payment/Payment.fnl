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
;; package org.allbinary.business.user.commerce.money.payment
(var Payment {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.Payment" Payment)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var ServletRequest (java_lazy "javax.servlet.ServletRequest"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var SuperCrypt (java_lazy "org.allbinary.logic.control.crypt.SuperCrypt"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var CreditCardType (java_lazy "org.allbinary.business.user.commerce.money.payment.types.CreditCardType"))
(var PaymentInterface (require "org.allbinary.business.user.commerce.money.payment.PaymentInterface"))
(var PaymentData (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentData"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set Payment.__index Payment)
(set Payment.className "Payment")
(set Payment.javaClassName "org.allbinary.business.user.commerce.money.payment.Payment")
(set Payment.java_implements " PaymentInterface DomNodeInterface ")
(do
  (set Payment.java_interfaces (fn []
      [PaymentInterface DomNodeInterface])))
(fn Payment._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.expiration nil)
    (do
      (set self.expiration nil)))
  (if (= self.encryption nil)
    (do
      (set self.encryption nil)))
  (if (= self.number nil)
    (do
      (set self.number nil)))
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.type nil)
    (do
      (set self.type nil)))
  (if (= self.tenderType nil)
    (do
      (set self.tenderType nil)))
  (if (= self.transactionType nil)
    (do
      (set self.transactionType nil)))
  (if (= self.aba nil)
    (do
      (set self.aba nil)))
  (if (= self.account nil)
    (do
      (set self.account nil)))
  (if (= self.accountType nil)
    (do
      (set self.accountType nil)))
  (if (= self.authorizationCode nil)
    (do
      (set self.authorizationCode nil)))
  (if (= self.checkNumber nil)
    (do
      (set self.checkNumber nil)))
  (if (= self.checkType nil)
    (do
      (set self.checkType nil)))
  (if (= self.driversLicense nil)
    (do
      (set self.driversLicense nil)))
  (if (= self.magneticInkCheckReader nil)
    (do
      (set self.magneticInkCheckReader nil)))
  (set self.isDefault_f false))
(fn Payment._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (Payment._new1 self ...)) (= count 0)
    (do
      (Payment._new0 self ...))
    (do
      (error (.. "No constructor of Payment takes " (.. count " arguments")))
      (values))))
(fn Payment.new [...]
  (var self (setmetatable {} Payment))
  (Payment._jinit self ...)
  self)
(fn Payment._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "HashMap")))
    (do
      (Payment._new1_1 self ...))
    (do
      (Payment._new1_2 self ...))))
(fn Payment._new1_1 [self payment]
  (Payment._init_fields self)
  (set self.name_f (payment:get PaymentData.NAME))
  (set self.type (payment:get PaymentData.TYPE))
  (set self.expiration (payment:get PaymentData.EXPIRATION))
  (set self.encryption (payment:get (. (EntryData.getInstance) "ENCRYPTION")))
  (set self.number (: (SuperCrypt.new ((. (require "allbinary_java") "number_value") self.encryption "intValue")) "decrypt" (payment:get PaymentData.NUMBER)))
  (set self.id (payment:get PaymentData.ID))
  (var def (payment:get (. (EntryData.getInstance) "DEFAULT")))
  (if (and (not (rawequal def nil)) (rawequal (or (or (and (< def (. (EntryData.getInstance) "DEFAULT")) (- 1)) (and (> def (. (EntryData.getInstance) "DEFAULT")) 1)) 0) 0))
    (do
      (set self.isDefault_f true))
    (do
      (set self.isDefault_f false)))
  (set self.tenderType (payment:get PaymentData.TENDERTYPE))
  (set self.transactionType (payment:get PaymentData.TRANSACTIONTYPE))
  (set self.aba (payment:get PaymentData.ABA))
  (set self.account (payment:get PaymentData.ACCOUNT))
  (set self.accountType (payment:get PaymentData.ACCOUNTTYPE))
  (set self.authorizationCode (payment:get PaymentData.AUTHORIZATIONCODE))
  (set self.checkNumber (payment:get PaymentData.CHECKNUMBER))
  (set self.checkType (payment:get PaymentData.CHECKTYPE))
  (set self.driversLicense (payment:get PaymentData.DRIVERSLICENSE))
  (set self.magneticInkCheckReader (payment:get PaymentData.MAGNETICINKCHECKREADER))
  self)
(fn Payment._new1_2 [self request]
  (Payment._init_fields self)
  (set self.name_f (request:getParameter PaymentData.NAME))
  (set self.type (request:getParameter PaymentData.TYPE))
  (set self.expiration (request:getParameter PaymentData.EXPIRATION))
  (set self.number (request:getParameter PaymentData.NUMBER))
  (set self.tenderType (request:getParameter PaymentData.TENDERTYPE))
  (set self.transactionType (request:getParameter PaymentData.TRANSACTIONTYPE))
  (set self.aba (request:getParameter PaymentData.ABA))
  (set self.account (request:getParameter PaymentData.ACCOUNT))
  (set self.accountType (request:getParameter PaymentData.ACCOUNTTYPE))
  (set self.authorizationCode (request:getParameter PaymentData.AUTHORIZATIONCODE))
  (set self.checkNumber (request:getParameter PaymentData.CHECKNUMBER))
  (set self.checkType (request:getParameter PaymentData.CHECKTYPE))
  (set self.driversLicense (request:getParameter PaymentData.DRIVERSLICENSE))
  (set self.magneticInkCheckReader (request:getParameter PaymentData.MAGNETICINKCHECKREADER))
  self)
(fn Payment._new0 [self]
  (Payment._init_fields self)
  self)
(fn Payment.isValid [self]
  (var stringUtil (StringUtil.getInstance))
  (var aFalse false)
  (if (or (rawequal self.name_f nil) (rawequal (or (or (and (< self.name_f stringUtil.EMPTY_STRING) (- 1)) (and (> self.name_f stringUtil.EMPTY_STRING) 1)) 0) 0))
    (do
      aFalse)
    (do
      (if (or (rawequal self.type nil) (rawequal (or (or (and (< self.type stringUtil.EMPTY_STRING) (- 1)) (and (> self.type stringUtil.EMPTY_STRING) 1)) 0) 0))
        (do
          aFalse)
        (do
          (if (or (rawequal self.expiration nil) (rawequal (or (or (and (< self.expiration stringUtil.EMPTY_STRING) (- 1)) (and (> self.expiration stringUtil.EMPTY_STRING) 1)) 0) 0))
            (do
              aFalse)
            (do
              (if (or (rawequal self.number nil) (rawequal (or (or (and (< self.number stringUtil.EMPTY_STRING) (- 1)) (and (> self.number stringUtil.EMPTY_STRING) 1)) 0) 0))
                (do
                  aFalse)
                (do
                  (if (> (length self.number) CreditCardType.MAXLEN)
                    (do
                      aFalse)
                    (do
                      true)))))))))))
(fn Payment.setTenderType [self value]
  (set self.tenderType value))
(fn Payment.setTransactionType [self value]
  (set self.transactionType value))
(fn Payment.setAuthorizationCode [self value]
  (set self.authorizationCode value))
(fn Payment.setCheckType [self value]
  (set self.checkType value))
(fn Payment.setCheckNumber [self value]
  (set self.checkNumber value))
(fn Payment.setDriversLicense [self value]
  (set self.driversLicense value))
(fn Payment.setMagneticInkCheckReader [self value]
  (set self.magneticInkCheckReader value))
(fn Payment.setAba [self value]
  (set self.aba value))
(fn Payment.setAccountType [self value]
  (set self.accountType value))
(fn Payment.setName [self value]
  (set self.name_f value))
(fn Payment.setType [self value]
  (set self.type value))
(fn Payment.setExpiration [self value]
  (set self.expiration value))
(fn Payment.setNumber [self value]
  (set self.number value))
(fn Payment.getId [self]
  self.id)
(fn Payment.getName [self]
  self.name_f)
(fn Payment.getType [self]
  self.type)
(fn Payment.getExpiration [self]
  self.expiration)
(fn Payment.getEncryption [self]
  self.encryption)
(fn Payment.getNumber [self]
  self.number)
(fn Payment.getTenderType [self]
  self.tenderType)
(fn Payment.getTransactionType [self]
  self.transactionType)
(fn Payment.getAba [self]
  self.aba)
(fn Payment.getAccount [self]
  self.account)
(fn Payment.getAccountType [self]
  self.accountType)
(fn Payment.getAuthorizationCode [self]
  self.authorizationCode)
(fn Payment.getCheckNumber [self]
  self.checkNumber)
(fn Payment.getCheckType [self]
  self.checkType)
(fn Payment.getDriversLicense [self]
  self.driversLicense)
(fn Payment.getMagneticInkCheckReader [self]
  self.magneticInkCheckReader)
(fn Payment.getLastFour [self]
  (if (and (> (length self.number) PaymentData.MIN) (<= (length self.number) PaymentData.MAX))
    (do
      (string.sub self.number (+ (- (length self.number) 4) 1)))
    (do
      "Invalid #")))
(fn Payment.isDefault [self]
  self.isDefault_f)
(fn Payment.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put PaymentData.NAME self.name_f)
  (hashMap:put PaymentData.TYPE self.type)
  (hashMap:put PaymentData.EXPIRATION self.expiration)
  (hashMap:put PaymentData.NUMBER (self:getLastFour))
  (hashMap:put PaymentData.TENDERTYPE self.tenderType)
  (hashMap:put PaymentData.TRANSACTIONTYPE self.transactionType)
  (hashMap:put PaymentData.ABA self.aba)
  (hashMap:put PaymentData.ACCOUNT self.account)
  (hashMap:put PaymentData.ACCOUNTTYPE self.accountType)
  (hashMap:put PaymentData.AUTHORIZATIONCODE self.authorizationCode)
  (hashMap:put PaymentData.CHECKNUMBER self.checkNumber)
  (hashMap:put PaymentData.DRIVERSLICENSE self.driversLicense)
  (hashMap:put PaymentData.MAGNETICINKCHECKREADER self.magneticInkCheckReader)
  (if self.isDefault_f
    (do
      (hashMap:put (. (EntryData.getInstance) "DEFAULT") (. (EntryData.getInstance) "DEFAULT")))
    (do
      (hashMap:put (. (EntryData.getInstance) "DEFAULT") (. (StringUtil.getInstance) "EMPTY_STRING"))))
  hashMap)
(fn Payment.toXmlNode [self document]
  (var hashMap (self:toHashMap))
  (var node (ModDomHelper.createNameValueNodes document PaymentData.PAYMENT hashMap))
  node)
(fn Payment.toXmlDoc [self]
  nil)
(fn Payment.view [self]
  nil)
(fn Payment.toValidationInfoDoc [self]
  nil)
(fn Payment.toValidationInfoNode [self document]
  nil)
(fn Payment.validationInfo [self]
  nil)
Payment

