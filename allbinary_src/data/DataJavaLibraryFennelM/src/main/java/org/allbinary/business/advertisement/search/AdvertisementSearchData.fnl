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
;; package org.allbinary.business.advertisement.search
(var AdvertisementSearchData {})
(tset package.loaded "org.allbinary.business.advertisement.search.AdvertisementSearchData" AdvertisementSearchData)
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
(set AdvertisementSearchData.__index AdvertisementSearchData)
(set AdvertisementSearchData.className "AdvertisementSearchData")
(set AdvertisementSearchData.javaClassName "org.allbinary.business.advertisement.search.AdvertisementSearchData")
(fn AdvertisementSearchData._init_fields [self]
  (set self.TITLE "AFFILIATE_TITLE")
  (set self.PRICE "AFFILIATE_PRICE")
  (set self.RELEVANCY "AFFILIATE_RELEVANCY")
  (set self.POPULARITY "AFFILIATE_POPULARITY"))
(fn AdvertisementSearchData.getInstance []
  AdvertisementSearchData.instance_f)
(fn AdvertisementSearchData._jinit [self]
  (AdvertisementSearchData._init_fields self)
  self)
(fn AdvertisementSearchData.new [...]
  (var self (setmetatable {} AdvertisementSearchData))
  (AdvertisementSearchData._jinit self ...)
  self)
(set AdvertisementSearchData.instance_f (AdvertisementSearchData.new))
AdvertisementSearchData

