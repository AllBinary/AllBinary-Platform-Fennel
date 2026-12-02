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
;; package org.allbinary.data.tree.dom
(var FileTableMapping {})
(tset package.loaded "org.allbinary.data.tree.dom.FileTableMapping" FileTableMapping)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TableMappingInterface (java_lazy "org.allbinary.data.tables.TableMappingInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileData (java_lazy "org.allbinary.logic.io.file.FileData"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var PathUtil (java_lazy "org.allbinary.logic.io.path.PathUtil"))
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
(set FileTableMapping.__index FileTableMapping)
(set FileTableMapping.className "FileTableMapping")
(set FileTableMapping.javaClassName "org.allbinary.data.tree.dom.FileTableMapping")
(set FileTableMapping.java_implements " TableMappingInterface ")
(do
  (set FileTableMapping.java_interfaces (fn []
      [TableMappingInterface])))
(fn FileTableMapping._init_fields [self]
  (if (= self.file nil)
    (do
      (set self.file nil))))
(fn FileTableMapping._jinit [self file]
  (FileTableMapping._init_fields self)
  (set self.file file)
  self)
(fn FileTableMapping.new [...]
  (var self (setmetatable {} FileTableMapping))
  (FileTableMapping._jinit self ...)
  self)
(fn FileTableMapping.getKey [self]
  (self.file:getPath))
(fn FileTableMapping.toVector [self]
  (var filePropertyVector (BasicArrayListD.new))
  (filePropertyVector:add (self.file:getAbsolutePath))
  (filePropertyVector:add (self.file:getCanonicalPath))
  (filePropertyVector:add (self.file:getName))
  (filePropertyVector:add (self.file:getParent))
  (filePropertyVector:add (self.file:getPath))
  filePropertyVector)
(fn FileTableMapping.toHashMap [self]
  (var filePropertyHashMap (: (StdUtil.getInstance) "createHashMap"))
  (var pathData (AbPathData.getInstance))
  (var pathUtil (PathUtil.getInstance))
  (var rootFileName (pathData:getNameFromPath (pathUtil:getWithoutExtension (self.file:getPath))))
  (var fileData (FileData.getInstance))
  (filePropertyHashMap:put fileData.ROOT_NAME rootFileName)
  (filePropertyHashMap:put fileData.ISFILE (tostring (tostring (self.file:isFile))))
  (filePropertyHashMap:put fileData.ISDIRECTORY (tostring (tostring (self.file:isDirectory))))
  (filePropertyHashMap:put fileData.ISHIDDEN (tostring (tostring (self.file:isHidden))))
  (filePropertyHashMap:put fileData.ISABSOLUTE (tostring (tostring (self.file:isAbsolute))))
  (filePropertyHashMap:put fileData.ABSOLUTE_PATH (self.file:getAbsolutePath))
  (filePropertyHashMap:put fileData.CANONICAL_PATH (self.file:getCanonicalPath))
  (filePropertyHashMap:put fileData.NAME (self.file:getName))
  (filePropertyHashMap:put fileData.PARENT (self.file:getParent))
  (filePropertyHashMap:put fileData.PATH (self.file:getPath))
  filePropertyHashMap)
FileTableMapping

