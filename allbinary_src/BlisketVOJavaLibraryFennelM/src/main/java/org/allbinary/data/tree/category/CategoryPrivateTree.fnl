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
(set CategoryPrivateTree.__index CategoryPrivateTree)
(set CategoryPrivateTree.className "CategoryPrivateTree")
(set CategoryPrivateTree.javaClassName "org.allbinary.data.tree.category.CategoryPrivateTree")
(fn CategoryPrivateTree._init_fields [self]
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
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Saving Category File: ") ((. (require "allbinary_java") "to_string") (categoryInterface:getFilePath))) self "save()")))
  (var document (: (CategoryComponent.new categoryInterface) "toXmlDoc"))
  (var cryptFileWriter (CryptFileWriter.new (. (CategoryData.getInstance) "UNCRYPTED_EXTENSION") (. (CategoryData.getInstance) "ENCRYPTED_EXTENSION")))
  (cryptFileWriter:write (categoryInterface:getFilePath) document)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
    (do
      (self.logUtil:putF "end" self "save()"))))
(fn CategoryPrivateTree.delete [self categoryInterface]
  (if (categoryInterface:isLeaf)
    (do
      (var categoryFile (AbFile.createAbFileFromAbPath (categoryInterface:getFilePath)))
      (if (categoryFile:delete)
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Removed: ") ((. (require "allbinary_java") "to_string") (categoryInterface:getFilePath))) self "delete(CategoryInterface)"))))))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF "Not a leaf unable to remove" self "delete(CategoryInterface)"))))))
CategoryPrivateTree

