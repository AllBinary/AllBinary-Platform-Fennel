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
;; package org.allbinary.business.backup
(var BlisketBackupFactory {})
(tset package.loaded "org.allbinary.business.backup.BlisketBackupFactory" BlisketBackupFactory)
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
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var StoreFrontsEntity (java_lazy "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity"))
(var StoreFrontsEntityFactory (java_lazy "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory"))
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var Directory (java_lazy "org.allbinary.logic.io.file.directory.Directory"))
(var ZipFileUtil (java_lazy "org.allbinary.logic.io.file.zip.ZipFileUtil"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set BlisketBackupFactory.__index BlisketBackupFactory)
(set BlisketBackupFactory.className "BlisketBackupFactory")
(set BlisketBackupFactory.javaClassName "org.allbinary.business.backup.BlisketBackupFactory")
(fn BlisketBackupFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.stringUtil_pBlisketBackupFactory (StringUtil.getInstance))
  (set self.commonStrings_pBlisketBackupFactory (CommonStrings.getInstance))
  (set self.directory_pBlisketBackupFactory (Directory.getInstance)))
(fn BlisketBackupFactory._jinit [self]
  (BlisketBackupFactory._init_fields self)
  self)
(fn BlisketBackupFactory.new []
  (BlisketBackupFactory._jinit (setmetatable {} BlisketBackupFactory)))
(fn BlisketBackupFactory.getInstance []
  BlisketBackupFactory.instance_f)
(fn BlisketBackupFactory.getFileBasicArrayList [self pathString]
  (var path (AbPath.new pathString self.stringUtil_pBlisketBackupFactory.EMPTY_STRING))
  (var file (AbFile.createAbFileFromAbPath path))
  (self.directory_pBlisketBackupFactory:search file true))
