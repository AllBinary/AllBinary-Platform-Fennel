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
(var DeleteCloud {})
(tset package.loaded "org.allbinary.business.installer.DeleteCloud" DeleteCloud)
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
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var FileUploadData (java_lazy "org.allbinary.logic.communication.http.file.upload.FileUploadData"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbIOSystem (java_lazy "org.allbinary.logic.io.AbIOSystem"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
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
(set DeleteCloud.__index DeleteCloud)
(set DeleteCloud.className "DeleteCloud")
(set DeleteCloud.javaClassName "org.allbinary.business.installer.DeleteCloud")
(fn DeleteCloud._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn DeleteCloud._jinit [self]
  (DeleteCloud._init_fields self)
  self)
(fn DeleteCloud.new [...]
  (var self (setmetatable {} DeleteCloud))
  (DeleteCloud._jinit self ...)
  self)
(fn DeleteCloud.delete [self prePath current total]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (: (AbIOSystem.getInstance) "isType" "com.vobject.appengine.java.io")
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append (URLGLOBALS.getWebappPath))
          (stringBuffer:append prePath)
          (var path (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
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
            (var (try_ok try_error try_value) (pcall (fn []
      (if (< (: (nextFile:getPath) "indexOf" (. (FileUploadData.getInstance) "FILE")) 0)
        (do
          (nextFile:delete))))))
            (if (not try_ok)
              (do
                (var e try_error)
                (if (not= (type e) "table")
                  (do
                    (set e ((. (require "java.lang.RuntimeException") "new") (tostring e))))))))
          (self.logUtil:putF "Deleted Files From Cloud" self "initialize()")))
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
DeleteCloud

