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
(fn AbFile.setWritable_j2 [self writable ownerOnly]
  (self.file:setExecutable writable ownerOnly))
(fn AbFile.setWritable_j1 [self writable]
  (self.file:setWritable writable))
(fn AbFile.setWritable [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:setWritable_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:setWritable_j1 ...))
        (do
          (error (.. "No method setWritable takes " (.. count " arguments")))
          (values))))))
(set AbFile.setWritable__jdispatcher AbFile.setWritable)
(fn AbFile.setReadable_j2 [self readable ownerOnly]
  (self.file:setReadable readable ownerOnly))
(fn AbFile.setReadable_j1 [self readable]
  (self.file:setReadable readable))
(fn AbFile.setReadable [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:setReadable_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:setReadable_j1 ...))
        (do
          (error (.. "No method setReadable takes " (.. count " arguments")))
          (values))))))
(set AbFile.setReadable__jdispatcher AbFile.setReadable)
(fn AbFile.setExecutable_j2 [self executable ownerOnly]
  (self.file:setExecutable executable ownerOnly))
(fn AbFile.setExecutable_j1 [self executable]
  (self.file:setExecutable executable))
(fn AbFile.setExecutable [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:setExecutable_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:setExecutable_j1 ...))
        (do
          (error (.. "No method setExecutable takes " (.. count " arguments")))
          (values))))))
(set AbFile.setExecutable__jdispatcher AbFile.setExecutable)
(fn AbFile.canExecute [self]
  (self.file:canExecute))
(fn AbFile.getTotalSpace [self]
  (self.file:getTotalSpace))
(fn AbFile.getFreeSpace [self]
  (self.file:getFreeSpace))
(fn AbFile.getUsableSpace [self]
  (self.file:getUsableSpace))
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

