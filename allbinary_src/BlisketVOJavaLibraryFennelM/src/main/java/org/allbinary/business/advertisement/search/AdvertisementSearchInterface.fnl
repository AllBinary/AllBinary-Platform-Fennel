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
(var AdvertisementSearchInterface {})
(tset package.loaded "org.allbinary.business.advertisement.search.AdvertisementSearchInterface" AdvertisementSearchInterface)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var AdvertisementCategoryInterface (java_lazy "org.allbinary.business.advertisement.search.category.AdvertisementCategoryInterface"))
(var AdvertisementWebsiteInterface (java_lazy "org.allbinary.business.advertisement.search.website.AdvertisementWebsiteInterface"))
(var PriceConstraintInterface (java_lazy "org.allbinary.logic.control.contraints.price.PriceConstraintInterface"))
(var TwoDimensionalConstraintInterface (java_lazy "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface"))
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
(set AdvertisementSearchInterface.__index AdvertisementSearchInterface)
(set AdvertisementSearchInterface.className "AdvertisementSearchInterface")
(set AdvertisementSearchInterface.javaClassName "org.allbinary.business.advertisement.search.AdvertisementSearchInterface")
(fn AdvertisementSearchInterface.getWebSite [self]
  (error "abstract method getWebSite")
  (values))
(fn AdvertisementSearchInterface.getCategory [self]
  (error "abstract method getCategory")
  (values))
(fn AdvertisementSearchInterface.getSizeConstraints [self]
  (error "abstract method getSizeConstraints")
  (values))
(fn AdvertisementSearchInterface.getPricingConstraints [self]
  (error "abstract method getPricingConstraints")
  (values))
(fn AdvertisementSearchInterface.getPageNumber [self]
  (error "abstract method getPageNumber")
  (values))
(fn AdvertisementSearchInterface.getProductsPerPage [self]
  (error "abstract method getProductsPerPage")
  (values))
(fn AdvertisementSearchInterface.getSearchParams [self]
  (error "abstract method getSearchParams")
  (values))
(fn AdvertisementSearchInterface.setCategory [self advertisementCategoryInterface]
  (error "abstract method setCategory")
  (values))
(fn AdvertisementSearchInterface.setSizeConstraints [self twoDimensionConstraintsInterface]
  (error "abstract method setSizeConstraints")
  (values))
(fn AdvertisementSearchInterface.setPricingConstraints [self priceConstraintInterface]
  (error "abstract method setPricingConstraints")
  (values))
(fn AdvertisementSearchInterface.setPageNumber [self pageNumber]
  (error "abstract method setPageNumber")
  (values))
(fn AdvertisementSearchInterface.setProductsPerPage [self productsPerPage]
  (error "abstract method setProductsPerPage")
  (values))
(fn AdvertisementSearchInterface.setSearchParams [self columnAndKeywordHashMap]
  (error "abstract method setSearchParams")
  (values))
AdvertisementSearchInterface

