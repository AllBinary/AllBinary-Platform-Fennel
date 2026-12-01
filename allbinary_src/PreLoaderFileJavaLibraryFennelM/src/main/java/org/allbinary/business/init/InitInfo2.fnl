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
;; package org.allbinary.business.init
(var InitInfo2 {})
(tset package.loaded "org.allbinary.business.init.InitInfo2" InitInfo2)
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
(var Directory (java_lazy "org.allbinary.logic.io.file.directory.Directory"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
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
(set InitInfo2.__index InitInfo2)
(set InitInfo2.className "InitInfo2")
(set InitInfo2.javaClassName "org.allbinary.business.init.InitInfo2")
(fn InitInfo2._init_fields [self]
  (set self.directory (Directory.getInstance)))
(fn InitInfo2._jinit [self]
  (InitInfo2._init_fields self)
  self)
(fn InitInfo2.new []
  (InitInfo2._jinit (setmetatable {} InitInfo2)))
(fn InitInfo2.getInstance []
  InitInfo2.instance_f)
(fn InitInfo2.isTestHtmlPathValid [self value]
  (self.directory:create value))
(fn InitInfo2.isMainPathValid [self value]
  (self.directory:create value))
(set InitInfo2.instance_f (InitInfo2.new))
InitInfo2

