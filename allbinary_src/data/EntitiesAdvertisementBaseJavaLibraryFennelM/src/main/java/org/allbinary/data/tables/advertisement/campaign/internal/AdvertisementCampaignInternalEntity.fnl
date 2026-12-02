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
;; package org.allbinary.data.tables.advertisement.campaign.internal
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AdvertisementCampaignInternalEntity {})
(tset package.loaded "org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntity" AdvertisementCampaignInternalEntity)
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
(var AdvertisementCampaign (java_lazy "org.allbinary.business.advertisement.campaign.AdvertisementCampaign"))
(var AdvertisementCampaignData (java_lazy "org.allbinary.business.advertisement.campaign.AdvertisementCampaignData"))
(var AdvertisementCampaignInterface (java_lazy "org.allbinary.business.advertisement.campaign.AdvertisementCampaignInterface"))
(var AdvertisementCampaigns (java_lazy "org.allbinary.business.advertisement.campaign.AdvertisementCampaigns"))
(var AdvertisementCampaignsInterface (java_lazy "org.allbinary.business.advertisement.campaign.AdvertisementCampaignsInterface"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserDbInitInfo (java_lazy "org.allbinary.business.init.db.UserDbInitInfo"))
(var TimeData (java_lazy "org.allbinary.business.time.TimeData"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AdvertisementCampaignInternalEntityInterface (require "org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntityInterface"))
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set AdvertisementCampaignInternalEntity.__index AdvertisementCampaignInternalEntity)
(set AdvertisementCampaignInternalEntity.className "AdvertisementCampaignInternalEntity")
(set AdvertisementCampaignInternalEntity.javaClassName "org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntity")
(setmetatable AdvertisementCampaignInternalEntity {"__index" AbSqlBean})
(set AdvertisementCampaignInternalEntity.java_implements " AdvertisementCampaignInternalEntityInterface ")
(do
  (set AdvertisementCampaignInternalEntity.java_interfaces (fn []
      [AdvertisementCampaignInternalEntityInterface])))
(fn AdvertisementCampaignInternalEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tableName "adCampaignInternal"))
(fn AdvertisementCampaignInternalEntity._jinit [self]
  (java_super_init AbSqlBean self (UserDbInitInfo.new))
  (AdvertisementCampaignInternalEntity._init_fields self)
  (self:setTableName self.tableName)
  self)
(fn AdvertisementCampaignInternalEntity.new [...]
  (var self (setmetatable {} AdvertisementCampaignInternalEntity))
  (AdvertisementCampaignInternalEntity._jinit self ...)
  self)
(fn AdvertisementCampaignInternalEntity.delete [self value]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super AbSqlBean "deleteWhere" 2) self (. (StoreFrontData.getInstance) "NAME") value)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self self.commonStrings.delete))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.delete e))))))
(do
  (java_overload AdvertisementCampaignInternalEntity "delete" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AdvertisementCampaignInternalEntity.getCampaignsInStore [self storeName]
  (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
  (keysAndValues:put (. (StoreFrontData.getInstance) "NAME") storeName)
  (var hashMapVector ((java_super AbSqlBean "getRows" 1) self keysAndValues))
  (var vector (BasicArrayListD.new))
  (var size (hashMapVector:size))
  (for [index 0 (- size 1)]
    (var hashMap (hashMapVector:get index))
    (if (not (rawequal hashMap nil))
      (do
        (vector:add (AdvertisementCampaign.new hashMap)))))
  (AdvertisementCampaigns.new vector))
(do
  (java_overload AdvertisementCampaignInternalEntity "getCampaignsInStore" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AdvertisementCampaignInternalEntity.get [self storeName name]
  (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
  (keysAndValues:put (. (StoreFrontData.getInstance) "NAME") storeName)
  (keysAndValues:put (. (AdvertisementCampaignData.getInstance) "NAME") name)
  (var hashMap ((java_super AbSqlBean "getRow" 1) self keysAndValues))
  (if (not (rawequal hashMap nil))
    (do
      (AdvertisementCampaign.new hashMap))
    (do
      nil)))
(do
  (java_overload AdvertisementCampaignInternalEntity "get" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))))))
(fn AdvertisementCampaignInternalEntity.update [self updatedValues]
  ((java_super AbSqlBean "updateWhere" 3) self (. (: (EntryData.getInstance) "getInstance") "ID") (updatedValues:get (. (: (EntryData.getInstance) "getInstance") "ID")) updatedValues)
  (values))
(do
  (java_overload AdvertisementCampaignInternalEntity "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))))))
(fn AdvertisementCampaignInternalEntity.createTableStatement [self]
  (var entryData (: (EntryData.getInstance) "getInstance"))
  (var advertisementCampaignData (AdvertisementCampaignData.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.CREATE_TABLE)
  (stringBuffer:append (self:getTableName))
  (stringBuffer:append self.sqlStrings.START)
  (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (stringBuffer:append entryData.ID) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" (. (StoreFrontData.getInstance) "NAME")) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" advertisementCampaignData.NAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" advertisementCampaignData.DESCRIPTION) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" advertisementCampaignData.CONFIG) "append" self.sqlTypeStrings.BLOB_NOT_NULL) "append" (. (TimeData.getInstance) "START")) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" (. (TimeData.getInstance) "END")) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" entryData.TIMECREATED) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" entryData.LASTMODIFIED) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" self.sqlStrings.PRIMARY_KEY) "append" entryData.ID) "append" self.sqlStrings.END)
  (tostring stringBuffer))
(java_overload AdvertisementCampaignInternalEntity "createTableStatement" 0)
(fn AdvertisementCampaignInternalEntity.createTable [self]
  (var returnStr ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
  returnStr)
(java_overload AdvertisementCampaignInternalEntity "createTable" 0)
(fn AdvertisementCampaignInternalEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload AdvertisementCampaignInternalEntity "dropTable" 0)
(fn AdvertisementCampaignInternalEntity.insert [self values_jf]
  ((java_super AbSqlBean "insert" 1) self values_jf)
  (values))
(do
  (java_overload AdvertisementCampaignInternalEntity "insert" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
AdvertisementCampaignInternalEntity

