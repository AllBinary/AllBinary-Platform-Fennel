;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AbFileSystem {})
(tset package.loaded "org.allbinary.logic.io.file.AbFileSystem" AbFileSystem)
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
(var FileInputStream (java_lazy "java.io.FileInputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set AbFileSystem.__index AbFileSystem)
(set AbFileSystem.className "AbFileSystem")
(set AbFileSystem.javaClassName "org.allbinary.logic.io.file.AbFileSystem")
(fn AbFileSystem._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn AbFileSystem._jinit [self]
  (AbFileSystem._init_fields self)
  self)
(fn AbFileSystem.new []
  (AbFileSystem._jinit (setmetatable {} AbFileSystem)))
(fn AbFileSystem.getInstance []
  AbFileSystem.instance_f)
(fn AbFileSystem.isDirectoryOrFile [self path]
  (var file (File.new path))
  (or (file:isDirectory) (file:isFile)))
(fn AbFileSystem.isDirectory [self path]
  (: (File.new path) "isDirectory"))
(fn AbFileSystem.getFilesAsStringArrayForPath [self currentDirPath]
  (var file (File.new currentDirPath))
  (if (file:exists)
    (do
      (: file "list"))
    (do
      (: (StringUtil.getInstance) "getArrayInstance"))))
(fn AbFileSystem.readAsString_j1 [self fileName]
  (var bytes (java_typed_array "B" (java_new_array 0 1000000)))
  (self:readAsString fileName bytes))
(fn AbFileSystem.readAsString_j2 [self fileName bytes]
  (var closeable (. (NullUtil.getInstance) "NULL_OBJECT"))
  (var (try_ok try_error try_value) (pcall (fn []
      (var idFile (FileInputStream.new fileName))
      (set closeable idFile)
      (var size (idFile:read bytes))
      (if (> size 0)
        (do
          (do
            (values "__jreturn" ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) bytes 0 size))))
        (values)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "readAsString" e)))
  (do
    (self:close closeable))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn AbFileSystem.readAsString [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:readAsString_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:readAsString_j2 ...))
        (do
          (error (.. "No method readAsString takes " (.. count " arguments")))
          (values))))))
(set AbFileSystem.readAsString__jdispatcher AbFileSystem.readAsString)
(fn AbFileSystem.close [self closeable]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal closeable nil))
        (do
          (var inputStream closeable)
          (inputStream:close)))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CLOSE e)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbFileSystem.main [args]
  (var isDirectory (: (AbFileSystem.getInstance) "isDirectory" "c:"))
  (print (.. ((. (require "allbinary_java") "to_string") "isDirectory: ") ((. (require "allbinary_java") "to_string") isDirectory)))
  (values))
(set AbFileSystem.instance_f (AbFileSystem.new))
AbFileSystem

