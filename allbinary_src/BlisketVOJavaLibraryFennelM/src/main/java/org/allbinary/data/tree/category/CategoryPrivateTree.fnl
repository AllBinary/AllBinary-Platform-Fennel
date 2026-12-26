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
;; package org.allbinary.data.tree.category
(var CategoryPrivateTree {})
(tset package.loaded "org.allbinary.data.tree.category.CategoryPrivateTree" CategoryPrivateTree)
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
(var CategoryComponent (java_lazy "org.allbinary.business.category.CategoryComponent"))
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
(var CategoryFactoryInterface (java_lazy "org.allbinary.business.category.CategoryFactoryInterface"))
(var CategoryInterface (java_lazy "org.allbinary.business.category.CategoryInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CryptFileWriter (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileWriter"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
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
(set CategoryPrivateTree.__index CategoryPrivateTree)
(set CategoryPrivateTree.className "CategoryPrivateTree")
(set CategoryPrivateTree.javaClassName "org.allbinary.data.tree.category.CategoryPrivateTree")
(fn CategoryPrivateTree._init_fields [self]
  (set self.lockObject (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.categoryFactoryInterface nil)
    (do
      (set self.categoryFactoryInterface nil))))
(fn CategoryPrivateTree._jinit [self categoryFactoryInterface]
  (CategoryPrivateTree._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF commonStrings.START self "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)")))
  (set self.categoryFactoryInterface categoryFactoryInterface)
  self)
(fn CategoryPrivateTree.new [...]
  (var self (setmetatable {} CategoryPrivateTree))
  (CategoryPrivateTree._jinit self ...)
  self)
(fn CategoryPrivateTree.save [self categoryInterface]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
      (do
        (self.logUtil:putF (.. "Saving Category File: " ((. (require "allbinary_java") "to_string") (categoryInterface:getFilePath))) self "save()")))
    (var document (: (CategoryComponent.new categoryInterface) "toXmlDoc"))
    (var cryptFileWriter (CryptFileWriter.new (. (CategoryData.getInstance) "UNCRYPTED_EXTENSION") (. (CategoryData.getInstance) "ENCRYPTED_EXTENSION")))
    (cryptFileWriter:write (categoryInterface:getFilePath) document)
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
      (do
        (self.logUtil:putF "end" self "save()")))))
(fn CategoryPrivateTree.delete [self categoryInterface]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (categoryInterface:isLeaf)
      (do
        (var categoryFile (AbFile.createAbFileFromAbPath (categoryInterface:getFilePath)))
        (if (categoryFile:delete)
          (do
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
              (do
                (self.logUtil:putF (.. "Removed: " ((. (require "allbinary_java") "to_string") (categoryInterface:getFilePath))) self "delete(CategoryInterface)"))))))
      (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
          (do
            (self.logUtil:putF "Not a leaf unable to remove" self "delete(CategoryInterface)")))))))
CategoryPrivateTree

