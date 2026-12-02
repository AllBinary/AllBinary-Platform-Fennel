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
;; package admin.taghelpers
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CategoryRequestHelper {})
(tset package.loaded "admin.taghelpers.CategoryRequestHelper" CategoryRequestHelper)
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
(var Map (java_lazy "java.util.Map"))
(var Set (java_lazy "java.util.Set"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var CategoryComponent (java_lazy "org.allbinary.business.category.CategoryComponent"))
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
(var CategoryInterface (java_lazy "org.allbinary.business.category.CategoryInterface"))
(var StoreCategoryFactory (java_lazy "org.allbinary.business.category.store.StoreCategoryFactory"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var CategoryLoaderFactory (java_lazy "org.allbinary.data.tree.category.CategoryLoaderFactory"))
(var CategoryLoaderInterface (java_lazy "org.allbinary.data.tree.category.CategoryLoaderInterface"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var TransformInfoBasic (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoBasic"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var ModifyTable (require "admin.taghelpers.ModifyTable"))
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
(set CategoryRequestHelper.__index CategoryRequestHelper)
(set CategoryRequestHelper.className "CategoryRequestHelper")
(set CategoryRequestHelper.javaClassName "admin.taghelpers.CategoryRequestHelper")
(setmetatable CategoryRequestHelper {"__index" ModifyTable})
(fn CategoryRequestHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.pageContext nil)
    (do
      (set self.pageContext nil)))
  (if (= self.hashMap nil)
    (do
      (set self.hashMap nil)))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.categoryLoaderInterface nil)
    (do
      (set self.categoryLoaderInterface nil)))
  (if (= self.categoryInterface nil)
    (do
      (set self.categoryInterface nil)))
  (if (= self.childCategoryInterface nil)
    (do
      (set self.childCategoryInterface nil)))
  (if (= self.transformInfoInterface nil)
    (do
      (set self.transformInfoInterface nil))))
(fn CategoryRequestHelper._jinit [self hashMap pageContext]
  (java_super_init ModifyTable self)
  (CategoryRequestHelper._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.request (pageContext:getRequest))
      (set self.pageContext pageContext)
      (set self.hashMap hashMap)
      (self:getXmlData)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "CategoryRequestHelper()" e)))))
  self)
(fn CategoryRequestHelper.new [...]
  (var self (setmetatable {} CategoryRequestHelper))
  (CategoryRequestHelper._jinit self ...)
  self)
(fn CategoryRequestHelper.getXmlData [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var map (self.request:getParameterMap))
      (var categoryData (CategoryData.getInstance))
      (var keys (map:keySet))
      (var keyArray (keys:toArray))
      (var size (or keyArray.n (length keyArray)))
      (if (> size 0)
        (do
          (var xmlRequest (. keyArray 1))
          (var index 1)
          (var jf_brk_30 false)
          (while (and (not jf_brk_30) (and (< index size) (not (= (string.sub xmlRequest 1 (length CategoryRequestHelper.categoryRequest)) CategoryRequestHelper.categoryRequest))))
            (set xmlRequest (. keyArray (+ index 1)))
            (if (= (string.sub xmlRequest 1 (length CategoryRequestHelper.categoryRequest)) CategoryRequestHelper.categoryRequest)
              (do
                (set jf_brk_30 true))))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
            (do
              (self.logUtil:putF xmlRequest self "getXmlData()")))
          (var document (DomDocumentHelper.create xmlRequest))
          (var requestNode (DomSearchHelper.getNode categoryData.REQUEST (document:getChildNodes)))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
            (do
              (self.logUtil:putF (XmlDocumentHelper.toString document) self "getXmlData()")))
          (self:setCategoryLoader requestNode)
          (var parentCategoryNode (DomSearchHelper.getNode categoryData.PARENT (requestNode:getChildNodes)))
          (var categoryNode (DomSearchHelper.getNode categoryData.NAME (parentCategoryNode:getChildNodes)))
          (set self.categoryInterface (: (StoreCategoryFactory.new self.transformInfoInterface) "getRootInstanceFromNode" categoryNode))
          (set self.categoryInterface (self.categoryLoaderInterface:get self.categoryInterface))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
            (do
              (self.categoryInterface:log)
              (self.logUtil:putF "Loaded Parent Category" self "getXmlData()")))
          (var childCategoryNode (DomSearchHelper.getNodeNoThrow categoryData.NAME (requestNode:getChildNodes)))
          (if (not (rawequal childCategoryNode nil))
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
                (do
                  (self.logUtil:putF "Loading Child Category" self "getXmlData()")))
              (set self.childCategoryInterface (: (StoreCategoryFactory.new self.transformInfoInterface) "getInstance" childCategoryNode))
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
                (do
                  (self.childCategoryInterface:log)
                  (self.logUtil:putF "Loaded Child Category" self "getXmlData()"))))
            (do
              (set self.childCategoryInterface self.categoryInterface))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getXmlData()" e))))))
