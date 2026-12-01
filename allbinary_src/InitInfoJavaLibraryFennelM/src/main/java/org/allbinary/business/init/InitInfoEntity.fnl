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
;; package org.allbinary.business.init
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InitInfoEntity {})
(tset package.loaded "org.allbinary.business.init.InitInfoEntity" InitInfoEntity)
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
(var UserDbInitInfo (java_lazy "org.allbinary.business.init.db.UserDbInitInfo"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var InitSql (require "org.allbinary.business.init.InitSql"))
(var InitInfo (java_lazy "org.allbinary.business.init.InitInfo"))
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
(set InitInfoEntity.__index InitInfoEntity)
(set InitInfoEntity.className "InitInfoEntity")
(set InitInfoEntity.javaClassName "org.allbinary.business.init.InitInfoEntity")
(setmetatable InitInfoEntity {"__index" InitSql})
(fn InitInfoEntity._init_fields [self]
  (set self.NAME "InitInfoEntity")
  (set self.NOTHING "NOTHING")
  (set self.tableName "initdata")
  (if (= self.tableData nil)
    (do
      (set self.tableData nil)))
  (set self.NOT_IN_DB "Not In DB")
  (set self.METHOD_GET "get()")
  (set self.METHOD_IS "is()")
  (set self.METHOD_ADD "add()")
  (set self.CREATED_SUCCESS " Created Successfully")
  (set self.FAILED_TO_CREATE "Failed to create "))
(fn InitInfoEntity._jinit [self]
  (java_super_init InitSql self (UserDbInitInfo.new))
  (InitInfoEntity._init_fields self)
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.CREATE_TABLE)
  (stringBuffer:append self.tableName)
  (stringBuffer:append self.sqlStrings.START)
  (stringBuffer:append self.NOTHING)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (. (InitInfo.getInstance) "TESTING"))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (. (InitInfo.getInstance) "TESTHTMLPATH"))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (. (InitInfo.getInstance) "MAINPATH"))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append self.sqlStrings.PRIMARY_KEY)
  (stringBuffer:append self.NOTHING)
  (stringBuffer:append self.sqlStrings.END)
  (set self.tableData (tostring stringBuffer))
  (self:setTable self.tableName)
  self)
(fn InitInfoEntity.new [...]
  (var self (setmetatable {} InitInfoEntity))
  (InitInfoEntity._jinit self ...)
  self)
(fn InitInfoEntity.get [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var keyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (keyAndValue:put self.NOTHING self.NOTHING)
      (var hashMap (self:getRow keyAndValue))
      (if (not (rawequal hashMap nil))
        (do
          (: (InitInfo.getInstance) "set" hashMap)
          (do
            (values "__jreturn" true)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
            (do
              (PreLogUtil.put self.NOT_IN_DB self.NAME self.METHOD_GET)))
          (do
            (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
        (do
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.NAME self.METHOD_GET e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload InitInfoEntity "get" 0)
(fn InitInfoEntity.is [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var keyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (keyAndValue:put self.NOTHING self.NOTHING)
      (var hashMap (self:getRow keyAndValue))
      (if (not (rawequal hashMap nil))
        (do
          (do
            (values "__jreturn" true)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
            (do
              (PreLogUtil.put self.NOT_IN_DB self.NAME self.METHOD_IS)))
          (do
            (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
        (do
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.NAME self.METHOD_IS e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload InitInfoEntity "is" 0)
(fn InitInfoEntity.update [self]
  (self:updateWhere self.NOTHING self.NOTHING (: (InitInfo.getInstance) "toHashMap"))
  (values))
(java_overload InitInfoEntity "update" 0)
(fn InitInfoEntity.add [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var values_jf (BasicArrayListD.new))
      (values_jf:add self.NOTHING)
      (values_jf:add (: (InitInfo.getInstance) "getTesting"))
      (values_jf:add (: (InitInfo.getInstance) "getTestHtmlPath"))
      (values_jf:add (: (InitInfo.getInstance) "getMainPath"))
      (self:insert values_jf)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
        (do
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.NAME self.METHOD_ADD e))))))
(java_overload InitInfoEntity "add" 0)
(fn InitInfoEntity.createTable [self]
  (if ((java_super InitSql "createTable" 1) self self.tableData)
    (do
      (.. ((. (require "allbinary_java") "to_string") self.tableName) ((. (require "allbinary_java") "to_string") self.CREATED_SUCCESS)))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.FAILED_TO_CREATE)
      (stringBuffer:append self.tableData)
      (stringBuffer:append (. (AbPathData.getInstance) "EXTENSION_SEP"))
      (tostring stringBuffer))))
(java_overload InitInfoEntity "createTable" 0)
InitInfoEntity

