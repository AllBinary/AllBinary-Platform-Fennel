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
;; package org.allbinary.logic.system.security.licensing
(var ThirdPartyInApplicationPurchaseInterface {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchaseInterface" ThirdPartyInApplicationPurchaseInterface)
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
(var LockableFeature (java_lazy "org.allbinary.logic.system.security.licensing.LockableFeature"))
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
(set ThirdPartyInApplicationPurchaseInterface.__index ThirdPartyInApplicationPurchaseInterface)
(set ThirdPartyInApplicationPurchaseInterface.className "ThirdPartyInApplicationPurchaseInterface")
(set ThirdPartyInApplicationPurchaseInterface.javaClassName "org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchaseInterface")
(fn ThirdPartyInApplicationPurchaseInterface.isPurchased [self lockableFeature]
  (error "abstract method isPurchased")
  (values))
(fn ThirdPartyInApplicationPurchaseInterface.onCreate [self anyType stateObject]
  (error "abstract method onCreate")
  (values))
(fn ThirdPartyInApplicationPurchaseInterface.onDestroy [self]
  (error "abstract method onDestroy")
  (values))
(fn ThirdPartyInApplicationPurchaseInterface.onStart [self]
  (error "abstract method onStart")
  (values))
(fn ThirdPartyInApplicationPurchaseInterface.onActivityResult [self requestCode resultCode dataObject]
  (error "abstract method onActivityResult")
  (values))
(fn ThirdPartyInApplicationPurchaseInterface.onSaveInstanceState [self anyType]
  (error "abstract method onSaveInstanceState")
  (values))
(fn ThirdPartyInApplicationPurchaseInterface.onStop [self]
  (error "abstract method onStop")
  (values))
(fn ThirdPartyInApplicationPurchaseInterface.requestPurchase [self lockableFeature]
  (error "abstract method requestPurchase")
  (values))
(fn ThirdPartyInApplicationPurchaseInterface.requestReceipts [self]
  (error "abstract method requestReceipts")
  (values))
(fn ThirdPartyInApplicationPurchaseInterface.add [self lockableFeature]
  (error "abstract method add")
  (values))
(fn ThirdPartyInApplicationPurchaseInterface.getUserName [self]
  (error "abstract method getUserName")
  (values))
(fn ThirdPartyInApplicationPurchaseInterface.isEnabled [self]
  (error "abstract method isEnabled")
  (values))
ThirdPartyInApplicationPurchaseInterface

