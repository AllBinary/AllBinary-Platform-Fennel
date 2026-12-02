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
(var AbFile {})
(tset package.loaded "org.allbinary.logic.io.file.AbFile" AbFile)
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
(var File (java_lazy "java.io.File"))
(var FileFilter (java_lazy "java.io.FileFilter"))
(var FilenameFilter (java_lazy "java.io.FilenameFilter"))
(var IOException (java_lazy "java.io.IOException"))
(var URI (java_lazy "java.net.URI"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AbFileInterface (require "org.allbinary.logic.io.file.AbFileInterface"))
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
(set AbFile.__index AbFile)
(set AbFile.className "AbFile")
(set AbFile.javaClassName "org.allbinary.logic.io.file.AbFile")
(set AbFile.java_implements " AbFileInterface ")
(do
  (set AbFile.java_interfaces (fn []
      [AbFileInterface])))
(fn AbFile._init_fields [self]
  (if (= self.file nil)
    (do
      (set self.file nil))))
(fn AbFile.createAbFileWithChild [file childPathName]
  (AbFile.new (File.new (file:getFile) childPathName)))
(fn AbFile.createAbFile [filePath]
  (AbFile.new (File.new (: (AbPath.new filePath (. (StringUtil.getInstance) "EMPTY_STRING")) "toFileSystemString"))))
(fn AbFile.createAbFilePathAndName [filePath fileName]
  (AbFile.new (File.new (: (AbPath.new filePath (. (StringUtil.getInstance) "EMPTY_STRING")) "toFileSystemString") fileName)))
(fn AbFile.createAbFileFromAbPath [abPath]
  (AbFile.new (File.new (abPath:toFileSystemString))))
(fn AbFile.createAbFileFromRawPath [filePath]
  (AbFile.new (File.new filePath)))
(fn AbFile._jinit [self file]
  (AbFile._init_fields self)
  (set self.file file)
  self)
(fn AbFile.new [...]
  (var self (setmetatable {} AbFile))
  (AbFile._jinit self ...)
  self)
(fn AbFile.getFile [self]
  self.file)
(fn AbFile.getName [self]
  (self.file:getName))
(fn AbFile.getParent [self]
  (self.file:getParent))
(fn AbFile.getParentFile [self]
  (self.file:getParentFile))
(fn AbFile.getPath [self]
  (self.file:getPath))
(fn AbFile.isAbsolute [self]
  (self.file:isAbsolute))
(fn AbFile.getAbsolutePath [self]
  (self.file:getAbsolutePath))
(fn AbFile.getAbsoluteFile [self]
  (self.file:getAbsoluteFile))
(fn AbFile.getCanonicalPath [self]
  (self.file:getCanonicalPath))
(fn AbFile.getCanonicalFile [self]
  (self.file:getCanonicalFile))
(fn AbFile.toURI [self]
  (self.file:toURI))
(fn AbFile.canRead [self]
  (self.file:canRead))
(fn AbFile.canWrite [self]
  (self.file:canWrite))
(fn AbFile.exists [self]
  (self.file:exists))
(fn AbFile.isDirectory [self]
  (self.file:isDirectory))
(fn AbFile.isFile [self]
  (self.file:isFile))
(fn AbFile.isHidden [self]
  (self.file:isHidden))
(fn AbFile.lastModified [self]
  (self.file:lastModified))
(tset AbFile "length" (fn [self]
  (: self.file "length")))
(fn AbFile.createNewFile [self]
  (self.file:createNewFile))
(fn AbFile.delete [self]
  (self.file:delete))
(fn AbFile.deleteOnExit [self]
  (self.file:deleteOnExit)
  (values))
(tset AbFile "list" (fn [self]
  (: self.file "list")))
(fn AbFile.listWithFilter [self filter]
  (: self.file "list" filter))
(fn AbFile.listFiles [self]
  (self.file:listFiles))
(fn AbFile.listFilesFileNameFilter [self filter]
  (self.file:listFiles filter))
(fn AbFile.listFilesFileFilter [self filter]
  (self.file:listFiles filter))
(fn AbFile.mkdir [self]
  (self.file:mkdir))
(fn AbFile.mkdirs [self]
  (self.file:mkdirs))
(fn AbFile.renameTo [self dest]
  (self.file:renameTo (dest:getFile)))
(fn AbFile.setLastModified [self time]
  (self.file:setLastModified time))
(fn AbFile.setReadOnly [self]
  (self.file:setReadOnly))
(fn AbFile.compareTo [self pathname]
  (self.file:compareTo pathname))
(fn AbFile.equals [self obj]
  (: (TsUtil.getInstance) "equalsNotstring" self.file obj))
(do
  (set AbFile.__eq (fn [self other]
      (self:equals other))))
(fn AbFile.hashCode [self]
  ((. (require "allbinary_java") "hash_code") self.file))
(fn AbFile.toString [self]
  (tostring self.file))
(do
  (set AbFile.__tostring (fn [self]
      (self:toString))))
(set AbFile.NULL_FILE (AbFile.createAbFileFromRawPath (. (StringUtil.getInstance) "EMPTY_STRING")))
AbFile

