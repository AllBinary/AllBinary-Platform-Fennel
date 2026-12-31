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
(set DownloadableItem.__index DownloadableItem)
(set DownloadableItem.className "DownloadableItem")
(set DownloadableItem.javaClassName "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem")
(fn DownloadableItem._init_fields [self]
  (if (= self.id_pDownloadableItem nil)
    (do
      (set self.id_pDownloadableItem nil)))
  (if (= self.basicItemId_pDownloadableItem nil)
    (do
      (set self.basicItemId_pDownloadableItem nil)))
  (if (= self.enabled_pDownloadableItem nil)
    (do
      (set self.enabled_pDownloadableItem nil)))
  (if (= self.system_pDownloadableItem nil)
    (do
      (set self.system_pDownloadableItem nil)))
  (if (= self.platform_pDownloadableItem nil)
    (do
      (set self.platform_pDownloadableItem nil)))
  (if (= self.specialName_pDownloadableItem nil)
    (do
      (set self.specialName_pDownloadableItem nil)))
  (if (= self.version_pDownloadableItem nil)
    (do
      (set self.version_pDownloadableItem nil)))
  (if (= self.changes_pDownloadableItem nil)
    (do
      (set self.changes_pDownloadableItem nil)))
  (if (= self.licenseFile_pDownloadableItem nil)
    (do
      (set self.licenseFile_pDownloadableItem nil)))
  (if (= self.file_pDownloadableItem nil)
    (do
      (set self.file_pDownloadableItem nil)))
  (if (= self.size_f_pDownloadableItem nil)
    (do
      (set self.size_f_pDownloadableItem nil)))
  (if (= self.validTime_pDownloadableItem nil)
    (do
      (set self.validTime_pDownloadableItem nil)))
  (if (= self.retries_pDownloadableItem nil)
    (do
      (set self.retries_pDownloadableItem nil))))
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
  (set self.id_pDownloadableItem (: (ProductIdGenerator.new) "getNext"))
  (set self.basicItemId_pDownloadableItem id)
  (set self.enabled_pDownloadableItem (. (EntryData.getInstance) "YES"))
  (set self.system_pDownloadableItem "Java")
  (set self.platform_pDownloadableItem "Android")
  (set self.specialName_pDownloadableItem EMPTY_STRING)
  (set self.version_pDownloadableItem EMPTY_STRING)
  (set self.changes_pDownloadableItem EMPTY_STRING)
  (set self.licenseFile_pDownloadableItem EMPTY_STRING)
  (set self.file_pDownloadableItem EMPTY_STRING)
  (set self.size_f_pDownloadableItem ((. (require "java.lang.Long") "valueOf") 0))
  (set self.validTime_pDownloadableItem ((. (require "java.lang.Long") "valueOf") 0))
  (set self.retries_pDownloadableItem EMPTY_STRING)
  self)
(fn DownloadableItem._new1_2 [self hashMap]
  (DownloadableItem._init_fields self)
  (set self.id_pDownloadableItem (hashMap:get DownloadItemData.ID))
  (set self.basicItemId_pDownloadableItem (hashMap:get (. (BasicItemData.getInstance) "ID")))
  (set self.enabled_pDownloadableItem (hashMap:get (. (EntryData.getInstance) "ENABLE")))
  (set self.system_pDownloadableItem (hashMap:get DownloadItemData.SYSTEM))
  (set self.platform_pDownloadableItem (hashMap:get DownloadItemData.PLATFORM))
  (set self.specialName_pDownloadableItem (hashMap:get DownloadItemData.SPECIAL_NAME))
  (set self.version_pDownloadableItem (hashMap:get DownloadItemData.VERSION))
  (set self.changes_pDownloadableItem (hashMap:get DownloadItemData.CHANGES))
  (set self.licenseFile_pDownloadableItem (hashMap:get DownloadItemData.LICENSE_FILE))
  (set self.file_pDownloadableItem (hashMap:get DownloadItemData.FILE))
  (var value (hashMap:get DownloadItemData.SIZE))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" value)))
    (do
      (set self.size_f_pDownloadableItem ((. (require "java.lang.Long") "valueOf") value)))
    (do
      (set self.size_f_pDownloadableItem 0)))
  (var validTime (hashMap:get DownloadItemData.VALID_TIME))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" validTime)))
    (do
      (set self.validTime_pDownloadableItem ((. (require "java.lang.Long") "valueOf") validTime)))
    (do
      (var totalYears (hashMap:get DownloadItemData.VALID_TIME_YEARS))
      (var totalMonths (hashMap:get DownloadItemData.VALID_TIME_MONTHS))
      (var totalDays (hashMap:get DownloadItemData.VALID_TIME_DAYS))
      (var totalHours (hashMap:get DownloadItemData.VALID_TIME_HOURS))
      (var totalMinutes (hashMap:get DownloadItemData.VALID_TIME_MINUTES))
      (var totalSeconds (hashMap:get DownloadItemData.VALID_TIME_SECONDS))
      (var totalTime (: (TimeUtil.getInstance) "getTotalTime" totalYears totalMonths totalDays totalHours totalMinutes totalSeconds))
      (set self.validTime_pDownloadableItem totalTime)))
  (set self.retries_pDownloadableItem (hashMap:get DownloadItemData.RETRIES))
  self)
