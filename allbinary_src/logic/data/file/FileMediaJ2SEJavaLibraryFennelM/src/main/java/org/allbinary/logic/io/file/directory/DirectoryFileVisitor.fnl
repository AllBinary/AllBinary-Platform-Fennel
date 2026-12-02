;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2002 AllBinary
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
(var DirectoryFileVisitor {})
(tset package.loaded "org.allbinary.logic.io.file.directory.DirectoryFileVisitor" DirectoryFileVisitor)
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
(var VisitorInterface (java_lazy "org.allbinary.logic.util.visitor.VisitorInterface"))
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
(set DirectoryFileVisitor.__index DirectoryFileVisitor)
(set DirectoryFileVisitor.className "DirectoryFileVisitor")
(set DirectoryFileVisitor.javaClassName "org.allbinary.logic.io.file.directory.DirectoryFileVisitor")
(set DirectoryFileVisitor.java_implements " VisitorInterface FileFilter ")
(do
  (set DirectoryFileVisitor.java_interfaces (fn []
      [VisitorInterface FileFilter])))
(fn DirectoryFileVisitor._jinit [self]
  self)
(fn DirectoryFileVisitor.new [...]
  (var self (setmetatable {} DirectoryFileVisitor))
  (DirectoryFileVisitor._jinit self ...)
  self)
(fn DirectoryFileVisitor.accept [self arg0]
  (pick-values 1 (self:visit arg0)))
(fn DirectoryFileVisitor.visit [self anyType]
  (var file anyType)
  (var index 1)
  (var aFile (file:getParentFile))
  (while (not (rawequal (pick-values 1 ((fn []
      (set aFile (aFile:getParentFile))
      aFile))) nil))
    (set index (+ index 1)))
  (if (and (file:isDirectory) (< index 5))
    (do
      true)
    (do
      false)))
DirectoryFileVisitor

