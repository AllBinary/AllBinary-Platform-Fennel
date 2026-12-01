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
;; package org.allbinary.business.installer
(var InitializeCloud {})
(tset package.loaded "org.allbinary.business.installer.InitializeCloud" InitializeCloud)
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
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbIOSystem (java_lazy "org.allbinary.logic.io.AbIOSystem"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileUtil (java_lazy "org.allbinary.logic.io.file.FileUtil"))
(var Directory (java_lazy "org.allbinary.logic.io.file.directory.Directory"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set InitializeCloud.__index InitializeCloud)
(set InitializeCloud.className "InitializeCloud")
(set InitializeCloud.javaClassName "org.allbinary.business.installer.InitializeCloud")
(fn InitializeCloud._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn InitializeCloud._jinit [self]
  (InitializeCloud._init_fields self)
  self)
(fn InitializeCloud.new [...]
  (var self (setmetatable {} InitializeCloud))
  (InitializeCloud._jinit self ...)
  self)
(fn InitializeCloud.initialize [self cloud overwriteNewer overwriteAll current total]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (: (AbIOSystem.getInstance) "isType" "com.vobject.appengine.java.io")
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append (URLGLOBALS.getWebappPath))
          (stringBuffer:append cloud)
          (stringBuffer:append (. (PATH_GLOBALS.getInstance) "DATA_PATH"))
          (var path (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append (URLGLOBALS.getWebappPath))
          (var realPath (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
          (var file (AbFile.createAbFileFromAbPath path))
          (var fileBasicArrayList (: (Directory.getInstance) "search" file true))
          (var size (fileBasicArrayList:size))
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append "Searched: ")
          (stringBuffer:append (path:toFileSystemString))
          (stringBuffer:append " BasicArrayList: ")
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
          (self.logUtil:putF (tostring stringBuffer) self "initialize()")
          (var nextFile nil)
          (for [index start (- end_ 1)]
            (set nextFile (fileBasicArrayList:get index))
            (if (nextFile:isDirectory)
              nil
              (do
                (: (FileUtil.getInstance) "copyToCloud" nextFile path realPath cloud overwriteNewer overwriteAll))))
          (self.logUtil:putF "Copied Files To Cloud" self "initialize()")))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Unable to copy installer files into cloud" self "initialize()" e)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set InitializeCloud.CLOUD "cloud/")
(set InitializeCloud.CLOUD_UPDATE "cloudupdate/")
InitializeCloud

