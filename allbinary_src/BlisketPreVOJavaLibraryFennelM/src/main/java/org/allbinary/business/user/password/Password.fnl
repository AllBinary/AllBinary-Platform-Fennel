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
(set Password.__index Password)
(set Password.className "Password")
(set Password.javaClassName "org.allbinary.business.user.password.Password")
(fn Password._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.password nil)
    (do
      (set self.password nil))))
(fn Password._jinit [self password]
  (Password._init_fields self)
  (set self.password password)
  self)
(fn Password.new [...]
  (var self (setmetatable {} Password))
  (Password._jinit self ...)
  self)
(tset Password "set" (fn [self value]
  (set self.password value)))
(fn Password.get [self]
  self.password)
(fn Password.isValid [self]
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var valid true)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VALIDATION"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Password: ") ((. (require "allbinary_java") "to_string") self.password)) self commonStrings.IS_VALID)))
      (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" self.password 6 UserData.MAXLEN)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VALIDATION"))
            (do
              (self.logUtil:putF "Password is invalid" self commonStrings.IS_VALID)))
          (set valid false)))
      (do
        (values "__jreturn" valid)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VALIDATIONERROR"))
        (do
          (self.logUtil:put "Failed to validate form" "Password" commonStrings.IS_VALID e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn Password.getValidationInfo [self]
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" self.password 6 UserData.MAXLEN)))
    (do
      "Please enter a Password with more than 6 characters.<br />")
    (do
      (var stringUtil (StringUtil.getInstance))
      stringUtil.EMPTY_STRING)))
(fn Password.toVector [self secret]
  (set self.password (: (StringUtil.getInstance) "getNonNull" self.password))
  (var random (: (Random.new) "nextInt" SuperCrypt.KEYMAX))
  (var vector (BasicArrayListD.new))
  (vector:add (tostring random))
  (vector:add secret)
  (vector:add (: (SuperCrypt.new random) "encrypt" self.password))
  vector)
(fn Password.toHashMap [self secret]
  (set self.password (: (StringUtil.getInstance) "getNonNull" self.password))
  (var values_jf (: (StdUtil.getInstance) "createHashMap"))
  (var random (: (Random.new) "nextInt" SuperCrypt.KEYMAX))
  (values_jf:put (. (EntryData.getInstance) "ENCRYPTION") (tostring random))
  (values_jf:put UserData.SECRET secret)
  (values_jf:put UserData.PASSWORD (: (SuperCrypt.new random) "encrypt" self.password))
  values_jf)
Password

