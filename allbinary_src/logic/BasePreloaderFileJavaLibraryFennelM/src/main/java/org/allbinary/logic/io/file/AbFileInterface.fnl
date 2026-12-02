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
(var AbFileInterface {})
(tset package.loaded "org.allbinary.logic.io.file.AbFileInterface" AbFileInterface)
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
(var FilenameFilter (java_lazy "java.io.FilenameFilter"))
(var IOException (java_lazy "java.io.IOException"))
(var URI (java_lazy "java.net.URI"))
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
(set AbFileInterface.__index AbFileInterface)
(set AbFileInterface.className "AbFileInterface")
(set AbFileInterface.javaClassName "org.allbinary.logic.io.file.AbFileInterface")
(fn AbFileInterface.canRead [self]
  (error "abstract method canRead")
  (values))
(fn AbFileInterface.canWrite [self]
  (error "abstract method canWrite")
  (values))
(fn AbFileInterface.createNewFile [self]
  (error "abstract method createNewFile")
  (values))
(fn AbFileInterface.delete [self]
  (error "abstract method delete")
  (values))
(fn AbFileInterface.deleteOnExit [self]
  (error "abstract method deleteOnExit")
  (values))
(fn AbFileInterface.exists [self]
  (error "abstract method exists")
  (values))
(fn AbFileInterface.getAbsolutePath [self]
  (error "abstract method getAbsolutePath")
  (values))
(fn AbFileInterface.getCanonicalPath [self]
  (error "abstract method getCanonicalPath")
  (values))
(fn AbFileInterface.getParent [self]
  (error "abstract method getParent")
  (values))
(fn AbFileInterface.getPath [self]
  (error "abstract method getPath")
  (values))
(fn AbFileInterface.isAbsolute [self]
  (error "abstract method isAbsolute")
  (values))
(fn AbFileInterface.isDirectory [self]
  (error "abstract method isDirectory")
  (values))
(fn AbFileInterface.isFile [self]
  (error "abstract method isFile")
  (values))
(fn AbFileInterface.isHidden [self]
  (error "abstract method isHidden")
  (values))
(fn AbFileInterface.lastModified [self]
  (error "abstract method lastModified")
  (values))
(tset AbFileInterface "length" (fn [self]
  (error "abstract method length")
  (values)))
(tset AbFileInterface "list" (fn [self]
  (error "abstract method list")
  (values)))
(fn AbFileInterface.listWithFilter [self filter]
  (error "abstract method listWithFilter")
  (values))
(fn AbFileInterface.mkdir [self]
  (error "abstract method mkdir")
  (values))
(fn AbFileInterface.mkdirs [self]
  (error "abstract method mkdirs")
  (values))
(fn AbFileInterface.setLastModified [self time]
  (error "abstract method setLastModified")
  (values))
(fn AbFileInterface.setReadOnly [self]
  (error "abstract method setReadOnly")
  (values))
(fn AbFileInterface.toString [self]
  (error "abstract method toString")
  (values))
(do
  (set AbFileInterface.__tostring (fn [self]
      (self:toString))))
(fn AbFileInterface.toURI [self]
  (error "abstract method toURI")
  (values))
AbFileInterface

