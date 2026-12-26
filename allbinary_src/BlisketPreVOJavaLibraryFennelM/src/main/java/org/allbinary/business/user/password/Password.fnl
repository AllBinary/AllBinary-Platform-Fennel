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
;; package org.allbinary.business.user.password
(var Password {})
(tset package.loaded "org.allbinary.business.user.password.Password" Password)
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
(var Random (java_lazy "java.util.Random"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SuperCrypt (java_lazy "org.allbinary.logic.control.crypt.SuperCrypt"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set Password.__index Password)
(set Password.className "Password")
(set Password.javaClassName "org.allbinary.business.user.password.Password")
(fn Password._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.password_pPassword nil)
    (do
      (set self.password_pPassword nil))))
(fn Password._jinit [self password]
  (Password._init_fields self)
  (set self.password_pPassword password)
  self)
(fn Password.new [...]
  (var self (setmetatable {} Password))
  (Password._jinit self ...)
  self)
(tset Password "set" (fn [self value]
  (set self.password_pPassword value)))
(fn Password.get [self]
  self.password_pPassword)
(fn Password.isValid [self]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var valid true)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VALIDATION"))
        (do
          (self.logUtil:putF (.. "Password: " ((. (require "allbinary_java") "to_string") self.password_pPassword)) self commonStrings.IS_VALID)))
      (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" self.password_pPassword 6 UserData.MAXLEN)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VALIDATION"))
            (do
              (self.logUtil:putF "Password is invalid" self commonStrings.IS_VALID)))
          (set valid false)))
      (do
        (values "__jreturn" valid)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VALIDATIONERROR"))
            (do
              (self.logUtil:put "Failed to validate form" "Password" commonStrings.IS_VALID e)))
          (set jf_ret_20 true) (set jf_val_20 false)))))
  (if jf_ret_20 jf_val_20
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn Password.getValidationInfo [self]
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" self.password_pPassword 6 UserData.MAXLEN)))
    (do
      "Please enter a Password with more than 6 characters.<br />")
    (do
      (var stringUtil (StringUtil.getInstance))
      stringUtil.EMPTY_STRING)))
(fn Password.toVector [self secret]
  (set self.password_pPassword (: (StringUtil.getInstance) "getNonNull" self.password_pPassword))
  (var random (: (Random.new) "nextInt" SuperCrypt.KEYMAX))
  (var vector (BasicArrayListD.new))
  (vector:add ((. (require "allbinary_java") "to_string") random))
  (vector:add secret)
  (vector:add (: (SuperCrypt.new random) "encrypt" self.password_pPassword))
  vector)
(fn Password.toHashMap [self secret]
  (set self.password_pPassword (: (StringUtil.getInstance) "getNonNull" self.password_pPassword))
  (var values_jf (: (StdUtil.getInstance) "createHashMap"))
  (var random (: (Random.new) "nextInt" SuperCrypt.KEYMAX))
  (values_jf:put (. (EntryData.getInstance) "ENCRYPTION") ((. (require "allbinary_java") "to_string") random))
  (values_jf:put UserData.SECRET secret)
  (values_jf:put UserData.PASSWORD (: (SuperCrypt.new random) "encrypt" self.password_pPassword))
  values_jf)
Password

