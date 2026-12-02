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
  (if (= self.downloadableItem nil)
    (do
      (set self.downloadableItem nil))))
(fn DownloadableItemView._jinit [self downloadableItem]
  (DownloadableItemView._init_fields self)
  (set self.downloadableItem downloadableItem)
  self)
(fn DownloadableItemView.new [...]
  (var self (setmetatable {} DownloadableItemView))
  (DownloadableItemView._jinit self ...)
  self)
(fn DownloadableItemView.toXmlNode [self document]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF self.commonStrings.START self "toXmlNode")))
  (var hashMap (self.downloadableItem:toHashMap))
  (var totalTime ((. (require "allbinary_java") "number_value") (self.downloadableItem:getValidTime) "longValue"))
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
  (hashMap:put DownloadItemData.VALID_TIME_YEARS (tostring (- yearDelta year)))
  (hashMap:put DownloadItemData.VALID_TIME_MONTHS (tostring (- monthDelta month)))
  (hashMap:put DownloadItemData.VALID_TIME_DAYS (tostring (- dayDelta day)))
  (hashMap:put DownloadItemData.VALID_TIME_HOURS (tostring (- hourDelta hour)))
  (hashMap:put DownloadItemData.VALID_TIME_MINUTES (tostring (- minuteDelta minute)))
  (hashMap:put DownloadItemData.VALID_TIME_SECONDS (tostring (- secondDelta second)))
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

