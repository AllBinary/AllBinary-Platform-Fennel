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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AbSqlTableUtil {})
(tset package.loaded "org.allbinary.logic.communication.sql.AbSqlTableUtil" AbSqlTableUtil)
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
(set AbSqlTableUtil.__index AbSqlTableUtil)
(set AbSqlTableUtil.className "AbSqlTableUtil")
(set AbSqlTableUtil.javaClassName "org.allbinary.logic.communication.sql.AbSqlTableUtil")
(fn AbSqlTableUtil._init_fields [self]
  (set self.lockObject_pAbSqlTableUtil {})
  (set self.logUtil (LogUtil.getInstance))
  (set self.EXTENSION_pAbSqlTableUtil ".adb")
  (set self.END_pAbSqlTableUtil "')\n")
  (set self.SAVING_BACKUP_PATH_pAbSqlTableUtil "Saving Backup: Path: ")
  (set self.FILE_LABEL_pAbSqlTableUtil " File: ")
  (set self.METHOD_RESTORE_TABLE_pAbSqlTableUtil "restoreTable()")
  (set self.METHOD_BACKUP_TABLE_pAbSqlTableUtil "backupTable()")
  (set self.METHOD_BACKUP_FILE_pAbSqlTableUtil "backupFile()")
  (set self.METHOD_GET_OUTPUT_STREAM_pAbSqlTableUtil "getOutputStream()")
  (set self.TABLE_CREATION_SUCCESS_pAbSqlTableUtil "Table Creation Successful: ")
  (set self.DROPPED_SUCCESS_pAbSqlTableUtil " Dropped Successfully")
  (set self.SAVING_pAbSqlTableUtil "Saving: ")
  (set self.APPENDING_pAbSqlTableUtil "Appending: ")
  (set self.TABLE_LABEL_pAbSqlTableUtil "Table: ")
  (set self.BACKUP_SUCCESS_pAbSqlTableUtil " Backup Success")
  (set self.ERROR_CREATING_pAbSqlTableUtil "Error Creating: ")
  (set self.TOTAL_LABEL_pAbSqlTableUtil " Total: ")
  (set self.SECTION_LABEL_pAbSqlTableUtil " Section: ")
  (set self.DASH_pAbSqlTableUtil " - ")
  (set self.PORTION_RESTORED_pAbSqlTableUtil " Portion Restored")
  (set self.specialCharArray_pAbSqlTableUtil ["\n" "\f" "\r"])
  (set self.NEW_LINE_pAbSqlTableUtil "\\n")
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
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (do
    (if (= self.lockObject_pAbSqlTableUtil nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (var fileName (.. ((. (require "allbinary_java") "to_string") tableName) ((. (require "allbinary_java") "to_string") self.EXTENSION_pAbSqlTableUtil)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.SAVING_pAbSqlTableUtil) ((. (require "allbinary_java") "to_string") tableName)) self self.METHOD_GET_OUTPUT_STREAM_pAbSqlTableUtil)))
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
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
              (do
                (self.logUtil:put "Create File" self self.METHOD_GET_OUTPUT_STREAM_pAbSqlTableUtil e)))
            (set jf_ret_19 true) (set jf_val_19 nil)))))
    (if jf_ret_19 jf_val_19
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(fn AbSqlTableUtil.backupFile [self path backupPath tableName]
  (var jf_ret_21 false)
  (var jf_val_21 nil)
  (do
    (if (= self.lockObject_pAbSqlTableUtil nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (var calendar (Calendar.getInstance))
      (var timeLong (calendar:getTimeInMillis))
      (var time ((. (require "allbinary_java") "to_string") timeLong))
      (var stringBuffer (StringMaker.new))
      (var fileName (.. ((. (require "allbinary_java") "to_string") tableName) ((. (require "allbinary_java") "to_string") self.EXTENSION_pAbSqlTableUtil)))
      (stringBuffer:append backupPath)
      (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
      (stringBuffer:append time)
      (var backupAbPath (AbPath.new ((. (require "allbinary_java") "to_string") stringBuffer)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append self.SAVING_BACKUP_PATH_pAbSqlTableUtil)
          (stringBuffer:append (backupAbPath:toFileSystemString))
          (stringBuffer:append self.FILE_LABEL_pAbSqlTableUtil)
          (stringBuffer:append fileName)
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.METHOD_BACKUP_FILE_pAbSqlTableUtil)))
      (Directory.create backupAbPath)
      (var backupFileBak (AbFile.createAbFile (backupAbPath:toFileSystemString)))
      (backupFileBak:createNewFile)
      (: (FileUtil.getInstance) "copy" path backupAbPath)
      (do
        (values "__jreturn" true)))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
              (do
                (self.logUtil:put self.commonStrings.EXCEPTION self self.METHOD_BACKUP_FILE_pAbSqlTableUtil e)))
            (set jf_ret_21 true) (set jf_val_21 false)))))
    (if jf_ret_21 jf_val_21
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(fn AbSqlTableUtil.convertNewLines [self value]
  (var stringBuffer (StringMaker.new))
  (var index 0)
  (var lastIndex 0)
  (var jf_brk_24 false)
  (while (and (not jf_brk_24) (< index (length value)))
    (set index (- (or (string.find value (. self.specialCharArray_pAbSqlTableUtil 1) (+ lastIndex 1) true) 0) 1))
    (if (not (rawequal index (- 1)))
      (do
        (var nextLine (string.sub value (+ lastIndex 1) (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
        (stringBuffer:append nextLine)
        (stringBuffer:append self.NEW_LINE_pAbSqlTableUtil)
        (set lastIndex (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (do
        (set jf_brk_24 true))))
  (if (< lastIndex (length value))
    (do
      (stringBuffer:append (string.sub value (+ lastIndex 1) (length value)))))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn AbSqlTableUtil.backupTable [self abSqlTable]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (do
    (if (= self.lockObject_pAbSqlTableUtil nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var tableName (abSqlTable:getTableName))
    (var (try_ok try_error try_value) (pcall (fn []
      (var count 0)
      (var sqlStatement (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.SELECT_ALL_FROM) ((. (require "allbinary_java") "to_string") tableName)))
      (var path (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) ((. (require "allbinary_java") "to_string") (. (PATH_GLOBALS.getInstance) "BACKUP_PATH"))))
      (if (not (pick-values 1 (Directory.create (AbPath.new path))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.ERROR_CREATING_pAbSqlTableUtil) ((. (require "allbinary_java") "to_string") path)) self self.METHOD_BACKUP_TABLE_pAbSqlTableUtil)))))
      (var rset (abSqlTable:executeSQLStatement sqlStatement))
      (var rsmd (rset:getMetaData))
      (var colNum (rsmd:getColumnCount))
      (var QUERY_START ((. (require "allbinary_java") "to_string") (: (: (: ((. (require "java.lang.StringBuilder") "new")) "append" self.sqlStrings.INSERT_INTO) "append" tableName) "append" self.sqlStrings.VALUES)))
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
        (stringBuffer:append self.END_pAbSqlTableUtil)
        (var sqlStatementLine ((. (require "allbinary_java") "to_string") stringBuffer))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.APPENDING_pAbSqlTableUtil) ((. (require "allbinary_java") "to_string") sqlStatementLine)) self self.METHOD_BACKUP_TABLE_pAbSqlTableUtil)))
        (outputStream:write [(string.byte sqlStatementLine 1 (- 1))]))
      (: (StreamUtil.getInstance) "close" outputStream)
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") self.TABLE_LABEL_pAbSqlTableUtil) (.. ((. (require "allbinary_java") "to_string") tableName) ((. (require "allbinary_java") "to_string") self.BACKUP_SUCCESS_pAbSqlTableUtil))))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
              (do
                (self.logUtil:put "Backup Table Failed\nSQL Statement" self self.METHOD_BACKUP_TABLE_pAbSqlTableUtil e)))
            (set jf_ret_25 true) (set jf_val_25 (.. ((. (require "allbinary_java") "to_string") self.TABLE_LABEL_pAbSqlTableUtil) (.. ((. (require "allbinary_java") "to_string") tableName) " Backup Failed")))))))
    (if jf_ret_25 jf_val_25
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(fn AbSqlTableUtil.restoreTable [self abSqlTable portion]
  (var jf_ret_29 false)
  (var jf_pack_29 nil)
  (do
    (if (= self.lockObject_pAbSqlTableUtil nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var tableName (abSqlTable:getTableName))
    (var (try_ok try_error try_value) (pcall (fn []
      (var path (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) ((. (require "allbinary_java") "to_string") (. (PATH_GLOBALS.getInstance) "BACKUP_PATH"))))
      (var current ((. (require "allbinary_java") "number_value") (portion:getCurrent) "intValue"))
      (if (rawequal current 0)
        (do
          (if (Directory.create (AbPath.new path))
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
                (do
                  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.ERROR_CREATING_pAbSqlTableUtil) ((. (require "allbinary_java") "to_string") path)) self self.METHOD_RESTORE_TABLE_pAbSqlTableUtil)))))))
      (var backupFile (AbFile.createAbFile path (.. ((. (require "allbinary_java") "to_string") tableName) ((. (require "allbinary_java") "to_string") self.EXTENSION_pAbSqlTableUtil))))
      (var bufferedLineReader (BufferedLineReader.new backupFile))
      (var size (bufferedLineReader:getSize))
      (var section (+ (java_ldiv size ((. (require "allbinary_java") "number_value") (portion:getTotal) "intValue")) 1))
      (var start (* section current))
      (var end_ (+ start section))
      (if (> end_ size)
        (do
          (set end_ size)))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.TOTAL_LABEL_pAbSqlTableUtil)
      (stringBuffer:append size)
      (stringBuffer:append self.SECTION_LABEL_pAbSqlTableUtil)
      (stringBuffer:append start)
      (stringBuffer:append self.DASH_pAbSqlTableUtil)
      (stringBuffer:append end_)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.METHOD_RESTORE_TABLE_pAbSqlTableUtil)))
      (bufferedLineReader:readUpToLines start)
      (var line self.stringUtil.EMPTY_STRING)
      (while (and (< (bufferedLineReader:getCurrent) end_) (bufferedLineReader:ready))
        (set line (bufferedLineReader:readLine))
        (if (> (length line) 1)
          (do
            (abSqlTable:executeSQLStatement line))))
      (stringBuffer:append self.commonSeps.SPACE)
      (stringBuffer:append self.TABLE_LABEL_pAbSqlTableUtil)
      (stringBuffer:append tableName)
      (stringBuffer:append self.PORTION_RESTORED_pAbSqlTableUtil)
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") stringBuffer))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
              (do
                (self.logUtil:put "Restore Table Failed\nSQL Statement" self self.METHOD_RESTORE_TABLE_pAbSqlTableUtil e)))
            (var stringBuffer (StringMaker.new))
            (stringBuffer:append self.TABLE_LABEL_pAbSqlTableUtil)
            (stringBuffer:append tableName)
            (stringBuffer:append " Restoration Failed")
            (set jf_ret_29 true) (set jf_pack_29 (table.pack ((. (require "allbinary_java") "to_string") stringBuffer)))))))
    (if jf_ret_29 (if jf_pack_29 (table.unpack jf_pack_29 1 jf_pack_29.n))
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(set AbSqlTableUtil.instance_f (AbSqlTableUtil.new))
AbSqlTableUtil

