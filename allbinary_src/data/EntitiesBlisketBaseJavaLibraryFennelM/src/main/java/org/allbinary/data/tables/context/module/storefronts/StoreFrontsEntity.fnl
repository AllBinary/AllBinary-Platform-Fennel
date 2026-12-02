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
;; package org.allbinary.data.tables.context.module.storefronts
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var StoreFrontsEntity {})
(tset package.loaded "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity" StoreFrontsEntity)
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
(var StoreFront (java_lazy "org.allbinary.business.context.modules.storefront.StoreFront"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserDbInitInfo (java_lazy "org.allbinary.business.init.db.UserDbInitInfo"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var StoreFrontsEntityInterface (require "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityInterface"))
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
(set StoreFrontsEntity.__index StoreFrontsEntity)
(set StoreFrontsEntity.className "StoreFrontsEntity")
(set StoreFrontsEntity.javaClassName "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity")
(setmetatable StoreFrontsEntity {"__index" AbSqlBean})
(set StoreFrontsEntity.java_implements " StoreFrontsEntityInterface ")
(do
  (set StoreFrontsEntity.java_interfaces (fn []
      [StoreFrontsEntityInterface])))
(fn StoreFrontsEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tableName "storefronts"))
(fn StoreFrontsEntity._jinit [self]
  (java_super_init AbSqlBean self (UserDbInitInfo.new))
  (StoreFrontsEntity._init_fields self)
  (self:setTableName self.tableName)
  self)
(fn StoreFrontsEntity.new [...]
  (var self (setmetatable {} StoreFrontsEntity))
  (StoreFrontsEntity._jinit self ...)
  self)
(fn StoreFrontsEntity.insert [self values_jf]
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
  (java_overload StoreFrontsEntity "insert" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn StoreFrontsEntity.delete [self value]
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
  (java_overload StoreFrontsEntity "delete" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn StoreFrontsEntity.getStoreFrontInterface [self name]
  (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
  (keysAndValues:put (. (StoreFrontData.getInstance) "NAME") name)
  (var storeHashMap ((java_super AbSqlBean "getRow" 1) self keysAndValues))
  (if (not (rawequal storeHashMap nil))
    (do
      (StoreFront.new storeHashMap))
    (do
      (StoreFront.new))))
(do
  (java_overload StoreFrontsEntity "getStoreFrontInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn StoreFrontsEntity.getStoreFrontNames [self]
  (var storeFrontNames ((java_super AbSqlBean "getColumn" 1) self (. (StoreFrontData.getInstance) "NAME")))
  storeFrontNames)
(java_overload StoreFrontsEntity "getStoreFrontNames" 0)
(fn StoreFrontsEntity.update [self updatedValues]
  ((java_super AbSqlBean "updateWhere" 3) self (. (StoreFrontData.getInstance) "NAME") (updatedValues:get (. (StoreFrontData.getInstance) "NAME")) updatedValues)
  (values))
(do
  (java_overload StoreFrontsEntity "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))))))
(fn StoreFrontsEntity.createTableStatement [self]
  (var storeFrontData (StoreFrontData.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.CREATE_TABLE)
  (stringBuffer:append self.tableName)
  (stringBuffer:append self.sqlStrings.START)
  (stringBuffer:append storeFrontData.NAME)
  (stringBuffer:append self.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.HOMEHOSTNAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.HOMEHOSTNAMEPATH)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.HOSTNAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.HOSTNAMEPATH)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.TESTHOMEHOSTNAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.TESTHOMEHOSTNAMEPATH)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.TESTHOSTNAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.TESTHOSTNAMEPATH)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.IMAGEPATH)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.STATICPATH)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.CATEGORYPATH)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.INVENTORYCONTROL)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.CONFIGURATION)
  (stringBuffer:append self.sqlTypeStrings.BLOB_NOT_NULL)
  (stringBuffer:append storeFrontData.SUBSTORES)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.TAGLOCATION)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.PACKAGELOCATION)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.FTP)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.FTPPATH)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.FTPUSERNAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.FTPPASSWORD)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.TESTFTP)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.TESTFTPPATH)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.TESTFTPUSERNAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append storeFrontData.TESTFTPPASSWORD)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (. (EntryData.getInstance) "TIMECREATED"))
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append (. (: (EntryData.getInstance) "getInstance") "LASTMODIFIED"))
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.sqlStrings.PRIMARY_KEY)
  (stringBuffer:append storeFrontData.NAME)
  (stringBuffer:append self.sqlStrings.END)
  (tostring stringBuffer))
(java_overload StoreFrontsEntity "createTableStatement" 0)
(fn StoreFrontsEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload StoreFrontsEntity "createTable" 0)
(fn StoreFrontsEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload StoreFrontsEntity "dropTable" 0)
StoreFrontsEntity

