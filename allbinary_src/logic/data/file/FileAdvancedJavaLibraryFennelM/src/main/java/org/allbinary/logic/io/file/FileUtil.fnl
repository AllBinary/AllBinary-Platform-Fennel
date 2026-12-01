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
;; package org.allbinary.logic.io.file
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var FileUtil {})
(tset package.loaded "org.allbinary.logic.io.file.FileUtil" FileUtil)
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
(var InputStream (java_lazy "java.io.InputStream"))
(var OutputStream (java_lazy "java.io.OutputStream"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var AbFileInputStream (java_lazy "org.allbinary.logic.io.AbFileInputStream"))
(var AbFileLocalInputStream (java_lazy "org.allbinary.logic.io.AbFileLocalInputStream"))
(var AbIOSystem (java_lazy "org.allbinary.logic.io.AbIOSystem"))
(var DataOutputStreamFactory (java_lazy "org.allbinary.logic.io.DataOutputStreamFactory"))
(var FileStreamFactory (java_lazy "org.allbinary.logic.io.FileStreamFactory"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var Directory (java_lazy "org.allbinary.logic.io.file.directory.Directory"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var File (java_lazy "java.io.File"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FilePathData (java_lazy "org.allbinary.logic.io.file.FilePathData"))
(var FileUtil2 (java_lazy "org.allbinary.logic.io.file.FileUtil2"))
(var FileWrapperUtil (java_lazy "org.allbinary.logic.io.file.FileWrapperUtil"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
(set FileUtil.__index FileUtil)
(set FileUtil.className "FileUtil")
(set FileUtil.javaClassName "org.allbinary.logic.io.file.FileUtil")
(fn FileUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.directory (Directory.getInstance))
  (set self.logConfigTypeFactory (LogConfigTypeFactory.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.streamUtil (StreamUtil.getInstance))
  (set self.WRITE_LABEL "Write file: ")
  (set self.DATA_LABEL " data: ")
  (set self.WRITE_METHOD "write"))
(fn FileUtil.getInstance []
  FileUtil.instance_f)
(fn FileUtil._jinit [self]
  (FileUtil._init_fields self)
  self)
(fn FileUtil.new [...]
  (var self (setmetatable {} FileUtil))
  (FileUtil._jinit self ...)
  self)
(fn FileUtil.write_j2_1 [self inputStream file]
  (var dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" file))
  (self:write inputStream dataOutputStream)
  (values))
(fn FileUtil.write_j2_2 [self inputStream dataOutputStream]
  (var dataOutputStream dataOutputStream)
  (var (try_ok try_error try_value) (pcall (fn []
      (set dataOutputStream (: (StreamUtil.getInstance) "get" inputStream dataOutputStream (java_typed_array "B" (java_new_array 0 16384))))
      (dataOutputStream:flush)
      (values))))
  (do
    (: (StreamUtil.getInstance) "close" dataOutputStream))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn FileUtil.write_j3 [self inputStream dataOutputStream buffer]
  (var dataOutputStream dataOutputStream)
  (var (try_ok try_error try_value) (pcall (fn []
      (set dataOutputStream (: (StreamUtil.getInstance) "get" inputStream dataOutputStream buffer))
      (dataOutputStream:flush)
      (values))))
  (do
    (: (StreamUtil.getInstance) "close" dataOutputStream))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn FileUtil.copy_j2_1 [self dataInputStream dataOutputStream]
  (var dataOutputStream dataOutputStream)
  (var (try_ok try_error try_value) (pcall (fn []
      (set dataOutputStream (: (StreamUtil.getInstance) "get" dataInputStream dataOutputStream (java_typed_array "B" (java_new_array 0 16384))))
      (dataOutputStream:flush)
      (values))))
  (do
    (: (StreamUtil.getInstance) "close" dataOutputStream)
    (: (StreamUtil.getInstance) "close" dataInputStream))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn FileUtil.fixPath [self file path realPath cloud]
  (var beginIndex (+ (: (file:getPath) "indexOf" cloud) (length cloud)))
  (var endIndex (: (file:getPath) "indexOf" (file:getName)))
  (var fixedPathString (.. ((. (require "allbinary_java") "to_string") (realPath:toFileSystemString)) ((. (require "allbinary_java") "to_string") (: (file:getPath) "substring" beginIndex endIndex))))
  (var fixedPath (AbPath.new fixedPathString (. (StringUtil.getInstance) "EMPTY_STRING")))
  (self.directory:create fixedPath)
  (var string_ (fixedPath:toFileSystemString))
  (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
    (do
      (self.logUtil:putF string_ self "fixPath")))
  (var outPath (AbPath.new string_ (file:getName)))
  outPath)
(fn FileUtil.copyToCloud_j4_1 [self file path realPath cloud]
  (self:copyToCloud file path realPath cloud false false)
  (values))
(fn FileUtil.copyToCloud_j6 [self file path realPath cloud overwriteNewer overwriteAll]
  (var (try_ok try_error try_value) (pcall (fn []
      (var outPath (self:fixPath file path realPath cloud))
      (var outFile (AbFile.createAbFileFromAbPath outPath))
      (if (not (pick-values 1 (self:copyPrepare file outFile overwriteNewer overwriteAll)))
        (do
          (do
            "__jreturn"))
        (do
          (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append "Out File: ")
              (stringBuffer:append (outFile:getPath))
              (stringBuffer:append " In File: ")
              (stringBuffer:append (file:getPath))
              (stringBuffer:append " to cloud.")
              (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) "copyToCloud")))
          (var dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" outFile))
          (var fileInputStream (AbFileLocalInputStream.new file))
          (self:copy fileInputStream dataOutputStream)
          (values))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILEERROR)
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Error Copying File File: ")
          (stringBuffer:append (tostring file))
          (stringBuffer:append " to cloud.")
          (self.logUtil:put (tostring stringBuffer) (FileUtil.getInstance) "copyToCloud" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn FileUtil.copyToCloud_j2 [self file outFile]
  (self:copyToCloud file outFile false false)
  (values))
(fn FileUtil.copyToCloud_j4_2 [self file outFile overwriteNewer overwriteAll]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (if (not (pick-values 1 (self:copyPrepare file outFile overwriteNewer overwriteAll)))
        (do
          (do
            "__jreturn"))
        (do
          (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
            (do
              (stringBuffer:delete 0 (: stringBuffer "length"))
              (stringBuffer:append "Out File: ")
              (stringBuffer:append (outFile:getPath))
              (stringBuffer:append " In File: ")
              (stringBuffer:append (file:getPath))
              (stringBuffer:append " to cloud.")
              (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) "copyToCloud")))
          (var dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" outFile))
          (var fileInputStream (AbFileLocalInputStream.new file))
          (self:copy fileInputStream dataOutputStream)
          (values))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILEERROR)
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Error Copying File File: ")
          (stringBuffer:append (tostring file))
          (stringBuffer:append " to cloud.")
          (self.logUtil:put (tostring stringBuffer) (FileUtil.getInstance) "copyToCloud" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn FileUtil.copyToCloud [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:copyToCloud_j4 ...))
    (do
      (if (= count 6)
        (do
          (self:copyToCloud_j6 ...))
        (do
          (if (= count 2)
            (do
              (self:copyToCloud_j2 ...))
            (do
              (error (.. "No method copyToCloud takes " (.. count " arguments")))
              (values))))))))
(set FileUtil.copyToCloud__jdispatcher FileUtil.copyToCloud)
(fn FileUtil.copyToCloud_j4 [self ...]
  (var (java_a1 java_a2 java_a3 java_a4) ...)
  (if (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AbFile"))) (or (= java_a2 nil) (java_is java_a2 "AbPath"))) (or (= java_a3 nil) (java_is java_a3 "AbPath"))) (or (= java_a4 nil) (= (type java_a4) "string")))
    (do
      (FileUtil.copyToCloud_j4_1 self ...))
    (do
      (FileUtil.copyToCloud_j4_2 self ...))))
(fn FileUtil.copyPrepare [self fromFile toFile overwriteNewer overwriteAll]
  (var jf_ret_42 false)
  (var jf_val_42 nil)
  (if (toFile:exists)
    (do
      (var stringBuffer (StringMaker.new))
      (if overwriteAll
        (do
          (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
            (do
              (stringBuffer:delete 0 (: stringBuffer "length"))
              (stringBuffer:append "Overwriting File: ")
              (stringBuffer:append (toFile:getPath))
              (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) "copyFile")))
          (toFile:delete)
          (toFile:createNewFile)) (and (< (toFile:lastModified) (fromFile:lastModified)) overwriteNewer)
        (do
          (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
            (do
              (stringBuffer:delete 0 (: stringBuffer "length"))
              (stringBuffer:append "Newer by: ")
              (stringBuffer:appendlong (java_int (- (fromFile:lastModified) (toFile:lastModified))))
              (stringBuffer:append "ms ")
              (stringBuffer:append "Copying File: ")
              (stringBuffer:append (toFile:getPath))
              (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) "copyFile")))
          (toFile:delete)
          (toFile:createNewFile))
        (do
          (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
            (do
              (stringBuffer:delete 0 (: stringBuffer "length"))
              (stringBuffer:append "File Already Exists")
              (if overwriteNewer
                (do
                  (stringBuffer:append " And Is Not Older"))
                (do
                  (stringBuffer:append " And Not A In Overwrite Mode")))
              (stringBuffer:append (. (CommonLabels.getInstance) "COLON_SEP"))
              (stringBuffer:append (toFile:getPath))
              (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) "copyFile")))
          (set jf_ret_42 true) (set jf_val_42 false))))
    (do
      (toFile:createNewFile)))
  (if jf_ret_42 jf_val_42
    (do
    true)))
(fn FileUtil.copyFile_j2 [self fromFile toFile]
  (self:copyFile fromFile toFile false false)
  (values))
(fn FileUtil.copyFile_j4 [self fromFile toFile overwriteNewer overwriteAll]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Copying ")
          (stringBuffer:appendlong (: fromFile "length"))
          (stringBuffer:append " bytes from File: ")
          (stringBuffer:append (fromFile:getPath))
          (stringBuffer:append " to: ")
          (stringBuffer:append (toFile:getPath))
          (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) "copyFile")))
      (if (not (pick-values 1 (self:copyPrepare fromFile toFile overwriteNewer overwriteAll)))
        (do
          (do
            "__jreturn"))
        (do
          (var dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" toFile))
          (var fileInputStream (AbFileInputStream.createFromAbFile fromFile))
          (self:copy fileInputStream dataOutputStream)
          (values))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILEERROR)
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Error Copying File fromFile: ")
          (stringBuffer:append (tostring fromFile))
          (stringBuffer:append " to: ")
          (stringBuffer:append (tostring toFile))
          (self.logUtil:put (tostring stringBuffer) (FileUtil.getInstance) "copyFile" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn FileUtil.copyFile [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:copyFile_j2 ...))
    (do
      (if (= count 4)
        (do
          (self:copyFile_j4 ...))
        (do
          (error (.. "No method copyFile takes " (.. count " arguments")))
          (values))))))
(set FileUtil.copyFile__jdispatcher FileUtil.copyFile)
(fn FileUtil.getNewDirectory [fromFile]
  (var newDirectory (fromFile:getPath))
  (var separatorChar (. (FilePathData.getInstance) "PATH_START"))
  (if (: (AbIOSystem.getInstance) "isType" "com.vobject.appengine.java.io")
    (do
      (set separatorChar (. (AbPathData.getInstance) "SEPARATOR"))))
  (var lastIndex (newDirectory:lastIndexOf separatorChar))
  (if (>= lastIndex (length newDirectory))
    (do
      (set newDirectory (string.sub newDirectory (+ 0 1) (- (length newDirectory) 1)))
      (set lastIndex (newDirectory:lastIndexOf separatorChar))))
  (string.sub newDirectory (+ lastIndex 1) (length newDirectory)))
(fn FileUtil.copyDirectoryPortion [self fromDirectoryAbPath toDirectoryAbPath overwriteNewer overwriteAll current total]
  (var file (AbFile.createAbFileFromAbPath fromDirectoryAbPath))
  (if (not (pick-values 1 (file:isDirectory)))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Not a directory: ") ((. (require "allbinary_java") "to_string") (file:getPath)))) 0)))
  (var fileList (self.directory:search file true))
  (var size (fileList:size))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Searched: ")
  (stringBuffer:append (file:getPath))
  (stringBuffer:append " Total: ")
  (stringBuffer:appendint size)
  (var portion (+ (java_idiv size total) 1))
  (var start (* portion current))
  (var end_ (+ start portion))
  (if (> end_ size)
    (do
      (set end_ size)))
  (stringBuffer:append " Section: ")
  (stringBuffer:appendint start)
  (stringBuffer:append " - ")
  (stringBuffer:appendint end_)
  (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
    (do
      (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) "copySomeFilesToDirectory()")))
  (var nextFile nil)
  (for [index start (- end_ 1)]
    (set nextFile (fileList:get index))
    (if (nextFile:isDirectory)
      nil
      (do
        (var path (: (AbPath.new (nextFile:getPath) (. (StringUtil.getInstance) "EMPTY_STRING")) "getPath"))
        (var beginIndex (: (fromDirectoryAbPath:getPath) "length"))
        (if (< (path:indexOf (URLGLOBALS.getWebappPath)) 0)
          (do
            (set beginIndex (- beginIndex (pick-values 1 (: (: (AbPath.new (URLGLOBALS.getWebappPath) (. (StringUtil.getInstance) "EMPTY_STRING")) "getPath") "length"))))))
        (var newPath (.. ((. (require "allbinary_java") "to_string") (toDirectoryAbPath:toFileSystemString)) ((. (require "allbinary_java") "to_string") (path:substring beginIndex))))
        (var toFile (AbFile.createAbFileFromAbPath (AbPath.new newPath (. (StringUtil.getInstance) "EMPTY_STRING"))))
        (self:copyFile nextFile toFile overwriteNewer overwriteAll)))))
(fn FileUtil.copyDirectory [self fromFile to]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Copying Directory from: ")
          (stringBuffer:append (fromFile:getPath))
          (stringBuffer:append " to: ")
          (stringBuffer:append (to:getPath))
          (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) "copyDirectory")))
      (var newDirectory (FileUtil.getNewDirectory fromFile))
      (var newDirectoryAbPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (+ (to:getPath) (. (AbPathData.getInstance) "SEPARATOR"))) ((. (require "allbinary_java") "to_string") newDirectory)) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (if (not (pick-values 1 (self.directory:create newDirectoryAbPath)))
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Failed to create directory: ") ((. (require "allbinary_java") "to_string") newDirectoryAbPath))) 0)))
      (var fileArray (FileWrapperUtil.wrapFiles (fromFile:listFiles)))
      (var size (or fileArray.n (length fileArray)))
      (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Copying ")
          (stringBuffer:appendint size)
          (stringBuffer:append " files from: ")
          (stringBuffer:append (fromFile:getPath))
          (stringBuffer:append " to: ")
          (stringBuffer:append (to:getPath))
          (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) "copyDirectory")))
      (var file nil)
      (for [index 0 (- size 1)]
        (set file (. fileArray (+ index 1)))
        (if (file:isFile)
          (do
            (self:copyFile file (AbFile.createAbFilePathAndName (tostring newDirectoryAbPath) (file:getName)))) (file:isDirectory)
          (do
            (self:copyDirectory file (AbFile.createAbFileFromAbPath newDirectoryAbPath)))
          (do
            (error ((. (require "java.lang.Exception") "new") "File Copy Error") 0)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILEERROR)
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Error Copying Directory fromFile: ")
          (stringBuffer:append (tostring fromFile))
          (stringBuffer:append " to: ")
          (stringBuffer:append (tostring to))
          (self.logUtil:put (tostring stringBuffer) (FileUtil.getInstance) "copyDirectory" e)))
      (error e 0))))
