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
(var FileListFetcher {})
(tset package.loaded "org.allbinary.logic.io.file.FileListFetcher" FileListFetcher)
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
(var DirectoryBooleanFileVisitor (java_lazy "org.allbinary.logic.io.file.directory.DirectoryBooleanFileVisitor"))
(var DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor (java_lazy "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor"))
(var DirectoryOrIncludeFileExtensionBooleanFileVisitor (java_lazy "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor"))
(var SubDirectory (java_lazy "org.allbinary.logic.io.file.directory.SubDirectory"))
(var VisitorFileFilter (java_lazy "org.allbinary.logic.io.file.filter.VisitorFileFilter"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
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
(set FileListFetcher.__index FileListFetcher)
(set FileListFetcher.className "FileListFetcher")
(set FileListFetcher.javaClassName "org.allbinary.logic.io.file.FileListFetcher")
(fn FileListFetcher._init_fields [self]
  (set self.subDirectory_pFileListFetcher (SubDirectory.getInstance)))
(fn FileListFetcher._jinit [self]
  (FileListFetcher._init_fields self)
  self)
(fn FileListFetcher.new []
  (FileListFetcher._jinit (setmetatable {} FileListFetcher)))
(fn FileListFetcher.getInstance []
  FileListFetcher.instance_f)
(fn FileListFetcher.getFiles_j1 [self path]
  (var (try_ok try_error try_value) (pcall (fn []
      (var files (self.subDirectory_pFileListFetcher:search (AbFile.createAbFile path)))
      (do
        (values "__jreturn" files)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (print (debug.traceback (tostring e)))
          (print (.. "Error: " (.. ((. (require "allbinary_java") "to_string") e) (.. "\nMsg: " ((. (require "allbinary_java") "to_string") (e:getMessage))))))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      nil)))
(fn FileListFetcher.getFiles_j2_1 [self path includeExtensions]
  (var (try_ok try_error try_value) (pcall (fn []
      (var includeExtensionBasicArrayList (BasicArrayListD.new))
      (var size (or includeExtensions.n (length includeExtensions)))
      (for [index 0 (- size 1)]
        (includeExtensionBasicArrayList:add (. includeExtensions (+ index 1))))
      (var visitorFileFilter (VisitorFileFilter.new (DirectoryOrIncludeFileExtensionBooleanFileVisitor.new includeExtensionBasicArrayList)))
      (var files (self.subDirectory_pFileListFetcher:search visitorFileFilter (AbFile.createAbFile path)))
      (do
        (values "__jreturn" files)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (print (debug.traceback (tostring e)))
          (print (.. "Error: " (.. ((. (require "allbinary_java") "to_string") e) (.. "\nMsg: " ((. (require "allbinary_java") "to_string") (e:getMessage))))))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      nil)))
(fn FileListFetcher.getFiles_j2_2 [self path includeExtension]
  (var (try_ok try_error try_value) (pcall (fn []
      (var includeExtensionBasicArrayList (BasicArrayListD.new))
      (includeExtensionBasicArrayList:add includeExtension)
      (var visitorFileFilter (VisitorFileFilter.new (DirectoryOrIncludeFileExtensionBooleanFileVisitor.new includeExtensionBasicArrayList)))
      (var files (self.subDirectory_pFileListFetcher:search visitorFileFilter (AbFile.createAbFile path)))
      (do
        (values "__jreturn" files)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (print (debug.traceback (tostring e)))
          (print (.. "Error: " (.. ((. (require "allbinary_java") "to_string") e) (.. "\nMsg: " ((. (require "allbinary_java") "to_string") (e:getMessage))))))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      nil)))
(fn FileListFetcher.getFiles_j3 [self path pathIncludes includeExtension]
  (var (try_ok try_error try_value) (pcall (fn []
      (var includeExtensionBasicArrayList (BasicArrayListD.new))
      (includeExtensionBasicArrayList:add includeExtension)
      (var visitorFileFilter (VisitorFileFilter.new (DirectoryOrIncludeFileExtensionBooleanFileVisitor.new includeExtensionBasicArrayList pathIncludes)))
      (var files (self.subDirectory_pFileListFetcher:search visitorFileFilter (AbFile.createAbFile path)))
      (do
        (values "__jreturn" files)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (print (debug.traceback (tostring e)))
          (print (.. "Error: " (.. ((. (require "allbinary_java") "to_string") e) (.. "\nMsg: " ((. (require "allbinary_java") "to_string") (e:getMessage))))))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      nil)))
(fn FileListFetcher.getFiles [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getFiles_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:getFiles_j2 ...))
        (do
          (if (= count 3)
            (do
              (self:getFiles_j3 ...))
            (do
              (error (.. "No method getFiles takes " (.. count " arguments")))
              (values))))))))
(set FileListFetcher.getFiles__jdispatcher FileListFetcher.getFiles)
(fn FileListFetcher.getFiles_j2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "string")))))
    (do
      (FileListFetcher.getFiles_j2_1 self ...))
    (do
      (FileListFetcher.getFiles_j2_2 self ...))))
