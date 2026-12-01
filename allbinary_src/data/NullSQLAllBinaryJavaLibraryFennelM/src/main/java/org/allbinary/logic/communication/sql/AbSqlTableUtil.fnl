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
;; package org.allbinary.logic.communication.sql
(var AbSqlTableUtil {})
(tset package.loaded "org.allbinary.logic.communication.sql.AbSqlTableUtil" AbSqlTableUtil)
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
(var Portion (java_lazy "org.allbinary.business.installer.Portion"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AbSqlTable (java_lazy "org.allbinary.logic.communication.sql.AbSqlTable"))
(var SqlStrings (java_lazy "org.allbinary.logic.communication.sql.SqlStrings"))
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
(set AbSqlTableUtil.__index AbSqlTableUtil)
(set AbSqlTableUtil.className "AbSqlTableUtil")
(set AbSqlTableUtil.javaClassName "org.allbinary.logic.communication.sql.AbSqlTableUtil")
(fn AbSqlTableUtil._init_fields [self]
  (set self.TABLE_LABEL "Table: ")
  (set self.stringUtil (StringUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.sqlStrings (SqlStrings.getInstance)))
(fn AbSqlTableUtil._jinit [self]
  (AbSqlTableUtil._init_fields self)
  self)
(fn AbSqlTableUtil.new []
  (AbSqlTableUtil._jinit (setmetatable {} AbSqlTableUtil)))
(fn AbSqlTableUtil.getInstance []
  AbSqlTableUtil.instance_f)
(fn AbSqlTableUtil.backupTable [self abSqlTable]
  (var tableName (abSqlTable:getTableName))
  (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") self.TABLE_LABEL) ((. (require "allbinary_java") "to_string") tableName))) ((. (require "allbinary_java") "to_string") " Backup Failed")))
(fn AbSqlTableUtil.restoreTable [self abSqlTable portion]
  (var tableName (abSqlTable:getTableName))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.TABLE_LABEL)
  (stringBuffer:append tableName)
  (stringBuffer:append " Restoration Failed")
  (tostring stringBuffer))
(set AbSqlTableUtil.instance_f (AbSqlTableUtil.new))
AbSqlTableUtil

