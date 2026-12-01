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
;; package org.allbinary.logic.io.file.directory
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var Directory {})
(tset package.loaded "org.allbinary.logic.io.file.directory.Directory" Directory)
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
(var FileFilter (java_lazy "java.io.FileFilter"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileFactory (java_lazy "org.allbinary.logic.io.file.FileFactory"))
(var FileWrapperUtil (java_lazy "org.allbinary.logic.io.file.FileWrapperUtil"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(set Directory.__index Directory)
(set Directory.className "Directory")
(set Directory.javaClassName "org.allbinary.logic.io.file.directory.Directory")
(fn Directory.getInstance []
  Directory.instance_f)
(fn Directory._jinit [self]
  self)
(fn Directory.new [...]
  (var self (setmetatable {} Directory))
  (Directory._jinit self ...)
  self)
(fn Directory.create_j1_1 [self directoryAbPath]
  (self:create (directoryAbPath:toFileSystemString)))
(fn Directory.remove_j1_1 [self existingDirectoryAbPath]
  (self:remove (existingDirectoryAbPath:toFileSystemString))
  (values))
(fn Directory.create_j1_2 [self directory]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_25 false)
      (var jf_pack_25 nil)
      (var directoryFile (: (FileFactory.getInstance) "getInstance" directory))
      (if (not (pick-values 1 (directoryFile:isDirectory)))
        (do
          (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Creating Directories: ") ((. (require "allbinary_java") "to_string") directory)) self "create")
          (if (not (pick-values 1 (directoryFile:mkdirs)))
            (do
              (do
                (set jf_ret_25 true) (set jf_pack_25 (table.pack "__jreturn" false)))))))
      (if jf_ret_25 (if jf_pack_25 (table.unpack jf_pack_25 1 jf_pack_25.n))
        (do
        (do
          (values "__jreturn" true)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") "Error Creating Directories: ") ((. (require "allbinary_java") "to_string") directory)) self "create" e)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn Directory.create [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:create_j1 ...))
    (do
      (error (.. "No method create takes " (.. count " arguments")))
      (values))))
(set Directory.create__jdispatcher Directory.create)
(fn Directory.create_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "AbPath")))
    (do
      (Directory.create_j1_1 self ...))
    (do
      (Directory.create_j1_2 self ...))))
(fn Directory.remove_j1_2 [self existingDirectory]
  (var existingDirectoryFile (: (FileFactory.getInstance) "getInstance" existingDirectory))
  (if (existingDirectoryFile:isDirectory)
    (do
      (if (> (or (. (: existingDirectoryFile "list") "n") (length (: existingDirectoryFile "list"))) 0)
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Did not remove category: ") ((. (require "allbinary_java") "to_string") existingDirectory))) ((. (require "allbinary_java") "to_string") " because files exist"))) 0)) (existingDirectoryFile:delete)
        (do
          (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Successfully Removed: ") ((. (require "allbinary_java") "to_string") existingDirectory)) "Directory" "remove"))))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Category Directory Is Missing:") ((. (require "allbinary_java") "to_string") existingDirectory))) 0))))
(fn Directory.remove [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:remove_j1 ...))
    (do
      (error (.. "No method remove takes " (.. count " arguments")))
      (values))))
(set Directory.remove__jdispatcher Directory.remove)
(fn Directory.remove_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "AbPath")))
    (do
      (Directory.remove_j1_1 self ...))
    (do
      (Directory.remove_j1_2 self ...))))
(fn Directory.search_j2_1 [self fileFilter file]
  (self:search fileFilter file false))
(fn Directory.search_j3_1 [self fileFilter file isRecursiveSearch]
  (var jf_ret_32 false)
  (var jf_val_32 nil)
  (var fileList (BasicArrayListD.new))
  (var recursiveFileList nil)
  (if (file:isDirectory)
    (do
      (var fileArray (file:listFilesFileFilter fileFilter))
      (if (rawequal fileArray nil)
        (do
          (set jf_ret_32 true) (set jf_val_32 fileList)))
      (when (not jf_ret_32)
        (var files (FileWrapperUtil.wrapFiles fileArray))
        (if (rawequal files nil)
          (do
            (set jf_ret_32 true) (set jf_val_32 fileList)))
        (when (not jf_ret_32)
          (var size (or files.n (length files)))
          (for [index 0 (- size 1)]
            (fileList:add (. files (+ index 1)))
            (if isRecursiveSearch
              (do
                (set recursiveFileList (self:search fileFilter (. files (+ index 1)) isRecursiveSearch))
                (fileList:addAllList recursiveFileList))))))))
  (if jf_ret_32 jf_val_32
    (do
    fileList)))
(fn Directory.search_j1 [self file]
  (self:search file false))
