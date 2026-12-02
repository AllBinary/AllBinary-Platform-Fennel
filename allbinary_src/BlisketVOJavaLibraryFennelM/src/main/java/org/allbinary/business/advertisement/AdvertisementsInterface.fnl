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
;; package org.allbinary.business.advertisement
(var AdvertisementsInterface {})
(tset package.loaded "org.allbinary.business.advertisement.AdvertisementsInterface" AdvertisementsInterface)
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
(var AdvertisementInterface (java_lazy "org.allbinary.business.advertisement.AdvertisementInterface"))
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
(set AdvertisementsInterface.__index AdvertisementsInterface)
(set AdvertisementsInterface.className "AdvertisementsInterface")
(set AdvertisementsInterface.javaClassName "org.allbinary.business.advertisement.AdvertisementsInterface")
(fn AdvertisementsInterface.add [self advertisementInterface]
  (error "abstract method add")
  (values))
(fn AdvertisementsInterface.get [self index]
  (error "abstract method get")
  (values))
(fn AdvertisementsInterface.getCurrentPageNum [self]
  (error "abstract method getCurrentPageNum")
  (values))
(fn AdvertisementsInterface.getErrorDescription [self]
  (error "abstract method getErrorDescription")
  (values))
(fn AdvertisementsInterface.getErrorNum [self]
  (error "abstract method getErrorNum")
  (values))
(fn AdvertisementsInterface.getNumberOfPosters [self]
  (error "abstract method getNumberOfPosters")
  (values))
(fn AdvertisementsInterface.getNumberOfProductsInPage [self]
  (error "abstract method getNumberOfProductsInPage")
  (values))
(fn AdvertisementsInterface.getStatusCode [self]
  (error "abstract method getStatusCode")
  (values))
(fn AdvertisementsInterface.getTotalNumberOfProducts [self]
  (error "abstract method getTotalNumberOfProducts")
  (values))
(fn AdvertisementsInterface.isSearchValid [self]
  (error "abstract method isSearchValid")
  (values))
(fn AdvertisementsInterface.setCurrentPageNum [self currentPageNum]
  (error "abstract method setCurrentPageNum")
  (values))
(fn AdvertisementsInterface.setErrorDescription [self errorDescription]
  (error "abstract method setErrorDescription")
  (values))
(fn AdvertisementsInterface.setErrorNum [self errorNum]
  (error "abstract method setErrorNum")
  (values))
(fn AdvertisementsInterface.setNumberOfProductsInPage [self numberOfProductsInPage]
  (error "abstract method setNumberOfProductsInPage")
  (values))
(fn AdvertisementsInterface.setStatusCode [self statusCode]
  (error "abstract method setStatusCode")
  (values))
(fn AdvertisementsInterface.setTotalNumberOfProducts [self totalNumberOfProducts]
  (error "abstract method setTotalNumberOfProducts")
  (values))
(fn AdvertisementsInterface.toString [self]
  (error "abstract method toString")
  (values))
(do
  (set AdvertisementsInterface.__tostring (fn [self]
      (self:toString))))
AdvertisementsInterface

