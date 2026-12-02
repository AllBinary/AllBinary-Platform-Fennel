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
;; package org.allbinary.data.tables.user.commerce.inventory.item
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InventoryEntity {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity" InventoryEntity)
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
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var InventoryDbInitInfo (java_lazy "org.allbinary.business.init.db.InventoryDbInitInfo"))
(var BasicItem (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItem"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
(var MoneyException (java_lazy "org.allbinary.business.user.commerce.money.MoneyException"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var InventoryEntityInterface (require "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityInterface"))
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
(set InventoryEntity.__index InventoryEntity)
(set InventoryEntity.className "InventoryEntity")
(set InventoryEntity.javaClassName "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity")
(setmetatable InventoryEntity {"__index" AbSqlBean})
(set InventoryEntity.java_implements " InventoryEntityInterface ")
(do
  (set InventoryEntity.java_interfaces (fn []
      [InventoryEntityInterface])))
(fn InventoryEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicItemData (BasicItemData.getInstance))
  (set self.tableName "basicinventory"))
(fn InventoryEntity._jinit [self]
  (java_super_init AbSqlBean self (InventoryDbInitInfo.new))
  (InventoryEntity._init_fields self)
  (self:setTableName self.tableName)
  self)
(fn InventoryEntity.new [...]
  (var self (setmetatable {} InventoryEntity))
  (InventoryEntity._jinit self ...)
  self)
(fn InventoryEntity.insert [self values_jf]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super AbSqlBean "insert" 1) self values_jf)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self self.INSERT))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.INSERT e))))))
(do
  (java_overload InventoryEntity "insert" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn InventoryEntity.delete [self value]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super AbSqlBean "deleteWhere" 2) self self.basicItemData.ID value)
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
  (java_overload InventoryEntity "delete" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn InventoryEntity.getItems [self storeFrontInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Getting Items For: ") ((. (require "allbinary_java") "to_string") (storeFrontInterface:getName))) self "getItems")))
  (var itemVector (BasicArrayListD.new))
  (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
  (var itemHashMapVector ((java_super AbSqlBean "getRows" 1) self keysAndValues))
  (var size (itemHashMapVector:size))
  (for [i 0 (- size 1)]
    (var itemHashMap (itemHashMapVector:get i))
    (if (not (rawequal itemHashMap nil))
      (do
        (var category (itemHashMap:get self.basicItemData.CATEGORY))
        (if (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" category))) (= (string.sub category 1 (length (storeFrontInterface:getCategoryPath))) (storeFrontInterface:getCategoryPath)))
          (do
            (itemVector:add (BasicItem.new itemHashMap)))))))
  itemVector)
(do
  (java_overload InventoryEntity "getItems" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StoreFrontInterface"))))))
(fn InventoryEntity.getItem [self id]
  (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
  (keysAndValues:put self.basicItemData.ID id)
  (var itemHashMap ((java_super AbSqlBean "getRow" 1) self keysAndValues))
  (if (not (rawequal itemHashMap nil))
    (do
      (BasicItem.new itemHashMap))
    (do
      nil)))
(do
  (java_overload InventoryEntity "getItem" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn InventoryEntity.getWeight [self id]
  ((java_super AbSqlBean "getField" 3) self self.basicItemData.ID id self.basicItemData.WEIGHT))
(do
  (java_overload InventoryEntity "getWeight" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn InventoryEntity.createTableStatement [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.CREATE_TABLE)
  (stringBuffer:append self.tableName)
  (stringBuffer:append self.sqlStrings.START)
  (stringBuffer:append self.basicItemData.ID)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.basicItemData.NUMBER)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.basicItemData.INBASKETS)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.basicItemData.WEIGHT)
  (stringBuffer:append " VARCHAR(20) NOT NULL,")
  (stringBuffer:append (. (EntryData.getInstance) "ENABLE"))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.NEWORUSED)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.SUMMARY)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.DISTRIBUTOR)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.IDUSEDBYDISTRIBUTOR)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.PRODUCEDBY)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.PRODUCTIONDATE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.STARTPRODUCTIONDATE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.DESCRIPTION)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append self.basicItemData.KEYWORDS)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.CATEGORY)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.TYPE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.SMALLIMAGE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.MEDIUMIMAGE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.basicItemData.LARGEIMAGE)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (. (EntryData.getInstance) "LASTMODIFIED"))
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append (. (EntryData.getInstance) "TIMECREATED"))
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.basicItemData.PRICE)
  (stringBuffer:append " VARCHAR(20) NOT NULL,")
  (stringBuffer:append self.basicItemData.COMMENT)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append self.basicItemData.CUSTOMS)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.basicItemData.DOWNLOADS)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.basicItemData.GROUPS)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.basicItemData.OPTIONS)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.basicItemData.PERMISSIONS)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.basicItemData.SPECIALS)
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.sqlStrings.PRIMARY_KEY)
  (stringBuffer:append self.basicItemData.ID)
  (stringBuffer:append self.sqlStrings.END)
  (tostring stringBuffer))
(java_overload InventoryEntity "createTableStatement" 0)
(fn InventoryEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload InventoryEntity "createTable" 0)
(fn InventoryEntity.update [self updatedValues]
  ((java_super AbSqlBean "updateWhere" 3) self self.basicItemData.ID (updatedValues:get self.basicItemData.ID) updatedValues)
  (values))
(do
  (java_overload InventoryEntity "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))))))
(fn InventoryEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload InventoryEntity "dropTable" 0)
(fn InventoryEntity.deleteWhere [self key value]
  ((java_super AbSqlBean "deleteWhere" 2) self key value)
  (values))
(do
  (java_overload InventoryEntity "deleteWhere" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))))))
InventoryEntity

