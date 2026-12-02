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
;; package org.allbinary.business.advertisement.thumbnail
(var AdvertisementThumbnail {})
(tset package.loaded "org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnail" AdvertisementThumbnail)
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
(var TwoDimensionalConstraintInterface (java_lazy "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface"))
(var AdvertisementThumbnailInterface (require "org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface"))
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
(set AdvertisementThumbnail.__index AdvertisementThumbnail)
(set AdvertisementThumbnail.className "AdvertisementThumbnail")
(set AdvertisementThumbnail.javaClassName "org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnail")
(set AdvertisementThumbnail.java_implements " AdvertisementThumbnailInterface ")
(do
  (set AdvertisementThumbnail.java_interfaces (fn []
      [AdvertisementThumbnailInterface])))
(fn AdvertisementThumbnail._init_fields [self]
  (if (= self.imageFileName nil)
    (do
      (set self.imageFileName nil)))
  (if (= self.imageUrl nil)
    (do
      (set self.imageUrl nil)))
  (if (= self.constraint nil)
    (do
      (set self.constraint nil))))
(fn AdvertisementThumbnail._jinit [self]
  (AdvertisementThumbnail._init_fields self)
  self)
(fn AdvertisementThumbnail.new [...]
  (var self (setmetatable {} AdvertisementThumbnail))
  (AdvertisementThumbnail._jinit self ...)
  self)
(fn AdvertisementThumbnail.getFileName [self]
  self.imageFileName)
(fn AdvertisementThumbnail.getUrl [self]
  self.imageUrl)
(fn AdvertisementThumbnail.getTwoDimensionalConstraint [self]
  self.constraint)
AdvertisementThumbnail

