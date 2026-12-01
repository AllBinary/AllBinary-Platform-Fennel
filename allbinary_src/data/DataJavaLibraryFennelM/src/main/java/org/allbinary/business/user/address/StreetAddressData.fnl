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
;; package org.allbinary.business.user.address
(var StreetAddressData {})
(tset package.loaded "org.allbinary.business.user.address.StreetAddressData" StreetAddressData)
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
(set StreetAddressData.__index StreetAddressData)
(set StreetAddressData.className "StreetAddressData")
(set StreetAddressData.javaClassName "org.allbinary.business.user.address.StreetAddressData")
(fn StreetAddressData._jinit [self]
  self)
(fn StreetAddressData.new [...]
  (var self (setmetatable {} StreetAddressData))
  (StreetAddressData._jinit self ...)
  self)
(set StreetAddressData.MAX 255)
(set StreetAddressData.MIN 0)
(set StreetAddressData.FORM "FORM")
(set StreetAddressData.STATES "STATES")
(set StreetAddressData.NUMBEROFADDRESSES "STREETADDRESS_NUMBEROFADDRESSES")
(set StreetAddressData.ID "STREETADDRESS_ID")
(set StreetAddressData.DEFAULT "STREETADDRESS_DEFAULT_ADDRESS")
(set StreetAddressData.ADDRESS "STREETADDRESS_ADDRESS")
(set StreetAddressData.NAME "STREETADDRESS_NAME")
(set StreetAddressData.STREET "STREETADDRESS_STREET")
(set StreetAddressData.CITY "STREETADDRESS_CITY")
(set StreetAddressData.STATE "STREETADDRESS_STATE")
(set StreetAddressData.CODE "STREETADDRESS_CODE")
(set StreetAddressData.COUNTRY "STREETADDRESS_COUNTRY")
StreetAddressData

