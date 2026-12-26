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
(var BasicItem {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.BasicItem" BasicItem)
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
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var MoneyException (java_lazy "org.allbinary.business.user.commerce.money.MoneyException"))
(var ProductIdGenerator (java_lazy "org.allbinary.data.generator.ProductIdGenerator"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var ItemInterface (require "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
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
(set BasicItem.__index BasicItem)
(set BasicItem.className "BasicItem")
(set BasicItem.javaClassName "org.allbinary.business.user.commerce.inventory.item.BasicItem")
(set BasicItem.java_implements " ItemInterface ")
(do
  (set BasicItem.java_interfaces (fn []
      [ItemInterface])))
(fn BasicItem._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.basicItemData (BasicItemData.getInstance))
  (if (= self.itemId nil)
    (do
      (set self.itemId nil)))
  (if (= self.number nil)
    (do
      (set self.number nil)))
  (if (= self.inBaskets nil)
    (do
      (set self.inBaskets nil)))
  (if (= self.weight nil)
    (do
      (set self.weight nil)))
  (if (= self.enabled nil)
    (do
      (set self.enabled nil)))
  (if (= self.newOrUsed nil)
    (do
      (set self.newOrUsed nil)))
  (if (= self.summary nil)
    (do
      (set self.summary nil)))
  (if (= self.distributor nil)
    (do
      (set self.distributor nil)))
  (if (= self.idUsedByDistributor nil)
    (do
      (set self.idUsedByDistributor nil)))
  (if (= self.producedBy nil)
    (do
      (set self.producedBy nil)))
  (if (= self.productionDate nil)
    (do
      (set self.productionDate nil)))
  (if (= self.startProductionDate nil)
    (do
      (set self.startProductionDate nil)))
  (if (= self.description nil)
    (do
      (set self.description nil)))
  (if (= self.keywords nil)
    (do
      (set self.keywords nil)))
  (if (= self.category nil)
    (do
      (set self.category nil)))
  (if (= self.type nil)
    (do
      (set self.type nil)))
  (if (= self.smallImage nil)
    (do
      (set self.smallImage nil)))
  (if (= self.mediumImage nil)
    (do
      (set self.mediumImage nil)))
  (if (= self.largeImage nil)
    (do
      (set self.largeImage nil)))
  (if (= self.price nil)
    (do
      (set self.price nil)))
  (if (= (. self "comment") nil)
    (do
      (tset self "comment" nil)))
  (if (= self.customs nil)
    (do
      (set self.customs nil)))
  (if (= self.downloads_pBasicItem nil)
    (do
      (set self.downloads_pBasicItem nil)))
  (if (= self.groups nil)
    (do
      (set self.groups nil)))
  (if (= self.options nil)
    (do
      (set self.options nil)))
  (if (= self.permissions nil)
    (do
      (set self.permissions nil)))
  (if (= self.specials nil)
    (do
      (set self.specials nil)))
  (if (= self.downloadable_pBasicItem nil)
    (do
      (set self.downloadable_pBasicItem false)))
  (if (= self.timeEntered nil)
    (do
      (set self.timeEntered nil)))
  (if (= self.lastModified nil)
    (do
      (set self.lastModified nil))))
(fn BasicItem._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (BasicItem._new1 self ...)) (= count 0)
    (do
      (BasicItem._new0 self ...))
    (do
      (error (.. "No constructor of BasicItem takes " (.. count " arguments")))
      (values))))
(fn BasicItem.new [...]
  (var self (setmetatable {} BasicItem))
  (BasicItem._jinit self ...)
  self)
(fn BasicItem._new1 [self itemHashMap]
  (BasicItem._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF self.commonStrings.START self "Constructor(HashMap)")))
  (set self.itemId (itemHashMap:get self.basicItemData.ID))
  (set self.number (itemHashMap:get self.basicItemData.NUMBER))
  (set self.inBaskets (itemHashMap:get self.basicItemData.INBASKETS))
  (set self.weight (itemHashMap:get self.basicItemData.WEIGHT))
  (set self.enabled (itemHashMap:get (. (EntryData.getInstance) "ENABLE")))
  (set self.newOrUsed (itemHashMap:get self.basicItemData.NEWORUSED))
  (set self.summary (itemHashMap:get self.basicItemData.SUMMARY))
  (set self.distributor (itemHashMap:get self.basicItemData.DISTRIBUTOR))
  (set self.idUsedByDistributor (itemHashMap:get self.basicItemData.IDUSEDBYDISTRIBUTOR))
  (set self.producedBy (itemHashMap:get self.basicItemData.PRODUCEDBY))
  (set self.productionDate (itemHashMap:get self.basicItemData.PRODUCTIONDATE))
  (set self.startProductionDate (itemHashMap:get self.basicItemData.STARTPRODUCTIONDATE))
  (set self.description (itemHashMap:get self.basicItemData.DESCRIPTION))
  (set self.keywords (itemHashMap:get self.basicItemData.KEYWORDS))
  (set self.category (itemHashMap:get self.basicItemData.CATEGORY))
  (set self.type (itemHashMap:get self.basicItemData.TYPE))
  (set self.smallImage (itemHashMap:get self.basicItemData.SMALLIMAGE))
  (set self.mediumImage (itemHashMap:get self.basicItemData.MEDIUMIMAGE))
  (set self.largeImage (itemHashMap:get self.basicItemData.LARGEIMAGE))
  (set self.timeEntered (itemHashMap:get (. (EntryData.getInstance) "TIMECREATED")))
  (set self.lastModified (itemHashMap:get (. (EntryData.getInstance) "LASTMODIFIED")))
  (set self.price (Money.new (itemHashMap:get self.basicItemData.PRICE)))
  (tset self "comment" (itemHashMap:get self.basicItemData.COMMENT))
  (set self.customs (itemHashMap:get self.basicItemData.CUSTOMS))
  (self:setDownloads (itemHashMap:get self.basicItemData.DOWNLOADS))
  (set self.groups (itemHashMap:get self.basicItemData.GROUPS))
  (set self.options (itemHashMap:get self.basicItemData.OPTIONS))
  (set self.permissions (itemHashMap:get self.basicItemData.PERMISSIONS))
  (set self.specials (itemHashMap:get self.basicItemData.SPECIALS))
  self)
