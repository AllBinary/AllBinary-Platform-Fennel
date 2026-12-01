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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ResultSet (java_lazy "java.sql.ResultSet"))
(var ResultSetMetaData (java_lazy "java.sql.ResultSetMetaData"))
(var Calendar (java_lazy "java.util.Calendar"))
(var Portion (java_lazy "org.allbinary.business.installer.Portion"))
(var AbFileOutputStream (java_lazy "org.allbinary.logic.io.AbFileOutputStream"))
(var BufferedLineReader (java_lazy "org.allbinary.logic.io.BufferedLineReader"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileUtil (java_lazy "org.allbinary.logic.io.file.FileUtil"))
(var Directory (java_lazy "org.allbinary.logic.io.file.directory.Directory"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var OutputStream (java_lazy "java.io.OutputStream"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
  (set self.logUtil (LogUtil.getInstance))
  (set self.EXTENSION ".adb")
  (set self.END "')\n")
  (set self.SAVING_BACKUP_PATH "Saving Backup: Path: ")
  (set self.FILE_LABEL " File: ")
  (set self.METHOD_RESTORE_TABLE "restoreTable()")
  (set self.METHOD_BACKUP_TABLE "backupTable()")
  (set self.METHOD_BACKUP_FILE "backupFile()")
  (set self.METHOD_GET_OUTPUT_STREAM "getOutputStream()")
  (set self.TABLE_CREATION_SUCCESS "Table Creation Successful: ")
  (set self.DROPPED_SUCCESS " Dropped Successfully")
  (set self.SAVING "Saving: ")
  (set self.APPENDING "Appending: ")
  (set self.TABLE_LABEL "Table: ")
  (set self.BACKUP_SUCCESS " Backup Success")
  (set self.ERROR_CREATING "Error Creating: ")
  (set self.TOTAL_LABEL " Total: ")
  (set self.SECTION_LABEL " Section: ")
  (set self.DASH " - ")
  (set self.PORTION_RESTORED " Portion Restored")
  (set self.specialCharArray ["\n" "\f" "\r"])
  (set self.NEW_LINE "\\n")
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
(fn AbSqlTableUtil.getOutputStream [self backupPath tableName]
  (var (try_ok try_error try_value) (pcall (fn []
      (var fileName (.. ((. (require "allbinary_java") "to_string") tableName) ((. (require "allbinary_java") "to_string") self.EXTENSION)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.SAVING) ((. (require "allbinary_java") "to_string") tableName)) self self.METHOD_GET_OUTPUT_STREAM)))
      (var backupFilePath (AbPath.new backupPath fileName))
      (var backupFile (AbFile.createAbFile backupFilePath))
      (if (backupFile:exists)
        (do
          (self:backupFile backupFilePath backupPath tableName)
          (backupFile:delete)))
      (backupFile:createNewFile)
      (var outputStream (AbFileOutputStream.new backupFile))
      (do
        (values "__jreturn" outputStream)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put "Create File" self self.METHOD_GET_OUTPUT_STREAM e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbSqlTableUtil.backupFile [self path backupPath tableName]
  (var (try_ok try_error try_value) (pcall (fn []
      (var calendar (Calendar.getInstance))
      (var timeLong (calendar:getTimeInMillis))
      (var time (tostring timeLong))
      (var stringBuffer (StringMaker.new))
      (var fileName (.. ((. (require "allbinary_java") "to_string") tableName) ((. (require "allbinary_java") "to_string") self.EXTENSION)))
      (stringBuffer:append backupPath)
      (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
      (stringBuffer:append time)
      (var backupAbPath (AbPath.new (tostring stringBuffer)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append self.SAVING_BACKUP_PATH)
          (stringBuffer:append (backupAbPath:toFileSystemString))
          (stringBuffer:append self.FILE_LABEL)
          (stringBuffer:append fileName)
          (self.logUtil:putF (tostring stringBuffer) self self.METHOD_BACKUP_FILE)))
      (Directory.create backupAbPath)
      (var backupFileBak (AbFile.createAbFile (backupAbPath:toFileSystemString)))
      (backupFileBak:createNewFile)
      (: (FileUtil.getInstance) "copy" path backupAbPath)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self self.METHOD_BACKUP_FILE e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbSqlTableUtil.convertNewLines [self value]
  (var stringBuffer (StringMaker.new))
  (var index 0)
  (var lastIndex 0)
  (var jf_brk_17 false)
  (while (and (not jf_brk_17) (< index (length value)))
    (set index (- (or (string.find value (. self.specialCharArray 1) (+ lastIndex 1) true) 0) 1))
    (if (not (rawequal index (- 1)))
      (do
        (var nextLine (string.sub value (+ lastIndex 1) (- index 1)))
        (stringBuffer:append nextLine)
        (stringBuffer:append self.NEW_LINE)
        (set lastIndex (+ index 1)))
      (do
        (set jf_brk_17 true))))
  (if (< lastIndex (length value))
    (do
      (stringBuffer:append (string.sub value (+ lastIndex 1) (length value)))))
  (tostring stringBuffer))
(fn AbSqlTableUtil.backupTable [self abSqlTable]
  (var tableName (abSqlTable:getTableName))
  (var (try_ok try_error try_value) (pcall (fn []
      (var count 0)
      (var sqlStatement (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.SELECT_ALL_FROM) ((. (require "allbinary_java") "to_string") tableName)))
      (var path (+ (URLGLOBALS.getMainPath) (. (PATH_GLOBALS.getInstance) "BACKUP_PATH")))
      (if (not (pick-values 1 (Directory.create (AbPath.new path))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.ERROR_CREATING) ((. (require "allbinary_java") "to_string") path)) self self.METHOD_BACKUP_TABLE)))))
      (var rset (abSqlTable:executeSQLStatement sqlStatement))
      (var rsmd (rset:getMetaData))
      (var colNum (rsmd:getColumnCount))
      (var QUERY_START (tostring (: (: (: ((. (require "java.lang.StringBuilder") "new")) "append" self.sqlStrings.INSERT_INTO) "append" tableName) "append" self.sqlStrings.VALUES)))
      (var stringBuffer (StringMaker.new))
      (var outputStream (self:getOutputStream path tableName))
      (while (rset:next)
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append QUERY_START)
        (for [i 1 (- colNum 1)]
          (var value (rset:getString i))
          (stringBuffer:append (self:convertNewLines value))
          (stringBuffer:append self.sqlStrings.SINGLE_QUOTE_COMMA_SEP))
        (stringBuffer:append (rset:getString colNum))
        (stringBuffer:append self.END)
        (var sqlStatementLine (tostring stringBuffer))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.APPENDING) ((. (require "allbinary_java") "to_string") sqlStatementLine)) self self.METHOD_BACKUP_TABLE)))
        (outputStream:write [(string.byte sqlStatementLine 1 (- 1))]))
      (: (StreamUtil.getInstance) "close" outputStream)
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") self.TABLE_LABEL) ((. (require "allbinary_java") "to_string") tableName))) ((. (require "allbinary_java") "to_string") self.BACKUP_SUCCESS)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put "Backup Table Failed\nSQL Statement" self self.METHOD_BACKUP_TABLE e)))
      (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") self.TABLE_LABEL) ((. (require "allbinary_java") "to_string") tableName))) ((. (require "allbinary_java") "to_string") " Backup Failed")))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbSqlTableUtil.restoreTable [self abSqlTable portion]
  (var tableName (abSqlTable:getTableName))
  (var (try_ok try_error try_value) (pcall (fn []
      (var path (+ (URLGLOBALS.getMainPath) (. (PATH_GLOBALS.getInstance) "BACKUP_PATH")))
      (var current ((. (require "allbinary_java") "number_value") (portion:getCurrent) "intValue"))
      (if (rawequal current 0)
        (do
          (if (Directory.create (AbPath.new path))
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
                (do
                  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.ERROR_CREATING) ((. (require "allbinary_java") "to_string") path)) self self.METHOD_RESTORE_TABLE)))))))
      (var backupFile (AbFile.createAbFile path (.. ((. (require "allbinary_java") "to_string") tableName) ((. (require "allbinary_java") "to_string") self.EXTENSION))))
      (var bufferedLineReader (BufferedLineReader.new backupFile))
      (var size (bufferedLineReader:getSize))
      (var section (+ (/ size ((. (require "allbinary_java") "number_value") (portion:getTotal) "intValue")) 1))
      (var start (* section current))
      (var end_ (+ start section))
      (if (> end_ size)
        (do
          (set end_ size)))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.TOTAL_LABEL)
      (stringBuffer:append size)
      (stringBuffer:append self.SECTION_LABEL)
      (stringBuffer:append start)
      (stringBuffer:append self.DASH)
      (stringBuffer:append end_)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (tostring stringBuffer) self self.METHOD_RESTORE_TABLE)))
      (bufferedLineReader:readUpToLines start)
      (var line self.stringUtil.EMPTY_STRING)
      (while (and (< (bufferedLineReader:getCurrent) end_) (bufferedLineReader:ready))
        (set line (bufferedLineReader:readLine))
        (if (> (length line) 1)
          (do
            (abSqlTable:executeSQLStatement line))))
      (stringBuffer:append self.commonSeps.SPACE)
      (stringBuffer:append self.TABLE_LABEL)
      (stringBuffer:append tableName)
      (stringBuffer:append self.PORTION_RESTORED)
      (do
        (values "__jreturn" (tostring stringBuffer))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put "Restore Table Failed\nSQL Statement" self self.METHOD_RESTORE_TABLE e)))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.TABLE_LABEL)
      (stringBuffer:append tableName)
      (stringBuffer:append " Restoration Failed")
      (tostring stringBuffer))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set AbSqlTableUtil.instance_f (AbSqlTableUtil.new))
AbSqlTableUtil

