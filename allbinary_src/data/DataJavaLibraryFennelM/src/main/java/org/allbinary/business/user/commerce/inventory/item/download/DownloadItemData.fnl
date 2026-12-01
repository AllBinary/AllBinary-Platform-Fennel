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
(var DownloadItemData {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData" DownloadItemData)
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
(set DownloadItemData.__index DownloadItemData)
(set DownloadItemData.className "DownloadItemData")
(set DownloadItemData.javaClassName "org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData")
(fn DownloadItemData._jinit [self]
  self)
(fn DownloadItemData.new []
  (DownloadItemData._jinit (setmetatable {} DownloadItemData)))
(set DownloadItemData.NAME "DOWNLOADITEM_NAME")
(set DownloadItemData.ID "DOWNLOADITEM_ID")
(set DownloadItemData.SYSTEM "DOWNLOADITEM_SYSTEM")
(set DownloadItemData.PLATFORM "DOWNLOADITEM_PLATFORM")
(set DownloadItemData.SPECIAL_NAME "DOWNLOADITEM_SPECIAL_NAME")
(set DownloadItemData.VERSION "DOWNLOADITEM_VERSION")
(set DownloadItemData.CHANGES "DOWNLOADITEM_CHANGES")
(set DownloadItemData.LICENSE_FILE "DOWNLOADITEM_LICENSE_FILE")
(set DownloadItemData.FILE "DOWNLOADITEM_FILE")
(set DownloadItemData.EXTRA_FILES "DOWNLOADITEM_EXTRA_FILES")
(set DownloadItemData.SIZE "DOWNLOADITEM_SIZE")
(set DownloadItemData.VALID_TIME "DOWNLOADITEM_VALID_TIME")
(set DownloadItemData.VALID_TIME_YEARS "DOWNLOADITEM_VALID_TIME_YEAR")
(set DownloadItemData.VALID_TIME_MONTHS "DOWNLOADITEM_VALID_TIME_MONTH")
(set DownloadItemData.VALID_TIME_DAYS "DOWNLOADITEM_VALID_TIME_DAY")
(set DownloadItemData.VALID_TIME_HOURS "DOWNLOADITEM_VALID_TIME_HOUR")
(set DownloadItemData.VALID_TIME_MINUTES "DOWNLOADITEM_VALID_TIME_MINUTES")
(set DownloadItemData.VALID_TIME_SECONDS "DOWNLOADITEM_VALID_TIME_SECONDS")
(set DownloadItemData.RETRIES "DOWNLOADITEM_RETRIES")
DownloadItemData