(fn FileUtil.copy_j2_2 [self fromAbPath to]
  (var COPY "copy")
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Copying AbPaths from: ")
          (stringBuffer:append (tostring fromAbPath))
          (stringBuffer:append " to: ")
          (stringBuffer:append (tostring to))
          (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) COPY)))
      (if (rawequal fromAbPath nil)
        (do
          (error ((. (require "java.lang.Exception") "new") "Cannot Copy From A Null Location") 0)))
      (if (rawequal to nil)
        (do
          (error ((. (require "java.lang.Exception") "new") "Cannot Copy To A Null Location") 0)))
      (var fromLocationFile (AbFile.createAbFileFromAbPath fromAbPath))
      (var toLocationFile (AbFile.createAbFileFromAbPath to))
      (if (fromLocationFile:isFile)
        (do
          (if (toLocationFile:isDirectory)
            (do
              (var file (AbFile.createAbFileWithChild toLocationFile (fromLocationFile:getName)))
              (self:copyFile fromLocationFile file)
              (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
                (do
                  (var stringBuffer (StringMaker.new))
                  (stringBuffer:append "Copied file=")
                  (stringBuffer:append (fromLocationFile:getName))
                  (stringBuffer:append " from: ")
                  (stringBuffer:append (fromLocationFile:getPath))
                  (stringBuffer:append " to: ")
                  (stringBuffer:append (toLocationFile:getPath))
                  (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) COPY))))
            (do
              (self:copyFile fromLocationFile toLocationFile)
              (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
                (do
                  (var stringBuffer (StringMaker.new))
                  (stringBuffer:append "Copied file with new name ")
                  (stringBuffer:append " from: ")
                  (stringBuffer:append (fromLocationFile:getPath))
                  (stringBuffer:append " to: ")
                  (stringBuffer:append (toLocationFile:getPath))
                  (self.logUtil:putF (tostring stringBuffer) (FileUtil.getInstance) COPY)))))) (and (fromLocationFile:isDirectory) (toLocationFile:isDirectory))
        (do
          (if (rawequal (: (fromAbPath:toFileSystemString) "charAt" (- (: (fromAbPath:toFileSystemString) "length") 1)) File.separatorChar)
            (do
              (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
                (do
                  (self.logUtil:putF "Copying subdirectories" (FileUtil.getInstance) COPY)))
              (var fileArray (FileWrapperUtil.wrapFiles (fromLocationFile:listFiles)))
              (for [index 0 (- (or fileArray.n (length fileArray)) 1)]
                (var file (. fileArray (+ index 1)))
                (if (file:isFile)
                  (do
                    (var aFile (AbFile.createAbFileWithChild toLocationFile (file:getName)))
                    (self:copyFile file aFile)) (file:isDirectory)
                  (do
                    (self:copyDirectory file toLocationFile))
                  (do
                    (error ((. (require "java.lang.Exception") "new") "File Copy Error") 0))))
              (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
                (do
                  (self.logUtil:putF "Copied subdirectories" (FileUtil.getInstance) COPY))))
            (do
              (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
                (do
                  (self.logUtil:putF "Copyinhg directory" (FileUtil.getInstance) COPY)))
              (self:copyDirectory fromLocationFile toLocationFile)
              (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILE)
                (do
                  (self.logUtil:putF "Copied directory" (FileUtil.getInstance) COPY)))))))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains self.logConfigTypeFactory.FILEERROR)
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Error Copying fromAbPath: ")
          (stringBuffer:append (tostring fromAbPath))
          (stringBuffer:append " to: ")
          (stringBuffer:append (tostring to))
          (self.logUtil:put (tostring stringBuffer) (FileUtil.getInstance) COPY e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn FileUtil.copy [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:copy_j2 ...))
    (do
      (error (.. "No method copy takes " (.. count " arguments")))
      (values))))
