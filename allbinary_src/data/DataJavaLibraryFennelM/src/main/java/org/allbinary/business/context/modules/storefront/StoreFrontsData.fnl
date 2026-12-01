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
;; package org.allbinary.business.context.modules.storefront
(var StoreFrontsData {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.StoreFrontsData" StoreFrontsData)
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
(set StoreFrontsData.__index StoreFrontsData)
(set StoreFrontsData.className "StoreFrontsData")
(set StoreFrontsData.javaClassName "org.allbinary.business.context.modules.storefront.StoreFrontsData")
(fn StoreFrontsData._init_fields [self]
  (set self.TYPE "STOREFRONTS_TYPE")
  (set self.RETAIL "STOREFRONTS_RETAIL")
  (set self.SUBSCRIPTION "STOREFRONTS_SUBSCRIPTION")
  (set self.AUCTION "STOREFRONTS_AUCTION")
  (set self.NEWS "STOREFRONTS_NEWS")
  (set self.BLOG "STOREFRONTS_BLOG")
  (set self.FORUM "STOREFRONTS_FORUM"))
(fn StoreFrontsData._jinit [self]
  (StoreFrontsData._init_fields self)
  self)
(fn StoreFrontsData.new []
  (StoreFrontsData._jinit (setmetatable {} StoreFrontsData)))
(fn StoreFrontsData.getInstance []
  StoreFrontsData.instance_f)
(set StoreFrontsData.instance_f (StoreFrontsData.new))
StoreFrontsData

