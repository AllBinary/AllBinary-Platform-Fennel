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
;; package org.allbinary.business.context.modules.storefront.statistics.advertisements
(var StoreFrontAdvertisementsStatistics {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatistics" StoreFrontAdvertisementsStatistics)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StoreFrontAdvertisementsStatisticsInterface (require "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface"))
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
(set StoreFrontAdvertisementsStatistics.__index StoreFrontAdvertisementsStatistics)
(set StoreFrontAdvertisementsStatistics.className "StoreFrontAdvertisementsStatistics")
(set StoreFrontAdvertisementsStatistics.javaClassName "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatistics")
(set StoreFrontAdvertisementsStatistics.java_implements " StoreFrontAdvertisementsStatisticsInterface ")
(do
  (set StoreFrontAdvertisementsStatistics.java_interfaces (fn []
      [StoreFrontAdvertisementsStatisticsInterface])))
(fn StoreFrontAdvertisementsStatistics._jinit [self storeFrontInterface]
  self)
(fn StoreFrontAdvertisementsStatistics.new [...]
  (var self (setmetatable {} StoreFrontAdvertisementsStatistics))
  (StoreFrontAdvertisementsStatistics._jinit self ...)
  self)
(fn StoreFrontAdvertisementsStatistics.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  hashMap)
(fn StoreFrontAdvertisementsStatistics.toVector [self]
  nil)
(fn StoreFrontAdvertisementsStatistics.getKey [self]
  nil)
StoreFrontAdvertisementsStatistics