(fn FileListFetcher.getTrackedFiles_j2_1 [self path includeExtensions]
  (var (try_ok try_error try_value) (pcall (fn []
      (var includeExtensionBasicArrayList (BasicArrayListD.new))
      (var size (or includeExtensions.n (length includeExtensions)))
      (for [index 0 (- size 1)]
        (includeExtensionBasicArrayList:add (. includeExtensions (+ index 1))))
      (var visitorFileFilter (VisitorFileFilter.new (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new includeExtensionBasicArrayList)))
      (var files (self.subDirectory_pFileListFetcher:search visitorFileFilter (AbFile.createAbFile path)))
      (do
        (values "__jreturn" files)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (print (debug.traceback (tostring e)))
          (print (.. "Error: " (.. ((. (require "allbinary_java") "to_string") e) (.. "\nMsg: " ((. (require "allbinary_java") "to_string") (e:getMessage))))))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      nil)))
(fn FileListFetcher.getTrackedFiles_j2_2 [self path includeExtension]
  (var (try_ok try_error try_value) (pcall (fn []
      (var includeExtensionBasicArrayList (BasicArrayListD.new))
      (includeExtensionBasicArrayList:add includeExtension)
      (var visitorFileFilter (VisitorFileFilter.new (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new includeExtensionBasicArrayList)))
      (var files (self.subDirectory_pFileListFetcher:search visitorFileFilter (AbFile.createAbFile path)))
      (do
        (values "__jreturn" files)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (print (debug.traceback (tostring e)))
          (print (.. "Error: " (.. ((. (require "allbinary_java") "to_string") e) (.. "\nMsg: " ((. (require "allbinary_java") "to_string") (e:getMessage))))))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      nil)))
(fn FileListFetcher.getTrackedFiles [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:getTrackedFiles_j2 ...))
    (do
      (error (.. "No method getTrackedFiles takes " (.. count " arguments")))
      (values))))
(set FileListFetcher.getTrackedFiles__jdispatcher FileListFetcher.getTrackedFiles)
(fn FileListFetcher.getTrackedFiles_j2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (and (and (and (= (type java_a2) "table") (= (getmetatable java_a2) nil)) (= java_a2.jt nil)) (or (= (. java_a2 1) nil) (= (type (. java_a2 1)) "string")))))
    (do
      (FileListFetcher.getTrackedFiles_j2_1 self ...))
    (do
      (FileListFetcher.getTrackedFiles_j2_2 self ...))))
(fn FileListFetcher.getDirectories [self path]
  (var (try_ok try_error try_value) (pcall (fn []
      (var visitorFileFilter (VisitorFileFilter.new (DirectoryBooleanFileVisitor.new)))
      (var files (self.subDirectory_pFileListFetcher:search visitorFileFilter (AbFile.createAbFile path)))
      (do
        (values "__jreturn" files)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (print (debug.traceback (tostring e)))
          (print (.. "Error: " (.. ((. (require "allbinary_java") "to_string") e) (.. "\nMsg: " ((. (require "allbinary_java") "to_string") (e:getMessage))))))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      nil)))
(set FileListFetcher.instance_f (FileListFetcher.new))
FileListFetcher

