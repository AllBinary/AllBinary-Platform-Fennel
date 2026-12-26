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
;; package org.allbinary.business.user.commerce.inventory.item.download
(var DownloadableItemView {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView" DownloadableItemView)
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
(var Calendar (java_lazy "java.util.Calendar"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var DownloadItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData"))
(var DownloadableItem (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem"))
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
(set DownloadableItemView.__index DownloadableItemView)
(set DownloadableItemView.className "DownloadableItemView")
(set DownloadableItemView.javaClassName "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView")
(set DownloadableItemView.java_implements " DomNodeInterface ")
(do
  (set DownloadableItemView.java_interfaces (fn []
      [DomNodeInterface])))
(fn DownloadableItemView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.downloadableItem_pDownloadableItemView nil)
    (do
      (set self.downloadableItem_pDownloadableItemView nil))))
(fn DownloadableItemView._jinit [self downloadableItem]
  (DownloadableItemView._init_fields self)
  (set self.downloadableItem_pDownloadableItemView downloadableItem)
  self)
(fn DownloadableItemView.new [...]
  (var self (setmetatable {} DownloadableItemView))
  (DownloadableItemView._jinit self ...)
  self)
(fn DownloadableItemView.toXmlNode [self document]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF self.commonStrings.START self "toXmlNode")))
  (var hashMap (self.downloadableItem_pDownloadableItemView:toHashMap))
  (var totalTime ((. (require "allbinary_java") "number_value") (self.downloadableItem_pDownloadableItemView:getValidTime) "longValue"))
  (var calendar (Calendar.getInstance))
  (var year (calendar:get Calendar.YEAR))
  (var month (calendar:get Calendar.MONTH))
  (var day (calendar:get Calendar.DAY_OF_MONTH))
  (var hour (calendar:get Calendar.HOUR))
  (var minute (calendar:get Calendar.MINUTE))
  (var second (calendar:get Calendar.SECOND))
  (calendar:setTimeInMillis (+ (calendar:getTimeInMillis) totalTime))
  (var yearDelta (calendar:get Calendar.YEAR))
  (var monthDelta (calendar:get Calendar.MONTH))
  (var dayDelta (calendar:get Calendar.DAY_OF_MONTH))
  (var hourDelta (calendar:get Calendar.HOUR))
  (var minuteDelta (calendar:get Calendar.MINUTE))
  (var secondDelta (calendar:get Calendar.SECOND))
  (hashMap:put DownloadItemData.VALID_TIME_YEARS ((. (require "java.lang.Integer") "valueOf") (- (band (+ (- yearDelta year) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (hashMap:put DownloadItemData.VALID_TIME_MONTHS ((. (require "java.lang.Integer") "valueOf") (- (band (+ (- monthDelta month) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (hashMap:put DownloadItemData.VALID_TIME_DAYS ((. (require "java.lang.Integer") "valueOf") (- (band (+ (- dayDelta day) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (hashMap:put DownloadItemData.VALID_TIME_HOURS ((. (require "java.lang.Integer") "valueOf") (- (band (+ (- hourDelta hour) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (hashMap:put DownloadItemData.VALID_TIME_MINUTES ((. (require "java.lang.Integer") "valueOf") (- (band (+ (- minuteDelta minute) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (hashMap:put DownloadItemData.VALID_TIME_SECONDS ((. (require "java.lang.Integer") "valueOf") (- (band (+ (- secondDelta second) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (var keySet (hashMap:keySet))
  (var node (document:createElement DownloadItemData.NAME))
  (var stringUtil (StringUtil.getInstance))
  (var nameArray (keySet:toArray))
  (var size (or nameArray.n (length nameArray)))
  (for [index 0 (- size 1)]
    (var name (. nameArray (+ index 1)))
    (var value (hashMap:get name))
    (set value (stringUtil:getNonNull value))
    (node:appendChild (ModDomHelper.createNameValueNodes document name value)))
  node)
(fn DownloadableItemView.toXmlDoc [self]
  nil)
(fn DownloadableItemView.view [self]
  nil)
DownloadableItemView

