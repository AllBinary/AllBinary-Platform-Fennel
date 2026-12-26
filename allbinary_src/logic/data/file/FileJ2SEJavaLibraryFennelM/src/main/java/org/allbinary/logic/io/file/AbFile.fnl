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
(set AbFile.__index AbFile)
(set AbFile.className "AbFile")
(set AbFile.javaClassName "org.allbinary.logic.io.file.AbFile")
(set AbFile.java_implements " AbFileInterface ")
(do
  (set AbFile.java_interfaces (fn []
      [AbFileInterface])))
(fn AbFile._init_fields [self]
  (if (= self.file_pAbFile nil)
    (do
      (set self.file_pAbFile nil))))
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
  (set self.file_pAbFile file)
  self)
(fn AbFile.new [...]
  (var self (setmetatable {} AbFile))
  (AbFile._jinit self ...)
  self)
(fn AbFile.getFile [self]
  self.file_pAbFile)
(fn AbFile.getName [self]
  (self.file_pAbFile:getName))
(fn AbFile.getParent [self]
  (self.file_pAbFile:getParent))
(fn AbFile.getParentFile [self]
  (self.file_pAbFile:getParentFile))
(fn AbFile.getPath [self]
  (self.file_pAbFile:getPath))
(fn AbFile.isAbsolute [self]
  (self.file_pAbFile:isAbsolute))
(fn AbFile.getAbsolutePath [self]
  (self.file_pAbFile:getAbsolutePath))
(fn AbFile.getAbsoluteFile [self]
  (self.file_pAbFile:getAbsoluteFile))
(fn AbFile.getCanonicalPath [self]
  (self.file_pAbFile:getCanonicalPath))
(fn AbFile.getCanonicalFile [self]
  (self.file_pAbFile:getCanonicalFile))
(fn AbFile.toURI [self]
  (self.file_pAbFile:toURI))
(fn AbFile.canRead [self]
  (self.file_pAbFile:canRead))
(fn AbFile.canWrite [self]
  (self.file_pAbFile:canWrite))
(fn AbFile.exists [self]
  (self.file_pAbFile:exists))
(fn AbFile.isDirectory [self]
  (self.file_pAbFile:isDirectory))
(fn AbFile.isFile [self]
  (self.file_pAbFile:isFile))
(fn AbFile.isHidden [self]
  (self.file_pAbFile:isHidden))
(fn AbFile.lastModified [self]
  (self.file_pAbFile:lastModified))
(tset AbFile "length" (fn [self]
  (: self.file_pAbFile "length")))
(fn AbFile.createNewFile [self]
  (self.file_pAbFile:createNewFile))
(fn AbFile.delete [self]
  (self.file_pAbFile:delete))
(fn AbFile.deleteOnExit [self]
  (self.file_pAbFile:deleteOnExit)
  (values))
(tset AbFile "list" (fn [self]
  (: self.file_pAbFile "list")))
(fn AbFile.listWithFilter [self filter]
  (: self.file_pAbFile "list" filter))
(fn AbFile.listFiles [self]
  (self.file_pAbFile:listFiles))
(fn AbFile.listFilesFileNameFilter [self filter]
  (self.file_pAbFile:listFiles filter))
(fn AbFile.listFilesFileFilter [self filter]
  (self.file_pAbFile:listFiles filter))
(fn AbFile.mkdir [self]
  (self.file_pAbFile:mkdir))
(fn AbFile.mkdirs [self]
  (self.file_pAbFile:mkdirs))
(fn AbFile.renameTo [self dest]
  (self.file_pAbFile:renameTo (dest:getFile)))
(fn AbFile.setLastModified [self time]
  (self.file_pAbFile:setLastModified time))
(fn AbFile.setReadOnly [self]
  (self.file_pAbFile:setReadOnly))
(fn AbFile.setWritable_j2 [self writable ownerOnly]
  (self.file_pAbFile:setExecutable writable ownerOnly))
(fn AbFile.setWritable_j1 [self writable]
  (self.file_pAbFile:setWritable writable))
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
  (self.file_pAbFile:setReadable readable ownerOnly))
(fn AbFile.setReadable_j1 [self readable]
  (self.file_pAbFile:setReadable readable))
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
  (self.file_pAbFile:setExecutable executable ownerOnly))
(fn AbFile.setExecutable_j1 [self executable]
  (self.file_pAbFile:setExecutable executable))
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
  (self.file_pAbFile:canExecute))
(fn AbFile.getTotalSpace [self]
  (self.file_pAbFile:getTotalSpace))
(fn AbFile.getFreeSpace [self]
  (self.file_pAbFile:getFreeSpace))
(fn AbFile.getUsableSpace [self]
  (self.file_pAbFile:getUsableSpace))
(fn AbFile.compareTo [self pathname]
  (self.file_pAbFile:compareTo pathname))
(fn AbFile.equals [self obj]
  (: (TsUtil.getInstance) "equalsNotstring" self.file_pAbFile obj))
(do
  (set AbFile.__eq (fn [self other]
      (self:equals other))))
(fn AbFile.hashCode [self]
  ((. (require "allbinary_java") "hash_code") self.file_pAbFile))
(fn AbFile.toString [self]
  ((. (require "allbinary_java") "to_string") self.file_pAbFile))
(do
  (set AbFile.__tostring (fn [self]
      (self:toString))))
(set AbFile.NULL_FILE (AbFile.createAbFileFromRawPath (. (StringUtil.getInstance) "EMPTY_STRING")))
AbFile