(fn BasicItem._new0 [self]
  (BasicItem._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)))
  (var EMPTY (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.itemId (: (ProductIdGenerator.new) "getNext"))
  (set self.number (. (CommonPhoneStrings.getInstance) "ZERO"))
  (set self.inBaskets EMPTY)
  (set self.weight EMPTY)
  (set self.enabled EMPTY)
  (set self.newOrUsed EMPTY)
  (set self.summary EMPTY)
  (set self.distributor EMPTY)
  (set self.idUsedByDistributor EMPTY)
  (set self.producedBy EMPTY)
  (set self.productionDate EMPTY)
  (set self.startProductionDate EMPTY)
  (set self.description EMPTY)
  (set self.keywords EMPTY)
  (set self.category EMPTY)
  (set self.type EMPTY)
  (set self.smallImage EMPTY)
  (set self.mediumImage EMPTY)
  (set self.largeImage EMPTY)
  (set self.timeEntered EMPTY)
  (set self.lastModified EMPTY)
  (set self.price (Money.new))
  (tset self "comment" EMPTY)
  (set self.customs EMPTY)
  (self:setDownloads EMPTY)
  (set self.groups EMPTY)
  (set self.options EMPTY)
  (set self.permissions EMPTY)
  (set self.specials EMPTY)
  self)
(fn BasicItem.setId [self itemId]
  (set self.itemId itemId))
(fn BasicItem.setNumber [self number]
  (set self.number number))
(fn BasicItem.setInBaskets [self value]
  (set self.inBaskets value))
(fn BasicItem.setWeight [self value]
  (set self.weight value))
(fn BasicItem.setNewOrUsed [self value]
  (set self.newOrUsed value))
(fn BasicItem.setSummary [self value]
  (set self.summary value))
(fn BasicItem.setDistributor [self value]
  (set self.distributor value))
