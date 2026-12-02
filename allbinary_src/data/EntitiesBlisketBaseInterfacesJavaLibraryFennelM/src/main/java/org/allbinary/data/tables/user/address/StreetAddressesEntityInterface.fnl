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
;; package org.allbinary.data.tables.user.address
(var StreetAddressesEntityInterface {})
(tset package.loaded "org.allbinary.data.tables.user.address.StreetAddressesEntityInterface" StreetAddressesEntityInterface)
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
(var StreetAddress (java_lazy "org.allbinary.business.user.address.StreetAddress"))
(var BasicDataTableInterface (require "org.allbinary.data.tables.BasicDataTableInterface"))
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
(set StreetAddressesEntityInterface.__index StreetAddressesEntityInterface)
(set StreetAddressesEntityInterface.className "StreetAddressesEntityInterface")
(set StreetAddressesEntityInterface.javaClassName "org.allbinary.data.tables.user.address.StreetAddressesEntityInterface")
(setmetatable StreetAddressesEntityInterface {"__index" BasicDataTableInterface})
(do
  (set StreetAddressesEntityInterface.java_interfaces (fn []
      [BasicDataTableInterface])))
(fn StreetAddressesEntityInterface.remove [self index]
  (error "abstract method remove")
  (values))
(fn StreetAddressesEntityInterface.add [self address]
  (error "abstract method add")
  (values))
(fn StreetAddressesEntityInterface.update [self address]
  (error "abstract method update")
  (values))
(fn StreetAddressesEntityInterface.getLastId [self]
  (error "abstract method getLastId")
  (values))
(fn StreetAddressesEntityInterface.getDefault [self]
  (error "abstract method getDefault")
  (values))
(fn StreetAddressesEntityInterface.setDefault [self value]
  (error "abstract method setDefault")
  (values))
StreetAddressesEntityInterface

