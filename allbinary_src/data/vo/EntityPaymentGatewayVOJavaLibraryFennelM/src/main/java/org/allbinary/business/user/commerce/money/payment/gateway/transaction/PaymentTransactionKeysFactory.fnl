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
;; package org.allbinary.business.user.commerce.money.payment.gateway.transaction
(var PaymentTransactionKeysFactory {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory" PaymentTransactionKeysFactory)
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
(var PaymentTransactionKeys (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeys"))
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
(set PaymentTransactionKeysFactory.__index PaymentTransactionKeysFactory)
(set PaymentTransactionKeysFactory.className "PaymentTransactionKeysFactory")
(set PaymentTransactionKeysFactory.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory")
(fn PaymentTransactionKeysFactory._init_fields [self]
  (set self.TRXTYPE (PaymentTransactionKeys.new "TRXTYPE"))
  (set self.TENDER (PaymentTransactionKeys.new "TENDER"))
  (set self.ACCT (PaymentTransactionKeys.new "ACCT"))
  (set self.EXPDATE (PaymentTransactionKeys.new "EXPDATE"))
  (set self.AMT (PaymentTransactionKeys.new "AMT"))
  (set self.AUTHCODE (PaymentTransactionKeys.new "AUTHCODE"))
  (set self.MICR (PaymentTransactionKeys.new "MICR"))
  (set self.CHECKNUM (PaymentTransactionKeys.new "CHECKNUM"))
  (set self.NAME (PaymentTransactionKeys.new "NAME"))
  (set self.STREET (PaymentTransactionKeys.new "STREET"))
  (set self.CITY (PaymentTransactionKeys.new "CITY"))
  (set self.STATE (PaymentTransactionKeys.new "STATE"))
  (set self.ZIP (PaymentTransactionKeys.new "ZIP"))
  (set self.DL (PaymentTransactionKeys.new "DL"))
  (set self.EMAIL (PaymentTransactionKeys.new "EMAIL"))
  (set self.COMMENT1 (PaymentTransactionKeys.new "COMMENT1"))
  (set self.COMMENT2 (PaymentTransactionKeys.new "COMMENT2"))
  (set self.ORIGID (PaymentTransactionKeys.new "ORIGID"))
  (set self.PONUM (PaymentTransactionKeys.new "PONUM"))
  (set self.DESC (PaymentTransactionKeys.new "PaymentTransactionDESC"))
  (set self.DESC1TO4 (PaymentTransactionKeys.new "DESC1TO4"))
  (set self.INVNUM (PaymentTransactionKeys.new "INVNUM"))
  (set self.SHIPTOZIP (PaymentTransactionKeys.new "SHIPTOZIP"))
  (set self.SWIPE (PaymentTransactionKeys.new "SWIPE"))
  (set self.TAXAMT (PaymentTransactionKeys.new "TAXAMT"))
  (set self.COMMCARD (PaymentTransactionKeys.new "COMMCARD"))
  (set self.DUTYAMT (PaymentTransactionKeys.new "DUTYAMT"))
  (set self.FRIEGHTAMT (PaymentTransactionKeys.new "FRIEGHTAMT"))
  (set self.ORDERDATE (PaymentTransactionKeys.new "ORDERDATE"))
  (set self.TAXEXEMPT (PaymentTransactionKeys.new "TAXEXEMPT"))
  (set self.COUNTRYCODE (PaymentTransactionKeys.new "COUNTRYCODE"))
  (set self.CUSTCODE (PaymentTransactionKeys.new "CUSTCODE"))
  (set self.CVV2 (PaymentTransactionKeys.new "CVV2"))
  (set self.ABA (PaymentTransactionKeys.new "ABA"))
  (set self.ACCTTYPE (PaymentTransactionKeys.new "ACCTTYPE"))
  (set self.DISCOUNT (PaymentTransactionKeys.new "DISCOUNT"))
  (set self.FIRSTNAME (PaymentTransactionKeys.new "FIRSTNAME"))
  (set self.LASTNAME (PaymentTransactionKeys.new "LASNAME"))
  (set self.SHIPFROMZIP (PaymentTransactionKeys.new "SHIPFROMZIP"))
  (set self.PRENOTE (PaymentTransactionKeys.new "PRENOTE"))
  (set self.CHKTYPE (PaymentTransactionKeys.new "CHKTYPE"))
  (set self.DOB (PaymentTransactionKeys.new "DOB"))
  (set self.PHONENUM (PaymentTransactionKeys.new "PHONENUM"))
  (set self.SS (PaymentTransactionKeys.new "SS"))
  (set self.COMPANYNAME (PaymentTransactionKeys.new "COMPANYNAME"))
  (set self.COUNTRY (PaymentTransactionKeys.new "COUNTRY"))
  (set self.FREIGHTAMT (PaymentTransactionKeys.new "FREIGHTAMT"))
  (set self.SHIPTOCITY (PaymentTransactionKeys.new "SHIPTOCITY"))
  (set self.SHIPTOFIRSTNAME (PaymentTransactionKeys.new "SHIPTOFIRSTNAME"))
  (set self.SHIPTOLASTNAME (PaymentTransactionKeys.new "SHIPTOLASTNAME"))
  (set self.SHIPTOSTATE (PaymentTransactionKeys.new "SHIPTOSTATE"))
  (set self.SHIPTOSTREET (PaymentTransactionKeys.new "SHIPTOSTREET"))
  (set self.SPECIAL1 (PaymentTransactionKeys.new "SPECIAL1"))
  (set self.SPECIAL2 (PaymentTransactionKeys.new "SPECIAL2"))
  (set self.SPECIAL3 (PaymentTransactionKeys.new "SPECIAL3"))
  (set self.PARTNER (PaymentTransactionKeys.new "PARTNER"))
  (set self.VENDOR (PaymentTransactionKeys.new "VENDOR"))
  (set self.USER (PaymentTransactionKeys.new "USER"))
  (set self.PWD (PaymentTransactionKeys.new "PWD"))
  (set self.CHKNUM (PaymentTransactionKeys.new "CHKNUM"))
  (set self.AVSADDR (PaymentTransactionKeys.new "AVSADDR"))
  (set self.AVSZIP (PaymentTransactionKeys.new "AVSZIP"))
  (set self.PNREF (PaymentTransactionKeys.new "PNREF"))
  (set self.RESPMSG (PaymentTransactionKeys.new "RESPMSG"))
  (set self.RESULT (PaymentTransactionKeys.new "RESULT"))
  (set self.ORIGRESULT (PaymentTransactionKeys.new "ORIGRESULT"))
  (set self.STATUS (PaymentTransactionKeys.new "STATUS"))
  (set self.FRAUDCODE (PaymentTransactionKeys.new "FRAUDCODE"))
  (set self.FRAUDMSG (PaymentTransactionKeys.new "FRAUDMSG"))
  (set self.ERRCODE (PaymentTransactionKeys.new "ERRCODE"))
  (set self.SCORE (PaymentTransactionKeys.new "SCORE"))
  (set self.REASON1 (PaymentTransactionKeys.new "REASON1"))
  (set self.REASON2 (PaymentTransactionKeys.new "REASON2"))
  (set self.REASON3 (PaymentTransactionKeys.new "REASON3"))
  (set self.EXCEPTION1 (PaymentTransactionKeys.new "EXCEPTION1"))
  (set self.EXCEPTION2 (PaymentTransactionKeys.new "EXCEPTION2"))
  (set self.EXCEPTION3 (PaymentTransactionKeys.new "EXCEPTION3"))
  (set self.EXCEPTION4 (PaymentTransactionKeys.new "EXCEPTION4"))
  (set self.EXCEPTION5 (PaymentTransactionKeys.new "EXCEPTION5"))
  (set self.EXCEPTION6 (PaymentTransactionKeys.new "EXCEPTION6"))
  (set self.EXCEPTION7 (PaymentTransactionKeys.new "EXCEPTION7")))
(fn PaymentTransactionKeysFactory._jinit [self]
  (PaymentTransactionKeysFactory._init_fields self)
  self)
(fn PaymentTransactionKeysFactory.new []
  (PaymentTransactionKeysFactory._jinit (setmetatable {} PaymentTransactionKeysFactory)))
(fn PaymentTransactionKeysFactory.getInstance []
  PaymentTransactionKeysFactory.instance_f)
(set PaymentTransactionKeysFactory.instance_f (PaymentTransactionKeysFactory.new))
PaymentTransactionKeysFactory

