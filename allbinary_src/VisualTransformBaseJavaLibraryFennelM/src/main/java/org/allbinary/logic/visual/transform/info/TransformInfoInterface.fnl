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
;; package org.allbinary.logic.visual.transform.info
(var TransformInfoInterface {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoInterface" TransformInfoInterface)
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
(var TableMappingInterface (require "org.allbinary.data.tables.TableMappingInterface"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var TransformInfoObjectConfigInterface (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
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
(set TransformInfoInterface.__index TransformInfoInterface)
(set TransformInfoInterface.className "TransformInfoInterface")
(set TransformInfoInterface.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoInterface")
(setmetatable TransformInfoInterface {"__index" TableMappingInterface})
(do
  (set TransformInfoInterface.java_interfaces (fn []
      [TableMappingInterface])))
(fn TransformInfoInterface.log [self]
  (error "abstract method log")
  (values))
(fn TransformInfoInterface.override [self hashMap]
  (error "abstract method override")
  (values))
(fn TransformInfoInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn TransformInfoInterface.setStoreName [self value]
  (error "abstract method setStoreName")
  (values))
(fn TransformInfoInterface.getStoreName [self]
  (error "abstract method getStoreName")
  (values))
(fn TransformInfoInterface.getObjectFile [self]
  (error "abstract method getObjectFile")
  (values))
(fn TransformInfoInterface.getObject [self]
  (error "abstract method getObject")
  (values))
(fn TransformInfoInterface.getTemplateFilePath [self]
  (error "abstract method getTemplateFilePath")
  (values))
(fn TransformInfoInterface.getTemplateFile [self]
  (error "abstract method getTemplateFile")
  (values))
(fn TransformInfoInterface.getTemplate [self]
  (error "abstract method getTemplate")
  (values))
(fn TransformInfoInterface.getDataFilePath [self]
  (error "abstract method getDataFilePath")
  (values))
(fn TransformInfoInterface.getDataFile [self]
  (error "abstract method getDataFile")
  (values))
(fn TransformInfoInterface.getDataDocument [self]
  (error "abstract method getDataDocument")
  (values))
(fn TransformInfoInterface.setName [self value]
  (error "abstract method setName")
  (values))
(fn TransformInfoInterface.setObjectFile [self value]
  (error "abstract method setObjectFile")
  (values))
(fn TransformInfoInterface.setObject [self anyType]
  (error "abstract method setObject")
  (values))
(fn TransformInfoInterface.setObjectConfigInterface [self transformInfoObjectConfigInterface]
  (error "abstract method setObjectConfigInterface")
  (values))
(fn TransformInfoInterface.getObjectConfigInterface [self]
  (error "abstract method getObjectConfigInterface")
  (values))
(fn TransformInfoInterface.setTemplateFile [self value]
  (error "abstract method setTemplateFile")
  (values))
(fn TransformInfoInterface.setTemplate [self value]
  (error "abstract method setTemplate")
  (values))
(fn TransformInfoInterface.setDataFile [self value]
  (error "abstract method setDataFile")
  (values))
(fn TransformInfoInterface.setData [self value]
  (error "abstract method setData")
  (values))
(fn TransformInfoInterface.setChild [self]
  (error "abstract method setChild")
  (values))
(fn TransformInfoInterface.isChild [self]
  (error "abstract method isChild")
  (values))
TransformInfoInterface