(set FileUtil.copy__jdispatcher FileUtil.copy)
(fn FileUtil.copy_j2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "AbFileInputStream"))) (or (= java_a2 nil) (java_is java_a2 "AbDataOutputStream")))
    (do
      (FileUtil.copy_j2_1 self ...))
    (do
      (FileUtil.copy_j2_2 self ...))))
(fn FileUtil.shouldSkip [self file skipFiles]
  (var jf_ret_58 false)
  (var jf_val_58 nil)
  (var size (or skipFiles.n (length skipFiles)))
  (var skipFile nil)
  (for [index 0 (- size 1) &until jf_ret_58]
    (set skipFile (. skipFiles (+ index 1)))
    (if (rawequal (: (file:getPath) "compareTo" skipFile) 0)
      (do
        (set jf_ret_58 true) (set jf_val_58 true))))
  (if jf_ret_58 jf_val_58
    (do
    false)))
(fn FileUtil.write_j2_3 [self filePath string_]
  (var dataOutputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (PreLogUtil.put (tostring (: (: (: (: (StringMaker.new) "append" self.WRITE_LABEL) "append" filePath) "append" self.DATA_LABEL) "append" string_)) self self.WRITE_METHOD)
      (var fileInputStreamFactory (FileStreamFactory.getInstance))
      (var fileOutputStream (fileInputStreamFactory:getFileOutputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") filePath))
      (set dataOutputStream (AbDataOutputStream.new fileOutputStream))
      (dataOutputStream:write [(string.byte string_ 1 (- 1))] 0 (length string_))
      (dataOutputStream:flush)
      (values))))
  (do
    (: (StreamUtil.getInstance) "close" dataOutputStream))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn FileUtil.write [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:write_j2 ...))
    (do
      (if (= count 3)
        (do
          (self:write_j3 ...))
        (do
          (error (.. "No method write takes " (.. count " arguments")))
          (values))))))
(set FileUtil.write__jdispatcher FileUtil.write)
(fn FileUtil.write_j2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "InputStream"))) (or (= java_a2 nil) (java_is java_a2 "AbFile")))
    (do
      (FileUtil.write_j2_1 self ...))
    (do
      (if (and (and true (or (= java_a1 nil) (java_is java_a1 "InputStream"))) (or (= java_a2 nil) (java_is java_a2 "AbDataOutputStream")))
        (do
          (FileUtil.write_j2_2 self ...))
        (do
          (FileUtil.write_j2_3 self ...))))))
(fn FileUtil.loadFileAsList [self file max byteArray1]
  (: (FileUtil2.getInstance) "loadFileAsList" file max byteArray1))
(set FileUtil.instance_f (FileUtil.new))
FileUtil