(fn BlisketBackupFactory.backup_j0 [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings_pBlisketBackupFactory.START self "backup()")
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (URLGLOBALS.getWebappPath))
      (stringBuffer:append (. (PATH_GLOBALS.getInstance) "BACKUP_PATH"))
      (var backupPath ((. (require "allbinary_java") "to_string") stringBuffer))
      (var path (AbPath.new backupPath self.stringUtil_pBlisketBackupFactory.EMPTY_STRING))
      (var fileBasicArrayList (self:getFileBasicArrayList backupPath))
      (self:backup fileBasicArrayList (.. ((. (require "allbinary_java") "to_string") (path:toFileSystemString)) "backup.zip"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pBlisketBackupFactory.EXCEPTION self "backup()" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn BlisketBackupFactory.backupViews [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings_pBlisketBackupFactory.START self "backupViews()")
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (URLGLOBALS.getWebappPath))
      (stringBuffer:append (. (PATH_GLOBALS.getInstance) "BACKUP_PATH"))
      (var backupPath ((. (require "allbinary_java") "to_string") stringBuffer))
      (var path (AbPath.new backupPath self.stringUtil_pBlisketBackupFactory.EMPTY_STRING))
      (var fileBasicArrayList (BasicArrayListD.new))
      (var storeFrontsEntity (: (StoreFrontsEntityFactory.getInstance) "getStoreFrontsEntityInstance"))
      (var storeFrontNamesBasicArrayList (storeFrontsEntity:getStoreFrontNames))
      (var size (storeFrontNamesBasicArrayList:size))
      (var nextStore nil)
      (var viewsPath nil)
      (for [index 0 (- size 1)]
        (set nextStore (storeFrontNamesBasicArrayList:get index))
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append (URLGLOBALS.getWebappPath))
        (stringBuffer:append (. (PATH_GLOBALS.getInstance) "VIEWS_PATH"))
        (stringBuffer:append nextStore)
        (set viewsPath ((. (require "allbinary_java") "to_string") stringBuffer))
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append "Backup Store Views: ")
        (stringBuffer:append nextStore)
        (stringBuffer:append " from: ")
        (stringBuffer:append viewsPath)
        (PreLogUtil.put ((. (require "allbinary_java") "to_string") stringBuffer) self "backupViews()")
        (fileBasicArrayList:addAllList (self:getFileBasicArrayList viewsPath)))
      (self:backup fileBasicArrayList (.. ((. (require "allbinary_java") "to_string") (path:toFileSystemString)) "backupViews.zip"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pBlisketBackupFactory.EXCEPTION self "backupViews()" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn BlisketBackupFactory.backupResources [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings_pBlisketBackupFactory.START self "backupResources()")
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (URLGLOBALS.getWebappPath))
      (stringBuffer:append (. (PATH_GLOBALS.getInstance) "BACKUP_PATH"))
      (var backupPath ((. (require "allbinary_java") "to_string") stringBuffer))
      (var path (AbPath.new backupPath self.stringUtil_pBlisketBackupFactory.EMPTY_STRING))
      (var fileBasicArrayList (BasicArrayListD.new))
      (var storeFrontsEntity (: (StoreFrontsEntityFactory.getInstance) "getStoreFrontsEntityInstance"))
      (var storeFrontNamesBasicArrayList (storeFrontsEntity:getStoreFrontNames))
      (var size (storeFrontNamesBasicArrayList:size))
      (var nextStore nil)
      (var storeFrontInterface nil)
      (var resourcesPath nil)
      (for [index 0 (- size 1)]
        (set nextStore (storeFrontNamesBasicArrayList:get index))
        (set storeFrontInterface (storeFrontsEntity:getStoreFrontInterface nextStore))
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append (URLGLOBALS.getWebappPath))
        (stringBuffer:append (storeFrontInterface:getCurrentHostNamePath))
        (stringBuffer:append (storeFrontInterface:getCategoryPath))
        (set resourcesPath ((. (require "allbinary_java") "to_string") stringBuffer))
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append "Backup Store Resrouces: ")
        (stringBuffer:append nextStore)
        (stringBuffer:append " from: ")
        (stringBuffer:append resourcesPath)
        (PreLogUtil.put ((. (require "allbinary_java") "to_string") stringBuffer) self "backupResources()")
        (fileBasicArrayList:addAllList (self:getFileBasicArrayList resourcesPath)))
      (self:backup fileBasicArrayList (.. ((. (require "allbinary_java") "to_string") (path:toFileSystemString)) "backupResources.zip"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pBlisketBackupFactory.EXCEPTION self "backupResources()" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn BlisketBackupFactory.backupJsps [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings_pBlisketBackupFactory.START self "backupJsps()")
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (URLGLOBALS.getWebappPath))
      (stringBuffer:append (. (PATH_GLOBALS.getInstance) "BACKUP_PATH"))
      (var backupPath ((. (require "allbinary_java") "to_string") stringBuffer))
      (var path (AbPath.new backupPath self.stringUtil_pBlisketBackupFactory.EMPTY_STRING))
      (var fileBasicArrayList (BasicArrayListD.new))
      (var storeFrontsEntity (: (StoreFrontsEntityFactory.getInstance) "getStoreFrontsEntityInstance"))
      (var storeFrontNamesBasicArrayList (storeFrontsEntity:getStoreFrontNames))
      (var size (storeFrontNamesBasicArrayList:size))
      (var nextStore nil)
      (for [index 0 (- size 1)]
        (set nextStore (storeFrontNamesBasicArrayList:get index))
        (PreLogUtil.put (.. "Backup Store Jsps: " ((. (require "allbinary_java") "to_string") nextStore)) self "backupJsps()")
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append (URLGLOBALS.getWebappPath))
        (stringBuffer:append nextStore)
        (fileBasicArrayList:addAllList (self:getFileBasicArrayList ((. (require "allbinary_java") "to_string") stringBuffer))))
      (self:backup fileBasicArrayList (.. ((. (require "allbinary_java") "to_string") (path:toFileSystemString)) "backupJsps.zip"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pBlisketBackupFactory.EXCEPTION self "backupJsps()" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn BlisketBackupFactory.backup_j2 [self fileBasicArrayList zipFile]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append "ZipFile: ")
      (stringBuffer:append zipFile)
      (stringBuffer:append " BasicArrayList: ")
      (stringBuffer:appendint (fileBasicArrayList:size))
      (PreLogUtil.put (.. "Creating Backup Zip File: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") stringBuffer))) self "backup()")
      (: (ZipFileUtil.getInstance) "create" zipFile fileBasicArrayList)
      (self.logUtil:putF "Created Backup Zip File" self "backup()")
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pBlisketBackupFactory.EXCEPTION self "backup()" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn BlisketBackupFactory.backup [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:backup_j0 ...))
    (do
      (if (= count 2)
        (do
          (self:backup_j2 ...))
        (do
          (error (.. "No method backup takes " (.. count " arguments")))
          (values))))))
(set BlisketBackupFactory.backup__jdispatcher BlisketBackupFactory.backup)
(set BlisketBackupFactory.instance_f (BlisketBackupFactory.new))
BlisketBackupFactory

