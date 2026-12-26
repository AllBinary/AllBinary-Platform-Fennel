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
  (var jf_ret_31 false)
  (var jf_val_31 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_32 false)
      (var jf_pack_32 nil)
      (var directoryFile (: (FileFactory.getInstance) "getInstance" directory))
      (if (not (pick-values 1 (directoryFile:isDirectory)))
        (do
          (PreLogUtil.put (.. "Creating Directories: " ((. (require "allbinary_java") "to_string") directory)) self "create")
          (if (not (pick-values 1 (directoryFile:mkdirs)))
            (do
              (do
                (set jf_ret_32 true) (set jf_pack_32 (table.pack "__jreturn" false)))))))
      (if jf_ret_32 (if jf_pack_32 (table.unpack jf_pack_32 1 jf_pack_32.n))
        (do
        (do
          (values "__jreturn" true)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE (.. "Error Creating Directories: " ((. (require "allbinary_java") "to_string") directory)) self "create" e)
          (set jf_ret_31 true) (set jf_val_31 false)))))
  (if jf_ret_31 jf_val_31
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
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
          (error ((. (require "java.lang.Exception") "new") (.. "Did not remove category: " (.. ((. (require "allbinary_java") "to_string") existingDirectory) " because files exist"))) 0)) (existingDirectoryFile:delete)
        (do
          (PreLogUtil.put (.. "Successfully Removed: " ((. (require "allbinary_java") "to_string") existingDirectory)) "Directory" "remove"))))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. "Category Directory Is Missing:" ((. (require "allbinary_java") "to_string") existingDirectory))) 0))))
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
  (var jf_ret_39 false)
  (var jf_val_39 nil)
  (var fileList (BasicArrayListD.new))
  (var recursiveFileList nil)
  (if (file:isDirectory)
    (do
      (var fileArray (file:listFilesFileFilter fileFilter))
      (if (rawequal fileArray nil)
        (do
          (set jf_ret_39 true) (set jf_val_39 fileList)))
      (when (not jf_ret_39)
        (var files (FileWrapperUtil.wrapFiles fileArray))
        (if (rawequal files nil)
          (do
            (set jf_ret_39 true) (set jf_val_39 fileList)))
        (when (not jf_ret_39)
          (var size (or files.n (length files)))
          (for [index 0 (- size 1)]
            (fileList:add (. files (+ index 1)))
            (if isRecursiveSearch
              (do
                (set recursiveFileList (self:search fileFilter (. files (+ index 1)) isRecursiveSearch))
                (fileList:addAllList recursiveFileList))))))))
  (if jf_ret_39 jf_val_39
    (do
    fileList)))
(fn Directory.search_j1 [self file]
  (self:search file false))
(fn Directory.search_j2_2 [self file isRecursiveSearch]
  (var jf_ret_42 false)
  (var jf_val_42 nil)
  (var fileList (BasicArrayListD.new))
  (var recursiveFileList nil)
  (if (file:isDirectory)
    (do
      (var fileArray (file:listFiles))
      (if (rawequal fileArray nil)
        (do
          (set jf_ret_42 true) (set jf_val_42 fileList)))
      (when (not jf_ret_42)
        (var files (FileWrapperUtil.wrapFiles fileArray))
        (if (rawequal files nil)
          (do
            (set jf_ret_42 true) (set jf_val_42 fileList)))
        (when (not jf_ret_42)
          (for [index 0 (- (or files.n (length files)) 1)]
            (fileList:add (. files (+ index 1)))
            (if isRecursiveSearch
              (do
                (set recursiveFileList (self:search (. files (+ index 1)) isRecursiveSearch))
                (fileList:addAllList recursiveFileList))))))))
  (if jf_ret_42 jf_val_42
    (do
    fileList)))
(fn Directory.search_j2_3 [self searchValue file]
  (self:search searchValue file false))
(fn Directory.search_j3_2 [self searchValue file isRecursiveSearch]
  (var jf_ret_45 false)
  (var jf_val_45 nil)
  (var fileList (BasicArrayListD.new))
  (var recursiveFileList nil)
  (if (file:isDirectory)
    (do
      (var fileArray (file:listFiles))
      (if (rawequal fileArray nil)
        (do
          (set jf_ret_45 true) (set jf_val_45 fileList)))
      (when (not jf_ret_45)
        (var files (FileWrapperUtil.wrapFiles fileArray))
        (if (rawequal files nil)
          (do
            (set jf_ret_45 true) (set jf_val_45 fileList)))
        (when (not jf_ret_45)
          (for [index 0 (- (or files.n (length files)) 1)]
            (if (>= (- (or (string.find (: (. files (+ index 1)) "getPath") searchValue 1 true) 0) 1) 0)
              (do
                (fileList:add (. files (+ index 1)))))
            (if isRecursiveSearch
              (do
                (set recursiveFileList (self:search searchValue (. files (+ index 1)) isRecursiveSearch))
                (fileList:addAllList recursiveFileList))))))))
  (if jf_ret_45 jf_val_45
    (do
    fileList)))
(fn Directory.search_j2_4 [self level file]
  (self:search level file false))
(fn Directory.search_j3_3 [self level file isRecursiveSearch]
  (var jf_ret_48 false)
  (var jf_val_48 nil)
  (var fileList (BasicArrayListD.new))
  (var recursiveFileList nil)
  (if (file:isDirectory)
    (do
      (var fileArray (file:listFiles))
      (if (rawequal fileArray nil)
        (do
          (set jf_ret_48 true) (set jf_val_48 fileList)))
      (when (not jf_ret_48)
        (var files (FileWrapperUtil.wrapFiles fileArray))
        (if (rawequal files nil)
          (do
            (set jf_ret_48 true) (set jf_val_48 fileList)))
        (when (not jf_ret_48)
          (for [index 0 (- (or files.n (length files)) 1) &until jf_ret_48]
            (fileList:add (. files (+ index 1)))
            (if (<= level 0)
              (do
                (set jf_ret_48 true) (set jf_val_48 fileList)))
            (when (not jf_ret_48)
              (set recursiveFileList (self:search (- (band (+ (- level 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (. files (+ index 1)) isRecursiveSearch))
              (fileList:addAllList recursiveFileList)))))))
  (if jf_ret_48 jf_val_48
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

