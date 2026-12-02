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
(var ThirdPartyInApplicationPurchase {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchase" ThirdPartyInApplicationPurchase)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ThirdPartyInApplicationPurchaseInterface (require "org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchaseInterface"))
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
(set ThirdPartyInApplicationPurchase.__index ThirdPartyInApplicationPurchase)
(set ThirdPartyInApplicationPurchase.className "ThirdPartyInApplicationPurchase")
(set ThirdPartyInApplicationPurchase.javaClassName "org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchase")
(set ThirdPartyInApplicationPurchase.java_implements " ThirdPartyInApplicationPurchaseInterface ")
(do
  (set ThirdPartyInApplicationPurchase.java_interfaces (fn []
      [ThirdPartyInApplicationPurchaseInterface])))
(fn ThirdPartyInApplicationPurchase._jinit [self]
  self)
(fn ThirdPartyInApplicationPurchase.new []
  (ThirdPartyInApplicationPurchase._jinit (setmetatable {} ThirdPartyInApplicationPurchase)))
(fn ThirdPartyInApplicationPurchase.isPurchased [self lockableFeature]
  false)
(fn ThirdPartyInApplicationPurchase.onCreate [self anyType stateObject] nil)
(fn ThirdPartyInApplicationPurchase.onDestroy [self] nil)
(fn ThirdPartyInApplicationPurchase.onStart [self] nil)
(fn ThirdPartyInApplicationPurchase.onActivityResult [self requestCode resultCode dataObject] nil)
(fn ThirdPartyInApplicationPurchase.onSaveInstanceState [self anyType] nil)
(fn ThirdPartyInApplicationPurchase.onStop [self] nil)
(fn ThirdPartyInApplicationPurchase.requestPurchase [self lockableFeature] nil)
(fn ThirdPartyInApplicationPurchase.requestReceipts [self] nil)
(fn ThirdPartyInApplicationPurchase.add [self lockableFeature] nil)
(fn ThirdPartyInApplicationPurchase.getUserName [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn ThirdPartyInApplicationPurchase.isEnabled [self]
  false)
(fn ThirdPartyInApplicationPurchase.requestProducts [self] nil)
ThirdPartyInApplicationPurchase

