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
;; package org.allbinary.business.user
(var UserData {})
(tset package.loaded "org.allbinary.business.user.UserData" UserData)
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
(set UserData.__index UserData)
(set UserData.className "UserData")
(set UserData.javaClassName "org.allbinary.business.user.UserData")
(fn UserData._jinit [self]
  self)
(fn UserData.new [...]
  (var self (setmetatable {} UserData))
  (UserData._jinit self ...)
  self)
(set UserData.MAXLEN 250)
(set UserData.NAME "USER_NAME")
(set UserData.USERNAME "CUSTOMER_USER_NAME")
(set UserData.PASSWORD "CUSTOMER_PASSWORD")
(set UserData.PREFIXNAME "CUSTOMER_PREFIX_NAME")
(set UserData.FIRSTNAME "CUSTOMER_FIRST_NAME")
(set UserData.LASTNAME "CUSTOMER_LAST_NAME")
(set UserData.MIDDLENAME "CUSTOMER_MIDDLE_NAME")
(set UserData.SUFFIXNAME "CUSTOMER_SUFFIX_NAME")
(set UserData.COMPANY "CUSTOMER_COMPANY")
(set UserData.POSITIONATCOMPANY "CUSTOMER_POSITION_AT_COMPANY")
(set UserData.MAINEMAIL "CUSTOMER_MAIN_EMAIL")
(set UserData.SECONDARYEMAIL "CUSTOMER_SECONDARY_EMAIL")
(set UserData.HOMEPHONE "CUSTOMER_HOME_PHONE")
(set UserData.CELLPHONE "CUSTOMER_CELL_PHONE")
(set UserData.WORKPHONE "CUSTOMER_WORK_PHONE")
(set UserData.OTHERCONTACT "CUSTOMER_OTHER_CONTACT")
(set UserData.ELECTRONICDEVICE "CUSTOMER_ELECTRONIC_DEVICE")
(set UserData.FAX "CUSTOMER_FAX")
(set UserData.SECRET "CUSTOMER_SECRET")
(set UserData.PERMISSIONS "CUSTOMER_PERMISSIONS")
(set UserData.CONFIGURATION "CUSTOMER_CONFIGURATION")
UserData

