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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TableMappingInterface (java_lazy "org.allbinary.data.tables.TableMappingInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileData (java_lazy "org.allbinary.logic.io.file.FileData"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var PathUtil (java_lazy "org.allbinary.logic.io.path.PathUtil"))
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
(set FileTableMapping.__index FileTableMapping)
(set FileTableMapping.className "FileTableMapping")
(set FileTableMapping.javaClassName "org.allbinary.data.tree.dom.FileTableMapping")
(set FileTableMapping.java_implements " TableMappingInterface ")
(do
  (set FileTableMapping.java_interfaces (fn []
      [TableMappingInterface])))
(fn FileTableMapping._init_fields [self]
  (if (= self.file_pFileTableMapping nil)
    (do
      (set self.file_pFileTableMapping nil))))
(fn FileTableMapping._jinit [self file]
  (FileTableMapping._init_fields self)
  (set self.file_pFileTableMapping file)
  self)
(fn FileTableMapping.new [...]
  (var self (setmetatable {} FileTableMapping))
  (FileTableMapping._jinit self ...)
  self)
(fn FileTableMapping.getKey [self]
  (self.file_pFileTableMapping:getPath))
(fn FileTableMapping.toVector [self]
  (var filePropertyVector (BasicArrayListD.new))
  (filePropertyVector:add (self.file_pFileTableMapping:getAbsolutePath))
  (filePropertyVector:add (self.file_pFileTableMapping:getCanonicalPath))
  (filePropertyVector:add (self.file_pFileTableMapping:getName))
  (filePropertyVector:add (self.file_pFileTableMapping:getParent))
  (filePropertyVector:add (self.file_pFileTableMapping:getPath))
  filePropertyVector)
(fn FileTableMapping.toHashMap [self]
  (var filePropertyHashMap (: (StdUtil.getInstance) "createHashMap"))
  (var pathData (AbPathData.getInstance))
  (var pathUtil (PathUtil.getInstance))
  (var rootFileName (pathData:getNameFromPath (pathUtil:getWithoutExtension (self.file_pFileTableMapping:getPath))))
  (var fileData (FileData.getInstance))
  (filePropertyHashMap:put fileData.ROOT_NAME rootFileName)
  (filePropertyHashMap:put fileData.ISFILE ((. (require "allbinary_java") "to_string") (tostring (self.file_pFileTableMapping:isFile))))
  (filePropertyHashMap:put fileData.ISDIRECTORY ((. (require "allbinary_java") "to_string") (tostring (self.file_pFileTableMapping:isDirectory))))
  (filePropertyHashMap:put fileData.ISHIDDEN ((. (require "allbinary_java") "to_string") (tostring (self.file_pFileTableMapping:isHidden))))
  (filePropertyHashMap:put fileData.ISABSOLUTE ((. (require "allbinary_java") "to_string") (tostring (self.file_pFileTableMapping:isAbsolute))))
  (filePropertyHashMap:put fileData.ABSOLUTE_PATH (self.file_pFileTableMapping:getAbsolutePath))
  (filePropertyHashMap:put fileData.CANONICAL_PATH (self.file_pFileTableMapping:getCanonicalPath))
  (filePropertyHashMap:put fileData.NAME (self.file_pFileTableMapping:getName))
  (filePropertyHashMap:put fileData.PARENT (self.file_pFileTableMapping:getParent))
  (filePropertyHashMap:put fileData.PATH (self.file_pFileTableMapping:getPath))
  filePropertyHashMap)
FileTableMapping

