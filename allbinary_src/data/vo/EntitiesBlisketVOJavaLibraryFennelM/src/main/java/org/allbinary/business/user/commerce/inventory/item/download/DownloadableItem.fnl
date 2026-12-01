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
(var DownloadableItem {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem" DownloadableItem)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var ProductIdGenerator (java_lazy "org.allbinary.data.generator.ProductIdGenerator"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TimeUtil (java_lazy "org.allbinary.time.TimeUtil"))
(var DownloadItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set DownloadableItem.__index DownloadableItem)
(set DownloadableItem.className "DownloadableItem")
(set DownloadableItem.javaClassName "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem")
(fn DownloadableItem._init_fields [self]
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.basicItemId nil)
    (do
      (set self.basicItemId nil)))
  (if (= self.enabled nil)
    (do
      (set self.enabled nil)))
  (if (= self.system nil)
    (do
      (set self.system nil)))
  (if (= self.platform nil)
    (do
      (set self.platform nil)))
  (if (= self.specialName nil)
    (do
      (set self.specialName nil)))
  (if (= self.version nil)
    (do
      (set self.version nil)))
  (if (= self.changes nil)
    (do
      (set self.changes nil)))
  (if (= self.licenseFile nil)
    (do
      (set self.licenseFile nil)))
  (if (= self.file nil)
    (do
      (set self.file nil)))
  (if (= self.size_f nil)
    (do
      (set self.size_f nil)))
  (if (= self.validTime nil)
    (do
      (set self.validTime nil)))
  (if (= self.retries nil)
    (do
      (set self.retries nil))))
(fn DownloadableItem._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (DownloadableItem._new1 self ...))
    (do
      (error (.. "No constructor of DownloadableItem takes " (.. count " arguments")))
      (values))))
(fn DownloadableItem.new [...]
  (var self (setmetatable {} DownloadableItem))
  (DownloadableItem._jinit self ...)
  self)
(fn DownloadableItem._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (= (type java_a1) "string")))
    (do
      (DownloadableItem._new1_1 self ...))
    (do
      (DownloadableItem._new1_2 self ...))))
(fn DownloadableItem._new1_1 [self id]
  (DownloadableItem._init_fields self)
  (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.id (: (ProductIdGenerator.new) "getNext"))
  (set self.basicItemId id)
  (set self.enabled (. (EntryData.getInstance) "YES"))
  (set self.system "Java")
  (set self.platform "Android")
  (set self.specialName EMPTY_STRING)
  (set self.version EMPTY_STRING)
  (set self.changes EMPTY_STRING)
  (set self.licenseFile EMPTY_STRING)
  (set self.file EMPTY_STRING)
  (set self.size_f (tostring 0))
  (set self.validTime (tostring 0))
  (set self.retries EMPTY_STRING)
  self)
(fn DownloadableItem._new1_2 [self hashMap]
  (DownloadableItem._init_fields self)
  (set self.id (hashMap:get DownloadItemData.ID))
  (set self.basicItemId (hashMap:get (. (BasicItemData.getInstance) "ID")))
  (set self.enabled (hashMap:get (. (EntryData.getInstance) "ENABLE")))
  (set self.system (hashMap:get DownloadItemData.SYSTEM))
  (set self.platform (hashMap:get DownloadItemData.PLATFORM))
  (set self.specialName (hashMap:get DownloadItemData.SPECIAL_NAME))
  (set self.version (hashMap:get DownloadItemData.VERSION))
  (set self.changes (hashMap:get DownloadItemData.CHANGES))
  (set self.licenseFile (hashMap:get DownloadItemData.LICENSE_FILE))
  (set self.file (hashMap:get DownloadItemData.FILE))
  (var value (hashMap:get DownloadItemData.SIZE))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" value)))
    (do
      (set self.size_f (tostring value)))
    (do
      (set self.size_f 0)))
  (var validTime (hashMap:get DownloadItemData.VALID_TIME))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" validTime)))
    (do
      (set self.validTime (tostring validTime)))
    (do
      (var totalYears (hashMap:get DownloadItemData.VALID_TIME_YEARS))
      (var totalMonths (hashMap:get DownloadItemData.VALID_TIME_MONTHS))
      (var totalDays (hashMap:get DownloadItemData.VALID_TIME_DAYS))
      (var totalHours (hashMap:get DownloadItemData.VALID_TIME_HOURS))
      (var totalMinutes (hashMap:get DownloadItemData.VALID_TIME_MINUTES))
      (var totalSeconds (hashMap:get DownloadItemData.VALID_TIME_SECONDS))
      (var totalTime (: (TimeUtil.getInstance) "getTotalTime" totalYears totalMonths totalDays totalHours totalMinutes totalSeconds))
      (set self.validTime totalTime)))
  (set self.retries (hashMap:get DownloadItemData.RETRIES))
  self)
(fn DownloadableItem.toVector [self]
  (var calendar (Calendar.getInstance))
  (var time (tostring (calendar:getTimeInMillis)))
  (var values_jf (BasicArrayListD.new))
  (values_jf:add (self:getId))
  (values_jf:add self.basicItemId)
  (values_jf:add self.enabled)
  (values_jf:add (self:getSpecialName))
  (values_jf:add (self:getVersion))
  (values_jf:add (self:getChanges))
  (values_jf:add (self:getSystem))
  (values_jf:add (self:getPlatform))
  (values_jf:add (self:getLicenseFile))
  (values_jf:add (self:getFile))
  (values_jf:add (tostring (self:getSize)))
  (values_jf:add (tostring (self:getValidTime)))
  (values_jf:add (self:getRetries))
  (values_jf:add time)
  (values_jf:add time)
  values_jf)
(fn DownloadableItem.toHashMap [self]
  (var values_jf (: (StdUtil.getInstance) "createHashMap"))
  (values_jf:put DownloadItemData.ID (self:getId))
  (values_jf:put (. (BasicItemData.getInstance) "ID") self.basicItemId)
  (values_jf:put (. (EntryData.getInstance) "ENABLE") self.enabled)
  (values_jf:put DownloadItemData.SYSTEM (self:getSystem))
  (values_jf:put DownloadItemData.PLATFORM (self:getPlatform))
  (values_jf:put DownloadItemData.SPECIAL_NAME (self:getSpecialName))
  (values_jf:put DownloadItemData.VERSION (self:getVersion))
  (values_jf:put DownloadItemData.CHANGES (self:getChanges))
  (values_jf:put DownloadItemData.LICENSE_FILE (self:getLicenseFile))
  (values_jf:put DownloadItemData.FILE (self:getFile))
  (values_jf:put DownloadItemData.SIZE (tostring (self:getSize)))
  (values_jf:put DownloadItemData.VALID_TIME (tostring (self:getValidTime)))
  (values_jf:put DownloadItemData.RETRIES (self:getRetries))
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (values_jf:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  values_jf)
(fn DownloadableItem.getId [self]
  self.id)
(fn DownloadableItem.getSystem [self]
  self.system)
(fn DownloadableItem.getPlatform [self]
  self.platform)
(fn DownloadableItem.getSpecialName [self]
  self.specialName)
(fn DownloadableItem.getVersion [self]
  self.version)
(fn DownloadableItem.getChanges [self]
  self.changes)
(fn DownloadableItem.getLicenseFile [self]
  self.licenseFile)
(fn DownloadableItem.getFile [self]
  self.file)
(fn DownloadableItem.getSize [self]
  self.size_f)
(fn DownloadableItem.getValidTime [self]
  self.validTime)
(fn DownloadableItem.getRetries [self]
  self.retries)
DownloadableItem