(fn BasicItem.setIdUsedByDistributor [self value]
  (set self.idUsedByDistributor value))
(fn BasicItem.setProducedBy [self value]
  (set self.producedBy value))
(fn BasicItem.setProductionDate [self value]
  (set self.productionDate value))
(fn BasicItem.setStartProductionDate [self value]
  (set self.startProductionDate value))
(fn BasicItem.setDescription [self value]
  (set self.description value))
(fn BasicItem.setKeywords [self value]
  (set self.keywords value))
(fn BasicItem.setCategory [self value]
  (set self.category value))
(fn BasicItem.setType [self value]
  (set self.type value))
(fn BasicItem.setSmallImage [self value]
  (set self.smallImage value))
(fn BasicItem.setMediumImage [self value]
  (set self.mediumImage value))
(fn BasicItem.setLargeImage [self value]
  (set self.largeImage value))
(fn BasicItem.setTimeEntered [self value]
  (set self.timeEntered value))
(fn BasicItem.setLastModified [self value]
  (set self.lastModified value))
(fn BasicItem.setPrice [self value]
  (set self.price value))
(fn BasicItem.setComment [self value]
  (tset self "comment" value))
(fn BasicItem.setCustoms [self value]
  (set self.customs value))
(fn BasicItem.setDownloads [self value]
  (set self.downloads_pBasicItem value)
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" self.downloads_pBasicItem)))
    (do
      (var downloadInteger ((. (require "java.lang.Integer") "valueOf") self.downloads_pBasicItem))
      (if (not (rawequal ((. (require "allbinary_java") "number_value") downloadInteger "intValue") 0))
        (do
          (self:setDownloadable true))))))
(fn BasicItem.setGroups [self value]
  (set self.groups value))
(fn BasicItem.setOptions [self value]
  (set self.options value))
(fn BasicItem.setPermissions [self value]
  (set self.permissions value))
(fn BasicItem.setSpecials [self value]
  (set self.specials value))
(fn BasicItem.setEnabled [self value]
  (set self.enabled value))
(fn BasicItem.getId [self]
  self.itemId)
(fn BasicItem.getNumber [self]
  self.number)
(fn BasicItem.getInBaskets [self]
  self.inBaskets)
(fn BasicItem.getWeight [self]
  self.weight)
(fn BasicItem.getNewOrUsed [self]
  self.newOrUsed)
(fn BasicItem.getSummary [self]
  self.summary)
(fn BasicItem.getDistributor [self]
  self.distributor)
(fn BasicItem.getIdUsedByDistributor [self]
  self.idUsedByDistributor)
(fn BasicItem.getProducedBy [self]
  self.producedBy)
(fn BasicItem.getProductionDate [self]
  self.productionDate)
(fn BasicItem.getStartProductionDate [self]
  self.startProductionDate)
(fn BasicItem.getDescription [self]
  self.description)
(fn BasicItem.getKeywords [self]
  self.keywords)
(fn BasicItem.getCategory [self]
  self.category)
(fn BasicItem.getType [self]
  self.type)
(fn BasicItem.getSmallImage [self]
  self.smallImage)
(fn BasicItem.getMediumImage [self]
  self.mediumImage)
(fn BasicItem.getLargeImage [self]
  self.largeImage)
(fn BasicItem.getTimeEntered [self]
  self.timeEntered)
(fn BasicItem.getLastModified [self]
  self.lastModified)
(fn BasicItem.getPrice [self]
  self.price)
(fn BasicItem.getComment [self]
  (. self "comment"))
(fn BasicItem.getCustoms [self]
  self.customs)
(fn BasicItem.getDownloads [self]
  self.downloads_pBasicItem)
(fn BasicItem.getGroups [self]
  self.groups)
(fn BasicItem.getOptions [self]
  self.options)
(fn BasicItem.getPermissions [self]
  self.permissions)
(fn BasicItem.getSpecials [self]
  self.specials)
(fn BasicItem.setDownloadable [self downloadable]
  (set self.downloadable_pBasicItem downloadable))
(fn BasicItem.isDownloadable [self]
  self.downloadable_pBasicItem)
