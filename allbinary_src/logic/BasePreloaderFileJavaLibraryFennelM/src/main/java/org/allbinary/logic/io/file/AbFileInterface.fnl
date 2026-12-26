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
(var FilenameFilter (java_lazy "java.io.FilenameFilter"))
(var IOException (java_lazy "java.io.IOException"))
(var URI (java_lazy "java.net.URI"))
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

