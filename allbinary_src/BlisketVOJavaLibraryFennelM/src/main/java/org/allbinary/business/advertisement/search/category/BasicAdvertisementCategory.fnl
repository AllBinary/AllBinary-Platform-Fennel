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
;; package org.allbinary.business.advertisement.search.category
(var BasicAdvertisementCategory {})
(tset package.loaded "org.allbinary.business.advertisement.search.category.BasicAdvertisementCategory" BasicAdvertisementCategory)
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
(var AdvertisementCategoryInterface (require "org.allbinary.business.advertisement.search.category.AdvertisementCategoryInterface"))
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
(set BasicAdvertisementCategory.__index BasicAdvertisementCategory)
(set BasicAdvertisementCategory.className "BasicAdvertisementCategory")
(set BasicAdvertisementCategory.javaClassName "org.allbinary.business.advertisement.search.category.BasicAdvertisementCategory")
(set BasicAdvertisementCategory.java_implements " AdvertisementCategoryInterface ")
(do
  (set BasicAdvertisementCategory.java_interfaces (fn []
      [AdvertisementCategoryInterface])))
(fn BasicAdvertisementCategory._init_fields [self]
  (if (= self.categoryId nil)
    (do
      (set self.categoryId nil))))
(fn BasicAdvertisementCategory._jinit [self categoryId]
  (BasicAdvertisementCategory._init_fields self)
  (set self.categoryId categoryId)
  self)
(fn BasicAdvertisementCategory.new [...]
  (var self (setmetatable {} BasicAdvertisementCategory))
  (BasicAdvertisementCategory._jinit self ...)
  self)
(fn BasicAdvertisementCategory.toString [self]
  self.categoryId)
(do
  (set BasicAdvertisementCategory.__tostring (fn [self]
      (self:toString))))
BasicAdvertisementCategory

