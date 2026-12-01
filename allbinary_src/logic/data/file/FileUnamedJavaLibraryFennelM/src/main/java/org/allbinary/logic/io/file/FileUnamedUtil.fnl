;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
(var FileUnamedUtil {})
(tset package.loaded "org.allbinary.logic.io.file.FileUnamedUtil" FileUnamedUtil)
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
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set FileUnamedUtil.__index FileUnamedUtil)
(set FileUnamedUtil.className "FileUnamedUtil")
(set FileUnamedUtil.javaClassName "org.allbinary.logic.io.file.FileUnamedUtil")
(fn FileUnamedUtil._init_fields [self]
  (set self.commonSeps (CommonSeps.getInstance)))
(fn FileUnamedUtil._jinit [self]
  (FileUnamedUtil._init_fields self)
  self)
(fn FileUnamedUtil.new []
  (FileUnamedUtil._jinit (setmetatable {} FileUnamedUtil)))
(fn FileUnamedUtil.getInstance []
  FileUnamedUtil.instance_f)
(fn FileUnamedUtil.process [self string_]
  (var simplifiedString (string.lower string_))
  (set simplifiedString (simplifiedString:replace self.commonSeps.SPACE self.commonSeps.UNDERSCORE))
  (set simplifiedString (simplifiedString:replace self.commonSeps.DASH self.commonSeps.UNDERSCORE))
  simplifiedString)
(set FileUnamedUtil.instance_f (FileUnamedUtil.new))
FileUnamedUtil