(fn DownloadableItem.toVector [self]
  (var calendar (Calendar.getInstance))
  (var time ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis)))
  (var values_jf (BasicArrayListD.new))
  (values_jf:add (self:getId))
  (values_jf:add self.basicItemId_pDownloadableItem)
  (values_jf:add self.enabled_pDownloadableItem)
  (values_jf:add (self:getSpecialName))
  (values_jf:add (self:getVersion))
  (values_jf:add (self:getChanges))
  (values_jf:add (self:getSystem))
  (values_jf:add (self:getPlatform))
  (values_jf:add (self:getLicenseFile))
  (values_jf:add (self:getFile))
  (values_jf:add ((. (require "allbinary_java") "to_string") (self:getSize)))
  (values_jf:add ((. (require "allbinary_java") "to_string") (self:getValidTime)))
  (values_jf:add (self:getRetries))
  (values_jf:add time)
  (values_jf:add time)
  values_jf)
(fn DownloadableItem.toHashMap [self]
  (var values_jf (: (StdUtil.getInstance) "createHashMap"))
  (values_jf:put DownloadItemData.ID (self:getId))
  (values_jf:put (. (BasicItemData.getInstance) "ID") self.basicItemId_pDownloadableItem)
  (values_jf:put (. (EntryData.getInstance) "ENABLE") self.enabled_pDownloadableItem)
  (values_jf:put DownloadItemData.SYSTEM (self:getSystem))
  (values_jf:put DownloadItemData.PLATFORM (self:getPlatform))
  (values_jf:put DownloadItemData.SPECIAL_NAME (self:getSpecialName))
  (values_jf:put DownloadItemData.VERSION (self:getVersion))
  (values_jf:put DownloadItemData.CHANGES (self:getChanges))
  (values_jf:put DownloadItemData.LICENSE_FILE (self:getLicenseFile))
  (values_jf:put DownloadItemData.FILE (self:getFile))
  (values_jf:put DownloadItemData.SIZE ((. (require "allbinary_java") "to_string") (self:getSize)))
  (values_jf:put DownloadItemData.VALID_TIME ((. (require "allbinary_java") "to_string") (self:getValidTime)))
  (values_jf:put DownloadItemData.RETRIES (self:getRetries))
  (var calendar (Calendar.getInstance))
  (var time ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis))))
  (values_jf:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  values_jf)
(fn DownloadableItem.getId [self]
  self.id_pDownloadableItem)
(fn DownloadableItem.getSystem [self]
  self.system_pDownloadableItem)
(fn DownloadableItem.getPlatform [self]
  self.platform_pDownloadableItem)
(fn DownloadableItem.getSpecialName [self]
  self.specialName_pDownloadableItem)
(fn DownloadableItem.getVersion [self]
  self.version_pDownloadableItem)
(fn DownloadableItem.getChanges [self]
  self.changes_pDownloadableItem)
(fn DownloadableItem.getLicenseFile [self]
  self.licenseFile_pDownloadableItem)
(fn DownloadableItem.getFile [self]
  self.file_pDownloadableItem)
(fn DownloadableItem.getSize [self]
  self.size_f_pDownloadableItem)
(fn DownloadableItem.getValidTime [self]
  self.validTime_pDownloadableItem)
(fn DownloadableItem.getRetries [self]
  self.retries_pDownloadableItem)
DownloadableItem

