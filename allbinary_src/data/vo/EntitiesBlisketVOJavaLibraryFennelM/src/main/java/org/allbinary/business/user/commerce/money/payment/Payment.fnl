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
(set Payment.__index Payment)
(set Payment.className "Payment")
(set Payment.javaClassName "org.allbinary.business.user.commerce.money.payment.Payment")
(set Payment.java_implements " PaymentInterface DomNodeInterface ")
(do
  (set Payment.java_interfaces (fn []
      [PaymentInterface DomNodeInterface])))
(fn Payment._init_fields [self]
  (if (= self.name_f_pPayment nil)
    (do
      (set self.name_f_pPayment nil)))
  (if (= self.expiration_pPayment nil)
    (do
      (set self.expiration_pPayment nil)))
  (if (= self.encryption_pPayment nil)
    (do
      (set self.encryption_pPayment nil)))
  (if (= self.number_pPayment nil)
    (do
      (set self.number_pPayment nil)))
  (if (= self.id_pPayment nil)
    (do
      (set self.id_pPayment nil)))
  (if (= self.type_pPayment nil)
    (do
      (set self.type_pPayment nil)))
  (if (= self.tenderType_pPayment nil)
    (do
      (set self.tenderType_pPayment nil)))
  (if (= self.transactionType_pPayment nil)
    (do
      (set self.transactionType_pPayment nil)))
  (if (= self.aba_pPayment nil)
    (do
      (set self.aba_pPayment nil)))
  (if (= self.account_pPayment nil)
    (do
      (set self.account_pPayment nil)))
  (if (= self.accountType_pPayment nil)
    (do
      (set self.accountType_pPayment nil)))
  (if (= self.authorizationCode_pPayment nil)
    (do
      (set self.authorizationCode_pPayment nil)))
  (if (= self.checkNumber_pPayment nil)
    (do
      (set self.checkNumber_pPayment nil)))
  (if (= self.checkType_pPayment nil)
    (do
      (set self.checkType_pPayment nil)))
  (if (= self.driversLicense_pPayment nil)
    (do
      (set self.driversLicense_pPayment nil)))
  (if (= self.magneticInkCheckReader_pPayment nil)
    (do
      (set self.magneticInkCheckReader_pPayment nil)))
  (set self.isDefault_f_pPayment false))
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
  (set self.name_f_pPayment (payment:get PaymentData.NAME))
  (set self.type_pPayment (payment:get PaymentData.TYPE))
  (set self.expiration_pPayment (payment:get PaymentData.EXPIRATION))
  (set self.encryption_pPayment (payment:get (. (EntryData.getInstance) "ENCRYPTION")))
  (set self.number_pPayment (: (SuperCrypt.new ((. (require "allbinary_java") "number_value") self.encryption_pPayment "intValue")) "decrypt" (payment:get PaymentData.NUMBER)))
  (set self.id_pPayment (payment:get PaymentData.ID))
  (var def (payment:get (. (EntryData.getInstance) "DEFAULT")))
  (if (and (not (rawequal def nil)) (rawequal (or (or (and (< def (. (EntryData.getInstance) "DEFAULT")) (- 1)) (and (> def (. (EntryData.getInstance) "DEFAULT")) 1)) 0) 0))
    (do
      (set self.isDefault_f_pPayment true))
    (do
      (set self.isDefault_f_pPayment false)))
  (set self.tenderType_pPayment (payment:get PaymentData.TENDERTYPE))
  (set self.transactionType_pPayment (payment:get PaymentData.TRANSACTIONTYPE))
  (set self.aba_pPayment (payment:get PaymentData.ABA))
  (set self.account_pPayment (payment:get PaymentData.ACCOUNT))
  (set self.accountType_pPayment (payment:get PaymentData.ACCOUNTTYPE))
  (set self.authorizationCode_pPayment (payment:get PaymentData.AUTHORIZATIONCODE))
  (set self.checkNumber_pPayment (payment:get PaymentData.CHECKNUMBER))
  (set self.checkType_pPayment (payment:get PaymentData.CHECKTYPE))
  (set self.driversLicense_pPayment (payment:get PaymentData.DRIVERSLICENSE))
  (set self.magneticInkCheckReader_pPayment (payment:get PaymentData.MAGNETICINKCHECKREADER))
  self)
(fn Payment._new1_2 [self request]
  (Payment._init_fields self)
  (set self.name_f_pPayment (request:getParameter PaymentData.NAME))
  (set self.type_pPayment (request:getParameter PaymentData.TYPE))
  (set self.expiration_pPayment (request:getParameter PaymentData.EXPIRATION))
  (set self.number_pPayment (request:getParameter PaymentData.NUMBER))
  (set self.tenderType_pPayment (request:getParameter PaymentData.TENDERTYPE))
  (set self.transactionType_pPayment (request:getParameter PaymentData.TRANSACTIONTYPE))
  (set self.aba_pPayment (request:getParameter PaymentData.ABA))
  (set self.account_pPayment (request:getParameter PaymentData.ACCOUNT))
  (set self.accountType_pPayment (request:getParameter PaymentData.ACCOUNTTYPE))
  (set self.authorizationCode_pPayment (request:getParameter PaymentData.AUTHORIZATIONCODE))
  (set self.checkNumber_pPayment (request:getParameter PaymentData.CHECKNUMBER))
  (set self.checkType_pPayment (request:getParameter PaymentData.CHECKTYPE))
  (set self.driversLicense_pPayment (request:getParameter PaymentData.DRIVERSLICENSE))
  (set self.magneticInkCheckReader_pPayment (request:getParameter PaymentData.MAGNETICINKCHECKREADER))
  self)
