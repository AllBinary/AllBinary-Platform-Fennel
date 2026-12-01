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
(var InApplicationPurchaseFactory {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory" InApplicationPurchaseFactory)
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
(set InApplicationPurchaseFactory.__index InApplicationPurchaseFactory)
(set InApplicationPurchaseFactory.className "InApplicationPurchaseFactory")
(set InApplicationPurchaseFactory.javaClassName "org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory")
(fn InApplicationPurchaseFactory.getInstance []
  InApplicationPurchaseFactory.instance_f)
(fn InApplicationPurchaseFactory._jinit [self]
  self)
(fn InApplicationPurchaseFactory.new [...]
  (var self (setmetatable {} InApplicationPurchaseFactory))
  (InApplicationPurchaseFactory._jinit self ...)
  self)
(fn InApplicationPurchaseFactory.init [self anyType stateObject] nil)
(fn InApplicationPurchaseFactory.onCreate [self anyType stateObject] nil)
(fn InApplicationPurchaseFactory.onStart [self] nil)
(fn InApplicationPurchaseFactory.onResult [self requestCode resultCode data] nil)
(fn InApplicationPurchaseFactory.onSaveState [self anyType] nil)
(fn InApplicationPurchaseFactory.onStop [self] nil)
(fn InApplicationPurchaseFactory.onDestroy [self] nil)
(fn InApplicationPurchaseFactory.purchase [self lockableFeature] nil)
(fn InApplicationPurchaseFactory.isPurchased [self lockableFeature]
  false)
(fn InApplicationPurchaseFactory.add [self lockableFeature] nil)
(fn InApplicationPurchaseFactory.getUserName [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn InApplicationPurchaseFactory.isEnabled [self]
  false)
(set InApplicationPurchaseFactory.instance_f (InApplicationPurchaseFactory.new))
InApplicationPurchaseFactory