(fn BasicItem.getEnabled [self]
  self.enabled)
(fn BasicItem.getTotal [self]
  (var itemTotal (Money.new self.price))
  (itemTotal:multiply ((. (require "allbinary_java") "number_value") self.number "intValue"))
  itemTotal)
(fn BasicItem.toHashMap [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF self.commonStrings.START self "toHashMap")))
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put self.basicItemData.ID self.itemId)
  (hashMap:put self.basicItemData.NUMBER self.number)
  (hashMap:put self.basicItemData.INBASKETS self.inBaskets)
  (hashMap:put self.basicItemData.WEIGHT self.weight)
  (hashMap:put (. (EntryData.getInstance) "ENABLE") self.enabled)
  (hashMap:put self.basicItemData.NEWORUSED self.newOrUsed)
  (hashMap:put self.basicItemData.SUMMARY self.summary)
  (hashMap:put self.basicItemData.DISTRIBUTOR self.distributor)
  (hashMap:put self.basicItemData.IDUSEDBYDISTRIBUTOR self.idUsedByDistributor)
  (hashMap:put self.basicItemData.PRODUCEDBY self.producedBy)
  (hashMap:put self.basicItemData.PRODUCTIONDATE self.productionDate)
  (hashMap:put self.basicItemData.STARTPRODUCTIONDATE self.startProductionDate)
  (hashMap:put self.basicItemData.DESCRIPTION self.description)
  (hashMap:put self.basicItemData.KEYWORDS self.keywords)
  (hashMap:put self.basicItemData.CATEGORY self.category)
  (hashMap:put self.basicItemData.TYPE self.type)
  (hashMap:put self.basicItemData.SMALLIMAGE self.smallImage)
  (hashMap:put self.basicItemData.MEDIUMIMAGE self.mediumImage)
  (hashMap:put self.basicItemData.LARGEIMAGE self.largeImage)
  (var calendar (Calendar.getInstance))
  (var time ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis)))
  (hashMap:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  (hashMap:put self.basicItemData.PRICE ((. (require "allbinary_java") "to_string") self.price))
  (hashMap:put self.basicItemData.COMMENT (. self "comment"))
  (hashMap:put self.basicItemData.CUSTOMS self.customs)
  (hashMap:put self.basicItemData.DOWNLOADS (self:getDownloads))
  (hashMap:put self.basicItemData.GROUPS self.groups)
  (hashMap:put self.basicItemData.OPTIONS self.options)
  (hashMap:put self.basicItemData.PERMISSIONS self.permissions)
  (hashMap:put self.basicItemData.SPECIALS self.specials)
  hashMap)
(fn BasicItem.toVector [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF self.commonStrings.START self "toVector")))
  (var values_jf (BasicArrayListD.new))
  (values_jf:add self.itemId)
  (values_jf:add self.number)
  (values_jf:add self.inBaskets)
  (values_jf:add self.weight)
  (values_jf:add self.enabled)
  (values_jf:add self.newOrUsed)
  (values_jf:add self.summary)
  (values_jf:add self.distributor)
  (values_jf:add self.idUsedByDistributor)
  (values_jf:add self.producedBy)
  (values_jf:add self.productionDate)
  (values_jf:add self.startProductionDate)
  (values_jf:add self.description)
  (values_jf:add self.keywords)
  (values_jf:add self.category)
  (values_jf:add self.type)
  (values_jf:add (self:getSmallImage))
  (values_jf:add (self:getMediumImage))
  (values_jf:add (self:getLargeImage))
  (var calendar (Calendar.getInstance))
  (var time ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis)))
  (values_jf:add time)
  (values_jf:add time)
  (values_jf:add ((. (require "allbinary_java") "to_string") self.price))
  (values_jf:add (. self "comment"))
  (values_jf:add self.customs)
  (values_jf:add (self:getDownloads))
  (values_jf:add self.groups)
  (values_jf:add self.options)
  (values_jf:add self.permissions)
  (values_jf:add self.specials)
  values_jf)
(fn BasicItem.getKey [self]
  (self:getId))
BasicItem

