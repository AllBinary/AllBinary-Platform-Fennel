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
;; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
(var LogoImageFileUtil {})
(tset package.loaded "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil" LogoImageFileUtil)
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
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileUtil (java_lazy "org.allbinary.logic.io.file.FileUtil"))
(var Directory (java_lazy "org.allbinary.logic.io.file.directory.Directory"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var FileItem (java_lazy "org.apache.commons.fileupload.FileItem"))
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
(set LogoImageFileUtil.__index LogoImageFileUtil)
(set LogoImageFileUtil.className "LogoImageFileUtil")
(set LogoImageFileUtil.javaClassName "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil")
(fn LogoImageFileUtil._init_fields [self]
  (set self.directory (Directory.getInstance))
  (if (= self.fileName nil)
    (do
      (set self.fileName nil)))
  (if (= self.imageFileAbPath nil)
    (do
      (set self.imageFileAbPath nil))))
(fn LogoImageFileUtil._jinit [self imageAbPath imageFile]
  (LogoImageFileUtil._init_fields self)
  (set self.fileName imageFile)
  (set self.imageFileAbPath imageAbPath)
  self)
(fn LogoImageFileUtil.new [...]
  (var self (setmetatable {} LogoImageFileUtil))
  (LogoImageFileUtil._jinit self ...)
  self)
(fn LogoImageFileUtil.saveFiles [self fileItem]
  (if (rawequal self.fileName nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "Image File Name Was Null") 0)))
  (if (not (pick-values 1 (self.directory:create self.imageFileAbPath)))
    (do
      (error ((. (require "java.lang.Exception") "new") "Unable to save file to non creatable directory") 0)))
  (var originalImageFile (AbFile.createAbFile (.. ((. (require "allbinary_java") "to_string") (tostring self.imageFileAbPath)) ((. (require "allbinary_java") "to_string") self.fileName))))
  (originalImageFile:createNewFile)
  (: (FileUtil.getInstance) "write" (ByteArrayInputStream.new (fileItem:get)) originalImageFile)
  (values))
LogoImageFileUtil

