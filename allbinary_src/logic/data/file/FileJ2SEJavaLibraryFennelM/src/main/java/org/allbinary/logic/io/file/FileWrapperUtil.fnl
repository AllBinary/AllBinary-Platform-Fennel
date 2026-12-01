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
(var FileWrapperUtil {})
(tset package.loaded "org.allbinary.logic.io.file.FileWrapperUtil" FileWrapperUtil)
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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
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
(set FileWrapperUtil.__index FileWrapperUtil)
(set FileWrapperUtil.className "FileWrapperUtil")
(set FileWrapperUtil.javaClassName "org.allbinary.logic.io.file.FileWrapperUtil")
(fn FileWrapperUtil._jinit [self]
  self)
(fn FileWrapperUtil.new []
  (FileWrapperUtil._jinit (setmetatable {} FileWrapperUtil)))
(fn FileWrapperUtil.wrapFiles [files]
  (var (try_ok try_error try_value) (pcall (fn []
      (var abFileArray (java_new_array nil (or files.n (length files))))
      (for [index (- (or files.n (length files)) 1) 0 (- 1)]
        (tset abFileArray (+ index 1) (AbFile.new (. files (+ index 1)))))
      (do
        (values "__jreturn" abFileArray)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putSE "Exception Wrapping Files" "FileWrapperUtil" "wrapFiles" e)
      (java_new_array nil 0))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn FileWrapperUtil.wrapFile [file]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (AbFile.new file))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putSE "Exception Wrapping File" "FileWrapperUtil" "wrapFile" e)
      AbFile.NULL_FILE)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
FileWrapperUtil

