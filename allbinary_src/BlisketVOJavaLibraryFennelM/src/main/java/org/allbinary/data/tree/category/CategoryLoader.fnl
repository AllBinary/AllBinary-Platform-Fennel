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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CategoryLoader {})
(tset package.loaded "org.allbinary.data.tree.category.CategoryLoader" CategoryLoader)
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
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
(var CategoryFactoryInterface (java_lazy "org.allbinary.business.category.CategoryFactoryInterface"))
(var CategoryInterface (java_lazy "org.allbinary.business.category.CategoryInterface"))
(var CategoryProperties (java_lazy "org.allbinary.business.category.properties.CategoryProperties"))
(var CategoryPropertiesInterface (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesInterface"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CryptFileReader (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileReader"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var CategoryModifierTree (require "org.allbinary.data.tree.category.CategoryModifierTree"))
(var CategoryLoaderInterface (require "org.allbinary.data.tree.category.CategoryLoaderInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set CategoryLoader.__index CategoryLoader)
(set CategoryLoader.className "CategoryLoader")
(set CategoryLoader.javaClassName "org.allbinary.data.tree.category.CategoryLoader")
(setmetatable CategoryLoader {"__index" CategoryModifierTree})
(set CategoryLoader.java_implements " CategoryLoaderInterface ")
(do
  (set CategoryLoader.java_interfaces (fn []
      [CategoryLoaderInterface])))
(fn CategoryLoader._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn CategoryLoader._jinit [self categoryFactoryInterface]
  (java_super_init CategoryModifierTree self categoryFactoryInterface)
  (CategoryLoader._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (self.logUtil:putF self.commonStrings.START self "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)")))
  self)
(fn CategoryLoader.new [...]
  (var self (setmetatable {} CategoryLoader))
  (CategoryLoader._jinit self ...)
  self)
(fn CategoryLoader.getDoc [self categoryInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal (: (categoryInterface:getProperties) "getPath" (categoryInterface:getHierarchy)) nil))
        (do
          (if (rawequal (: (categoryInterface:getHierarchy) "getLevel") 1)
            (do
              (var rootAbFile (AbFile.createAbFileFromAbPath (categoryInterface:getRootFilePath)))
              (if (not (pick-values 1 (rootAbFile:isDirectory)))
                (do
                  (rootAbFile:mkdirs)
                  (if (not (pick-values 1 (rootAbFile:isDirectory)))
                    (do
                      (error ((. (require "java.lang.Exception") "new") "Could Not Create Directory") 0)))
                  (self:save categoryInterface)))))
          (var fileAbPath (categoryInterface:getFilePath))
          (var cryptFileReader (CryptFileReader.new (. (CategoryData.getInstance) "UNCRYPTED_EXTENSION") (. (CategoryData.getInstance) "ENCRYPTED_EXTENSION")))
          (var document (DomDocumentHelper.create (cryptFileReader:get fileAbPath)))
          (do
            (values "__jreturn" document)))
        (do
          (error ((. (require "java.lang.Exception") "new") "Null Category") 0)
          (values))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (var (try_ok try_error try_value) (pcall (fn []
      (categoryInterface:log)
      (values))))
          (if (not try_ok)
            (do
              (var e2 try_error)
              (if (not= (type e2) "table")
                (do
                  (set e2 ((. (require "java.lang.RuntimeException") "new") (tostring e2)))))
              (self.logUtil:put "Could Not Log Category" self "getDoc" e)))
          (self.logUtil:put self.commonStrings.FAILURE self "getDoc" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload CategoryLoader "getDoc" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CategoryInterface"))))))
(fn CategoryLoader.get_j1_1 [self categoryInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var document (self:getDoc categoryInterface))
      (var categoryNode (DomSearchHelper.getNode (. (CategoryData.getInstance) "NAME") (document:getChildNodes)))
      (do
        (values "__jreturn" (self:addProperties categoryInterface (categoryNode:getChildNodes)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn CategoryLoader.get_j1_2 [self document]
  (var (try_ok try_error try_value) (pcall (fn []
      (var categoryNode (DomSearchHelper.getNode (. (CategoryData.getInstance) "NAME") (document:getChildNodes)))
      (var loadedCategoryInterface (self.categoryFactoryInterface:getRootInstanceFromNode categoryNode))
      (do
        (values "__jreturn" (self:addProperties loadedCategoryInterface (categoryNode:getChildNodes)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn CategoryLoader.get [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:get_j1 ...))
    (do
      (var parent (. (getmetatable CategoryLoader) "__index"))
      (if parent.get
        (do
          (parent.get self ...))
        (do
          (error (.. "No method get takes " (.. count " arguments")))
          (values))))))
(set CategoryLoader.get__jdispatcher CategoryLoader.get)
(fn CategoryLoader.get_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "CategoryInterface")))
    (do
      (CategoryLoader.get_j1_1 self ...))
    (do
      (CategoryLoader.get_j1_2 self ...))))
(fn CategoryLoader.getAll_j1_1 [self categoryInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var document (self:getDoc categoryInterface))
      (do
        (values "__jreturn" (self:getAll document))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn CategoryLoader.getAll_j1_2 [self document]
  (var (try_ok try_error try_value) (pcall (fn []
      (var categoryNode (DomSearchHelper.getNode (. (CategoryData.getInstance) "NAME") (document:getChildNodes)))
      (var loadedCategoryInterface (self.categoryFactoryInterface:getRootInstanceFromNode categoryNode))
      (do
        (values "__jreturn" (self:addProperties loadedCategoryInterface (categoryNode:getChildNodes)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn CategoryLoader.getAll_j2 [self parentCategoryInterface categoryNodeList]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal categoryNodeList nil))
        (do
          (for [index 0 (- (categoryNodeList:getLength) 1)]
            (var categoryNode (categoryNodeList:item index))
            (if (and (not (rawequal categoryNode nil)) (rawequal (: (categoryNode:getNodeName) "compareTo" (. (CategoryData.getInstance) "NAME")) 0))
              (do
                (var categoryInterface (self.categoryFactoryInterface:getInstance (: (parentCategoryInterface:getHierarchy) "getRoot") parentCategoryInterface categoryNode))
                (parentCategoryInterface:addChild categoryInterface))))))
      (do
        (values "__jreturn" parentCategoryInterface)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn CategoryLoader.getAll [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getAll_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:getAll_j2 ...))
        (do
          (var parent (. (getmetatable CategoryLoader) "__index"))
          (if parent.getAll
            (do
              (parent.getAll self ...))
            (do
              (error (.. "No method getAll takes " (.. count " arguments")))
              (values))))))))
(set CategoryLoader.getAll__jdispatcher CategoryLoader.getAll)
(fn CategoryLoader.getAll_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "CategoryInterface")))
    (do
      (CategoryLoader.getAll_j1_1 self ...))
    (do
      (CategoryLoader.getAll_j1_2 self ...))))
(fn CategoryLoader.addProperties [self loadedCategoryInterface categoryNodeList]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal categoryNodeList nil))
        (do
          (for [index 0 (- (categoryNodeList:getLength) 1)]
            (var categoryNode (categoryNodeList:item index))
            (if (and (not (rawequal categoryNode nil)) (rawequal (: (categoryNode:getNodeName) "compareTo" (. (CategoryData.getInstance) "NAME")) 0))
              (do
                (var categoryPropertiesInterface (CategoryProperties.new categoryNode))
                (loadedCategoryInterface:addChildProperty categoryPropertiesInterface))))))
      (do
        (values "__jreturn" loadedCategoryInterface)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload CategoryLoader "addProperties" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CategoryInterface"))) (or (= java_a2 nil) (java_is java_a2 "NodeList"))))))
CategoryLoader