(java_overload CategoryRequestHelper "getXmlData" 0)
(fn CategoryRequestHelper.setCategoryLoader [self requestNode]
  (var storeNameNode (DomSearchHelper.getNode (. (StoreFrontData.getInstance) "NAME") (requestNode:getChildNodes)))
  (if (not (rawequal storeNameNode nil))
    (do
      (var storeName (DomNodeHelper.getTextNodeValue storeNameNode))
      (if (not (rawequal storeName nil))
        (do
          (var storeFrontInterface (StoreFrontFactory.getInstance storeName))
          (set self.transformInfoInterface (TransformInfoBasic.new storeFrontInterface self.hashMap self.pageContext))
          (if (rawequal self.transformInfoInterface nil)
            (do
              (error ((. (require "java.lang.Exception") "new") "TransformInfo null") 0)))
          (var storeCategoryFactory (StoreCategoryFactory.new self.transformInfoInterface))
          (set self.categoryLoaderInterface (CategoryLoaderFactory.getInstance storeCategoryFactory)))
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Store Name Error: ") ((. (require "allbinary_java") "to_string") storeName))) 0))))))
(do
  (java_overload CategoryRequestHelper "setCategoryLoader" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Node"))))))
(fn CategoryRequestHelper.insert [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Successfully Added the following to the Category table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF "inserting" self "insert()")))
      (self.categoryLoaderInterface:insert self.categoryInterface self.childCategoryInterface)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "insert()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to add item to Category")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "insert()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload CategoryRequestHelper "insert" 0)
(fn CategoryRequestHelper.delete [self]
  (var jf_ret_36 false)
  (var jf_val_36 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Successfully Removed ") ((. (require "allbinary_java") "to_string") (. (CategoryData.getInstance) "NAME")))) ((. (require "allbinary_java") "to_string") "="))) ((. (require "allbinary_java") "to_string") (self.childCategoryInterface:getPath))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF "Deleting" self "delete()")))
      (self.categoryLoaderInterface:delete self.categoryInterface self.childCategoryInterface)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "delete()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var (try_ok try_error try_value) (pcall (fn []
      (var error (.. ((. (require "allbinary_java") "to_string") "Failed to remove category: ") ((. (require "allbinary_java") "to_string") (self.childCategoryInterface:getPath))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "delete()" e)))
      (do
        (values "__jreturn" error)))))
      (if (not try_ok)
        (do
          (var e2 try_error)
          (if (not= (type e2) "table")
            (do
              (set e2 ((. (require "java.lang.RuntimeException") "new") (tostring e2)))))
          (var error "Failed to remove category and show the path of the failed category")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "delete()" e2)))
          (set jf_ret_36 true) (set jf_val_36 error)))
      (when (not jf_ret_36)
        (if (and try_ok (= try_error "__jreturn"))
          (do
            (set jf_ret_36 true) (set jf_val_36 try_value))))))
  (if jf_ret_36 jf_val_36
    (do
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload CategoryRequestHelper "delete" 0)
(fn CategoryRequestHelper.viewCategory [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var document (: (CategoryComponent.new self.childCategoryInterface) "toXmlDoc"))
      (var xmlString (XmlDocumentHelper.toString document))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF xmlString self "viewCategory()")))
      (do
        (values "__jreturn" xmlString)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to get Category")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "viewCategory()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload CategoryRequestHelper "viewCategory" 0)
(fn CategoryRequestHelper.viewCategories [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (. (StringUtil.getInstance) "EMPTY_STRING"))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "viewCategories()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to view Categories table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "viewCategories()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload CategoryRequestHelper "viewCategories" 0)
(fn CategoryRequestHelper.update [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "New Item Successfully added")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "update()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to add Item")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "update()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload CategoryRequestHelper "update" 0)
(set CategoryRequestHelper.categoryRequest (tostring (: (: (: (StringMaker.new) "append" "<") "append" (. (CategoryData.getInstance) "REQUEST")) "append" ">")))
CategoryRequestHelper