(fn Payment._new0 [self]
  (Payment._init_fields self)
  self)
(fn Payment.isValid [self]
  (var stringUtil (StringUtil.getInstance))
  (var aFalse false)
  (if (or (rawequal self.name_f_pPayment nil) (rawequal (or (or (and (< self.name_f_pPayment stringUtil.EMPTY_STRING) (- 1)) (and (> self.name_f_pPayment stringUtil.EMPTY_STRING) 1)) 0) 0))
    (do
      aFalse)
    (do
      (if (or (rawequal self.type_pPayment nil) (rawequal (or (or (and (< self.type_pPayment stringUtil.EMPTY_STRING) (- 1)) (and (> self.type_pPayment stringUtil.EMPTY_STRING) 1)) 0) 0))
        (do
          aFalse)
        (do
          (if (or (rawequal self.expiration_pPayment nil) (rawequal (or (or (and (< self.expiration_pPayment stringUtil.EMPTY_STRING) (- 1)) (and (> self.expiration_pPayment stringUtil.EMPTY_STRING) 1)) 0) 0))
            (do
              aFalse)
            (do
              (if (or (rawequal self.number_pPayment nil) (rawequal (or (or (and (< self.number_pPayment stringUtil.EMPTY_STRING) (- 1)) (and (> self.number_pPayment stringUtil.EMPTY_STRING) 1)) 0) 0))
                (do
                  aFalse)
                (do
                  (if (> (length self.number_pPayment) CreditCardType.MAXLEN)
                    (do
                      aFalse)
                    (do
                      true)))))))))))
(fn Payment.setTenderType [self value]
  (set self.tenderType_pPayment value))
(fn Payment.setTransactionType [self value]
  (set self.transactionType_pPayment value))
(fn Payment.setAuthorizationCode [self value]
  (set self.authorizationCode_pPayment value))
(fn Payment.setCheckType [self value]
  (set self.checkType_pPayment value))
(fn Payment.setCheckNumber [self value]
  (set self.checkNumber_pPayment value))
(fn Payment.setDriversLicense [self value]
  (set self.driversLicense_pPayment value))
(fn Payment.setMagneticInkCheckReader [self value]
  (set self.magneticInkCheckReader_pPayment value))
(fn Payment.setAba [self value]
  (set self.aba_pPayment value))
(fn Payment.setAccountType [self value]
  (set self.accountType_pPayment value))
(fn Payment.setName [self value]
  (set self.name_f_pPayment value))
(fn Payment.setType [self value]
  (set self.type_pPayment value))
(fn Payment.setExpiration [self value]
  (set self.expiration_pPayment value))
(fn Payment.setNumber [self value]
  (set self.number_pPayment value))
(fn Payment.getId [self]
  self.id_pPayment)
(fn Payment.getName [self]
  self.name_f_pPayment)
(fn Payment.getType [self]
  self.type_pPayment)
(fn Payment.getExpiration [self]
  self.expiration_pPayment)
(fn Payment.getEncryption [self]
  self.encryption_pPayment)
(fn Payment.getNumber [self]
  self.number_pPayment)
(fn Payment.getTenderType [self]
  self.tenderType_pPayment)
(fn Payment.getTransactionType [self]
  self.transactionType_pPayment)
(fn Payment.getAba [self]
  self.aba_pPayment)
(fn Payment.getAccount [self]
  self.account_pPayment)
(fn Payment.getAccountType [self]
  self.accountType_pPayment)
(fn Payment.getAuthorizationCode [self]
  self.authorizationCode_pPayment)
(fn Payment.getCheckNumber [self]
  self.checkNumber_pPayment)
(fn Payment.getCheckType [self]
  self.checkType_pPayment)
(fn Payment.getDriversLicense [self]
  self.driversLicense_pPayment)
(fn Payment.getMagneticInkCheckReader [self]
  self.magneticInkCheckReader_pPayment)
(fn Payment.getLastFour [self]
  (if (and (> (length self.number_pPayment) PaymentData.MIN) (<= (length self.number_pPayment) PaymentData.MAX))
    (do
      (string.sub self.number_pPayment (+ (- (length self.number_pPayment) 4) 1)))
    (do
      "Invalid #")))
(fn Payment.isDefault [self]
  self.isDefault_f_pPayment)
(fn Payment.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put PaymentData.NAME self.name_f_pPayment)
  (hashMap:put PaymentData.TYPE self.type_pPayment)
  (hashMap:put PaymentData.EXPIRATION self.expiration_pPayment)
  (hashMap:put PaymentData.NUMBER (self:getLastFour))
  (hashMap:put PaymentData.TENDERTYPE self.tenderType_pPayment)
  (hashMap:put PaymentData.TRANSACTIONTYPE self.transactionType_pPayment)
  (hashMap:put PaymentData.ABA self.aba_pPayment)
  (hashMap:put PaymentData.ACCOUNT self.account_pPayment)
  (hashMap:put PaymentData.ACCOUNTTYPE self.accountType_pPayment)
  (hashMap:put PaymentData.AUTHORIZATIONCODE self.authorizationCode_pPayment)
  (hashMap:put PaymentData.CHECKNUMBER self.checkNumber_pPayment)
  (hashMap:put PaymentData.DRIVERSLICENSE self.driversLicense_pPayment)
  (hashMap:put PaymentData.MAGNETICINKCHECKREADER self.magneticInkCheckReader_pPayment)
  (if self.isDefault_f_pPayment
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

