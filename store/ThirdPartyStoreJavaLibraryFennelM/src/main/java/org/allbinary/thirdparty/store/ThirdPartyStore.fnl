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
;; package org.allbinary.thirdparty.store
(var ThirdPartyStore {})
(tset package.loaded "org.allbinary.thirdparty.store.ThirdPartyStore" ThirdPartyStore)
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
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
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
(set ThirdPartyStore.__index ThirdPartyStore)
(set ThirdPartyStore.className "ThirdPartyStore")
(set ThirdPartyStore.javaClassName "org.allbinary.thirdparty.store.ThirdPartyStore")
(fn ThirdPartyStore._init_fields [self]
  (if (= self.authorized nil)
    (do
      (set self.authorized false)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil))))
(fn ThirdPartyStore._jinit [self name]
  (ThirdPartyStore._init_fields self)
  (set self.name_f name)
  self)
(fn ThirdPartyStore.new [...]
  (var self (setmetatable {} ThirdPartyStore))
  (ThirdPartyStore._jinit self ...)
  self)
(fn ThirdPartyStore.authorize [self clientInformationInterface] nil)
(fn ThirdPartyStore.isAuthorized [self]
  self.authorized)
(fn ThirdPartyStore.setAuthorized [self authorized]
  (set self.authorized authorized))
(fn ThirdPartyStore.getName [self]
  self.name_f)
ThirdPartyStore