(fn Directory.search_j2_2 [self file isRecursiveSearch]
  (var jf_ret_35 false)
  (var jf_val_35 nil)
  (var fileList (BasicArrayListD.new))
  (var recursiveFileList nil)
  (if (file:isDirectory)
    (do
      (var fileArray (file:listFiles))
      (if (rawequal fileArray nil)
        (do
          (set jf_ret_35 true) (set jf_val_35 fileList)))
      (when (not jf_ret_35)
        (var files (FileWrapperUtil.wrapFiles fileArray))
        (if (rawequal files nil)
          (do
            (set jf_ret_35 true) (set jf_val_35 fileList)))
        (when (not jf_ret_35)
          (for [index 0 (- (or files.n (length files)) 1)]
            (fileList:add (. files (+ index 1)))
            (if isRecursiveSearch
              (do
                (set recursiveFileList (self:search (. files (+ index 1)) isRecursiveSearch))
                (fileList:addAllList recursiveFileList))))))))
  (if jf_ret_35 jf_val_35
    (do
    fileList)))
(fn Directory.search_j2_3 [self searchValue file]
  (self:search searchValue file false))
(fn Directory.search_j3_2 [self searchValue file isRecursiveSearch]
  (var jf_ret_38 false)
  (var jf_val_38 nil)
  (var fileList (BasicArrayListD.new))
  (var recursiveFileList nil)
  (if (file:isDirectory)
    (do
      (var fileArray (file:listFiles))
      (if (rawequal fileArray nil)
        (do
          (set jf_ret_38 true) (set jf_val_38 fileList)))
      (when (not jf_ret_38)
        (var files (FileWrapperUtil.wrapFiles fileArray))
        (if (rawequal files nil)
          (do
            (set jf_ret_38 true) (set jf_val_38 fileList)))
        (when (not jf_ret_38)
          (for [index 0 (- (or files.n (length files)) 1)]
            (if (>= (: (: (. files (+ index 1)) "getPath") "indexOf" searchValue) 0)
              (do
                (fileList:add (. files (+ index 1)))))
            (if isRecursiveSearch
              (do
                (set recursiveFileList (self:search searchValue (. files (+ index 1)) isRecursiveSearch))
                (fileList:addAllList recursiveFileList))))))))
  (if jf_ret_38 jf_val_38
    (do
    fileList)))
(fn Directory.search_j2_4 [self level file]
  (self:search level file false))
(fn Directory.search_j3_3 [self level file isRecursiveSearch]
  (var jf_ret_41 false)
  (var jf_val_41 nil)
  (var fileList (BasicArrayListD.new))
  (var recursiveFileList nil)
  (if (file:isDirectory)
    (do
      (var fileArray (file:listFiles))
      (if (rawequal fileArray nil)
        (do
          (set jf_ret_41 true) (set jf_val_41 fileList)))
      (when (not jf_ret_41)
        (var files (FileWrapperUtil.wrapFiles fileArray))
        (if (rawequal files nil)
          (do
            (set jf_ret_41 true) (set jf_val_41 fileList)))
        (when (not jf_ret_41)
          (for [index 0 (- (or files.n (length files)) 1) &until jf_ret_41]
            (fileList:add (. files (+ index 1)))
            (if (<= level 0)
              (do
                (set jf_ret_41 true) (set jf_val_41 fileList)))
            (when (not jf_ret_41)
              (set recursiveFileList (self:search (- level 1) (. files (+ index 1)) isRecursiveSearch))
              (fileList:addAllList recursiveFileList)))))))
  (if jf_ret_41 jf_val_41
    (do
    fileList)))
(fn Directory.search [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:search_j2 ...))
    (do
      (if (= count 3)
        (do
          (self:search_j3 ...))
        (do
          (if (= count 1)
            (do
              (self:search_j1 ...))
            (do
              (error (.. "No method search takes " (.. count " arguments")))
              (values))))))))
(set Directory.search__jdispatcher Directory.search)
(fn Directory.search_j2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "FileFilter"))) (or (= java_a2 nil) (java_is java_a2 "AbFile")))
    (do
      (Directory.search_j2_1 self ...))
    (do
      (if (and (and true (or (= java_a1 nil) (java_is java_a1 "AbFile"))) (= (type java_a2) "boolean"))
        (do
          (Directory.search_j2_2 self ...))
        (do
          (if (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "AbFile")))
            (do
              (Directory.search_j2_3 self ...))
            (do
              (Directory.search_j2_4 self ...))))))))
(fn Directory.search_j3 [self ...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "FileFilter"))) (or (= java_a2 nil) (java_is java_a2 "AbFile"))) (= (type java_a3) "boolean"))
    (do
      (Directory.search_j3_1 self ...))
    (do
      (if (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "AbFile"))) (= (type java_a3) "boolean"))
        (do
          (Directory.search_j3_2 self ...))
        (do
          (Directory.search_j3_3 self ...))))))
(set Directory.instance_f (Directory.new))
Directory

