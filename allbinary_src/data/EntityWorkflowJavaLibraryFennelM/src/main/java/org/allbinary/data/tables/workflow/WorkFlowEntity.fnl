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
;; package org.allbinary.data.tables.workflow
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var WorkFlowEntity {})
(tset package.loaded "org.allbinary.data.tables.workflow.WorkFlowEntity" WorkFlowEntity)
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
(var DynamicObjectData (java_lazy "org.allbinary.business.DynamicObjectData"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserDbInitInfo (java_lazy "org.allbinary.business.init.db.UserDbInitInfo"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var DbWorkFlowFactory (java_lazy "org.allbinary.logic.control.workflow.DbWorkFlowFactory"))
(var WorkFlowData (java_lazy "org.allbinary.logic.control.workflow.WorkFlowData"))
(var WorkFlowInterface (java_lazy "org.allbinary.logic.control.workflow.WorkFlowInterface"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var WorkFlowEntityInterface (require "org.allbinary.data.tables.workflow.WorkFlowEntityInterface"))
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
(set WorkFlowEntity.__index WorkFlowEntity)
(set WorkFlowEntity.className "WorkFlowEntity")
(set WorkFlowEntity.javaClassName "org.allbinary.data.tables.workflow.WorkFlowEntity")
(setmetatable WorkFlowEntity {"__index" AbSqlBean})
(set WorkFlowEntity.java_implements " WorkFlowEntityInterface ")
(do
  (set WorkFlowEntity.java_interfaces (fn []
      [WorkFlowEntityInterface])))
(fn WorkFlowEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (set self.tableName "workflows")
  (set self.METHOD_GET "get()")
  (set self.METHOD_UPDATE "update"))
(fn WorkFlowEntity._jinit [self]
  (java_super_init AbSqlBean self (UserDbInitInfo.new))
  (WorkFlowEntity._init_fields self)
  (self:setTableName self.tableName)
  self)
(fn WorkFlowEntity.new [...]
  (var self (setmetatable {} WorkFlowEntity))
  (WorkFlowEntity._jinit self ...)
  self)
(fn WorkFlowEntity.insert [self values_jf]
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
  (java_overload WorkFlowEntity "insert" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn WorkFlowEntity.delete [self name storeName]
  (var (try_ok try_error try_value) (pcall (fn []
      (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
      (keysAndValues:put (. (WorkFlowData.getInstance) "NAME") name)
      (keysAndValues:put (. (StoreFrontData.getInstance) "NAME") storeName)
      ((java_super AbSqlBean "deleteWhere" 1) self keysAndValues)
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
  (java_overload WorkFlowEntity "delete" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))))))
(fn WorkFlowEntity.get_j2 [self name storeName]
  (var (try_ok try_error try_value) (pcall (fn []
      (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
      (keysAndValues:put (. (WorkFlowData.getInstance) "NAME") name)
      (keysAndValues:put (. (StoreFrontData.getInstance) "NAME") storeName)
      (var hashMap ((java_super AbSqlBean "getRow" 1) self keysAndValues))
      (do
        (values "__jreturn" (: (DbWorkFlowFactory.getInstance) "getInstance" self.abeClientInformation hashMap))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.METHOD_GET e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn WorkFlowEntity.get_j1 [self storeName]
  (var (try_ok try_error try_value) (pcall (fn []
      (var workFlowsVector (BasicArrayListD.new))
      (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
      (keysAndValues:put (. (StoreFrontData.getInstance) "NAME") storeName)
      (var hashMapVector ((java_super AbSqlBean "getRows" 1) self keysAndValues))
      (var size (hashMapVector:size))
      (for [i 0 (- size 1)]
        (var workFlowHashMap (hashMapVector:get i))
        (if (not (rawequal workFlowHashMap nil))
          (do
            (workFlowsVector:add (: (DbWorkFlowFactory.getInstance) "getInstance" self.abeClientInformation workFlowHashMap)))))
      (do
        (values "__jreturn" workFlowsVector)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.METHOD_GET e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn WorkFlowEntity.get [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:get_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:get_j1 ...))
        (do
          (var parent (. (getmetatable WorkFlowEntity) "__index"))
          (if parent.get
            (do
              (parent.get self ...))
            (do
              (error (.. "No method get takes " (.. count " arguments")))
              (values))))))))
(set WorkFlowEntity.get__jdispatcher WorkFlowEntity.get)
(fn WorkFlowEntity.update [self updatedValues]
  (var (try_ok try_error try_value) (pcall (fn []
      (var wherekeysAndValues (: (StdUtil.getInstance) "createHashMap"))
      (wherekeysAndValues:put (. (WorkFlowData.getInstance) "NAME") (updatedValues:get (. (WorkFlowData.getInstance) "NAME")))
      (wherekeysAndValues:put (. (StoreFrontData.getInstance) "NAME") (updatedValues:get (. (StoreFrontData.getInstance) "NAME")))
      ((java_super AbSqlBean "updateWhere" 2) self wherekeysAndValues updatedValues)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.METHOD_UPDATE e))))))
(do
  (java_overload WorkFlowEntity "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))))))
(fn WorkFlowEntity.createTableStatement [self]
  (var workFlowData (WorkFlowData.getInstance))
  (var stringBuffer (StringMaker.new))
  (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (stringBuffer:append self.sqlStrings.CREATE_TABLE) "append" self.tableName) "append" self.sqlStrings.START) "append" workFlowData.NAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (. (StoreFrontData.getInstance) "NAME")) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" DynamicObjectData.NAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" workFlowData.DATA) "append" self.sqlTypeStrings.BLOB_NOT_NULL) "append" (. (EntryData.getInstance) "TIMECREATED")) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" (. (EntryData.getInstance) "LASTMODIFIED")) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" self.sqlStrings.PRIMARY_KEY) "append" workFlowData.NAME) "append" self.sqlStrings.END)
  (tostring stringBuffer))
(java_overload WorkFlowEntity "createTableStatement" 0)
(fn WorkFlowEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload WorkFlowEntity "createTable" 0)
(fn WorkFlowEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload WorkFlowEntity "dropTable" 0)
WorkFlowEntity

