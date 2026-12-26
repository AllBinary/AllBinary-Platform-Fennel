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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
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

