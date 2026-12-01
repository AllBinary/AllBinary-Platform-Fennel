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
;; package org.allbinary.log
(var FileLog {})
(tset package.loaded "org.allbinary.log.FileLog" FileLog)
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
(var BufferedReader (java_lazy "java.io.BufferedReader"))
(var BufferedWriter (java_lazy "java.io.BufferedWriter"))
(var File (java_lazy "java.io.File"))
(var FileReader (java_lazy "java.io.FileReader"))
(var FileWriter (java_lazy "java.io.FileWriter"))
(var RandomAccessFile (java_lazy "java.io.RandomAccessFile"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LogFormatUtil (java_lazy "org.allbinary.logic.communication.log.LogFormatUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set FileLog.__index FileLog)
(set FileLog.className "FileLog")
(set FileLog.javaClassName "org.allbinary.log.FileLog")
(fn FileLog._jinit [self]
  self)
(fn FileLog.new [...]
  (var self (setmetatable {} FileLog))
  (FileLog._jinit self ...)
  self)
(fn FileLog.createLogFile []
  (var (try_ok try_error try_value) (pcall (fn []
      (set FileLog.logFile (File.new FileLog.logPath FileLog.fileName))
      (if (not FileLog.firstTime)
        (do
          (set FileLog.fileOut (BufferedWriter.new (FileWriter.new FileLog.logFile))))
        (do
          (set FileLog.firstTime false)
          (var raFile (RandomAccessFile.new FileLog.logFile "rw"))
          (raFile:seek (: raFile "length"))
          (set FileLog.fileOut (BufferedWriter.new (FileWriter.new (raFile:getFD))))))
      (var canWrite (FileLog.logFile:canWrite))
      (do
        (values "__jreturn" canWrite)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (print (.. ((. (require "allbinary_java") "to_string") "Error Creating Log: ") ((. (require "allbinary_java") "to_string") e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn FileLog.createLogFileBackup []
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringMaker (StringMaker.new))
      (set FileLog.logFileBak (File.new FileLog.logPath (tostring (: (: (stringMaker:append FileLog.backupFileName) "append" (. (CommonSeps.getInstance) "PERIOD")) "appendint" FileLog.backupIndex))))
      (while (FileLog.logFileBak:isFile)
        (set FileLog.backupIndex (+ FileLog.backupIndex 1))
        (stringMaker:delete 0 (: stringMaker "length"))
        (set FileLog.logFileBak (File.new FileLog.logPath (tostring (: (: (stringMaker:append FileLog.backupFileName) "append" (. (CommonSeps.getInstance) "PERIOD")) "appendint" FileLog.backupIndex)))))
      (var line "")
      (var tmpOut (BufferedWriter.new (FileWriter.new FileLog.logFileBak)))
      (var tmpIn (BufferedReader.new (FileReader.new FileLog.logFile)))
      (while (tmpIn:ready)
        (set line (tmpIn:readLine))
        (tmpOut:write line 0 (length line))
        (tmpOut:newLine))
      (tmpOut:flush)
      (tmpOut:close)
      (tmpIn:close)
      (FileLog.logFile:delete)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (print (.. ((. (require "allbinary_java") "to_string") "Error Creating Backup: ") ((. (require "allbinary_java") "to_string") e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn FileLog.put_j3_1 [specialMessage anyType functionName]
  (FileLog.put specialMessage anyType functionName nil))
(fn FileLog.put_j4_1 [specialMessage anyType functionName exception]
  (var specialMessage specialMessage)
  (var functionName functionName)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_24 false)
      (var jf_pack_24 nil)
      (if (rawequal FileLog.firstTime true)
        (do
          (FileLog.createLogFileBackup)
          (if (rawequal (FileLog.createLogFile) false)
            (do
              (do
                (set jf_ret_24 true) (set jf_pack_24 (table.pack "__jreturn" (tostring "Log File Creation Error"))))))))
      (if jf_ret_24 (if jf_pack_24 (table.unpack jf_pack_24 1 jf_pack_24.n))
        (do
        (var length_jf (: FileLog.logFile "length"))
        (if (> length_jf FileLog.logLength)
          (do
            (if (or (not (pick-values 1 (FileLog.createLogFileBackup))) (rawequal (FileLog.createLogFile) false))
              (do
                (do
                  (set jf_ret_24 true) (set jf_pack_24 (table.pack "__jreturn" (tostring "Couldn't Create a Backup file"))))))))
        (if jf_ret_24 (if jf_pack_24 (table.unpack jf_pack_24 1 jf_pack_24.n))
          (do
          (var className (tostring FileLog.stringUtil.NULL_STRING))
          (if (rawequal functionName nil)
            (do
              (set functionName (tostring FileLog.stringUtil.NULL_STRING))))
          (if (rawequal specialMessage nil)
            (do
              (set specialMessage (tostring FileLog.stringUtil.NULL_STRING))))
          (if (not (rawequal (or (. (getmetatable anyType) "javaClassName") (. (getmetatable anyType) "className")) nil))
            (do
              (set className (tostring (or (. (getmetatable anyType) "javaClassName") (. (getmetatable anyType) "className"))))))
          (var message (: (LogFormatUtil.getInstance) "get" className functionName specialMessage exception))
          (FileLog.fileOut:write message 0 (length message))
          (FileLog.fileOut:newLine)
          (FileLog.fileOut:flush)
          (do
            (values "__jreturn" (tostring (.. ((. (require "allbinary_java") "to_string") FileLog.ORG_ALLBINARY) ((. (require "allbinary_java") "to_string") message))))))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (tostring (.. ((. (require "allbinary_java") "to_string") "Error: ") ((. (require "allbinary_java") "to_string") e))))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn FileLog.put_j3_2 [specialMessage className functionName]
  (FileLog.put specialMessage className functionName nil))
(fn FileLog.put_j4_2 [specialMessage className functionName exception]
  (var specialMessage specialMessage)
  (var functionName functionName)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_27 false)
      (var jf_pack_27 nil)
      (if (rawequal FileLog.firstTime true)
        (do
          (FileLog.createLogFileBackup)
          (if (rawequal (FileLog.createLogFile) false)
            (do
              (do
                (set jf_ret_27 true) (set jf_pack_27 (table.pack "__jreturn" (tostring "Log File Creation Error"))))))))
      (if jf_ret_27 (if jf_pack_27 (table.unpack jf_pack_27 1 jf_pack_27.n))
        (do
        (var length_jf (: FileLog.logFile "length"))
        (if (> length_jf FileLog.logLength)
          (do
            (if (or (not (pick-values 1 (FileLog.createLogFileBackup))) (rawequal (FileLog.createLogFile) false))
              (do
                (do
                  (set jf_ret_27 true) (set jf_pack_27 (table.pack "__jreturn" (tostring "Couldn't Create a Backup file"))))))))
        (if jf_ret_27 (if jf_pack_27 (table.unpack jf_pack_27 1 jf_pack_27.n))
          (do
          (if (rawequal functionName nil)
            (do
              (set functionName (tostring FileLog.stringUtil.NULL_STRING))))
          (if (rawequal specialMessage nil)
            (do
              (set specialMessage (tostring FileLog.stringUtil.NULL_STRING))))
          (var message (: (LogFormatUtil.getInstance) "get" className functionName specialMessage exception))
          (FileLog.fileOut:write message 0 (length message))
          (FileLog.fileOut:newLine)
          (FileLog.fileOut:flush)
          (do
            (values "__jreturn" (tostring (.. ((. (require "allbinary_java") "to_string") FileLog.ORG_ALLBINARY) ((. (require "allbinary_java") "to_string") message))))))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (tostring (.. ((. (require "allbinary_java") "to_string") "Error: ") ((. (require "allbinary_java") "to_string") e))))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn FileLog.put [...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (FileLog.put_j3 ...))
    (do
      (if (= count 4)
        (do
          (FileLog.put_j4 ...))
        (do
          (error (.. "No method put takes " (.. count " arguments")))
          (values))))))
(set FileLog.put__jdispatcher FileLog.put)
(fn FileLog.put_j3 [...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (= (type java_a3) "string")))
    (do
      (FileLog.put_j3_2 ...))
    (do
      (FileLog.put_j3_1 ...))))
(fn FileLog.put_j4 [...]
  (var (java_a1 java_a2 java_a3 java_a4) ...)
  (if (and (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (= (type java_a3) "string"))) (or (= java_a4 nil) (java_is java_a4 "Exception")))
    (do
      (FileLog.put_j4_2 ...))
    (do
      (FileLog.put_j4_1 ...))))
(fn FileLog.getFilePath []
  (+ FileLog.logPath FileLog.fileName))
(set FileLog.stringUtil (StringUtil.getInstance))
(set FileLog.logLength 33000000)
(set FileLog.logPath "g:\\log\\")
(set FileLog.extension (tostring "dat"))
(set FileLog.fileName (tostring (.. ((. (require "allbinary_java") "to_string") "log.") ((. (require "allbinary_java") "to_string") FileLog.extension))))
(set FileLog.backupFileName (FileLog.fileName:concat ".bak"))
(set FileLog.ORG_ALLBINARY "org.allbinary: ")
(set FileLog.firstTime true)
(set FileLog.logFile (File.new FileLog.logPath FileLog.fileName))
(set FileLog.logFileBak nil)
(set FileLog.fileOut nil)
(set FileLog.backupIndex 0)
FileLog

