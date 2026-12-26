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
;; package org.allbinary.business.user.commerce.inventory.item
(var BasicItemData {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.BasicItemData" BasicItemData)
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
(set BasicItemData.__index BasicItemData)
(set BasicItemData.className "BasicItemData")
(set BasicItemData.javaClassName "org.allbinary.business.user.commerce.inventory.item.BasicItemData")
(fn BasicItemData._init_fields [self]
  (set self.ITEM "BASICITEM")
  (set self.TOTAL "BASICITEM_TOTAL")
  (set self.ID "BASICITEM_ID")
  (set self.NUMBER "BASICITEM_NUMBER")
  (set self.INBASKETS "BASICITEM_IN_BASKETS")
  (set self.WEIGHT "BASICITEM_WEIGHT")
  (set self.NEWORUSED "BASICITEM_NEW_OR_USED")
  (set self.SUMMARY "BASICITEM_SUMMARY")
  (set self.DISTRIBUTOR "BASICITEM_DISTRIBUTOR")
  (set self.IDUSEDBYDISTRIBUTOR "BASICITEM_IDUSEDBYDISTRIBUTOR")
  (set self.PRODUCEDBY "BASICITEM_PRODUCEDBY")
  (set self.PRODUCTIONDATE "BASICITEM_PRODUCTIONDATE")
  (set self.STARTPRODUCTIONDATE "BASICITEM_STARTPRODUCTIONDATE")
  (set self.DESCRIPTION "BASICITEM_DESCRIPTION")
  (set self.KEYWORDS "BASICITEM_KEYWORDS")
  (set self.CATEGORY "BASICITEM_CATEGORY")
  (set self.TYPE "BASICITEM_TYPE")
  (set self.IMAGE "BASICITEM_IMG")
  (set self.SMALLIMAGE "BASICITEM_SMALL_IMG")
  (set self.MEDIUMIMAGE "BASICITEM_MEDIUM_IMG")
  (set self.LARGEIMAGE "BASICITEM_LARGE_IMG")
  (set self.PRICE "BASICITEM_PRICE")
  (set self.COMMENT "BASICITEM_COMMENT")
  (set self.CUSTOMS "BASICITEM_CUSTOMS")
  (set self.DOWNLOADS "BASICITEM_DOWNLOADS")
  (set self.GROUPS "BASICITEM_GROUPS")
  (set self.OPTIONS "BASICITEM_OPTIONS")
  (set self.PERMISSIONS "BASICITEM_PERMISSIONS")
  (set self.SPECIALS "BASICITEM_SPECIALS"))
(fn BasicItemData._jinit [self]
  (BasicItemData._init_fields self)
  self)
(fn BasicItemData.new []
  (BasicItemData._jinit (setmetatable {} BasicItemData)))
(fn BasicItemData.getInstance []
  BasicItemData.instance_f)
(set BasicItemData.instance_f (BasicItemData.new))
BasicItemData

