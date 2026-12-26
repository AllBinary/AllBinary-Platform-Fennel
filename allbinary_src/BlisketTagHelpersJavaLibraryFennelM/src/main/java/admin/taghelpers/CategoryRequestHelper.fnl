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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_20 false)
        (var jf_val_20 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "CategoryRequestHelper()" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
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
          (var jf_brk_39 false)
          (while (and (not jf_brk_39) (and (< index size) (not (= (string.sub xmlRequest 1 (length CategoryRequestHelper.categoryRequest)) CategoryRequestHelper.categoryRequest))))
            (set xmlRequest (. keyArray (+ index 1)))
            (if (= (string.sub xmlRequest 1 (length CategoryRequestHelper.categoryRequest)) CategoryRequestHelper.categoryRequest)
              (do
                (set jf_brk_39 true))))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "getXmlData()" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload CategoryRequestHelper "getXmlData" 0 nil "")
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
          (error ((. (require "java.lang.Exception") "new") (.. "Store Name Error: " ((. (require "allbinary_java") "to_string") storeName))) 0))))))
(do
  (java_overload CategoryRequestHelper "setCategoryLoader" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Node")))) "ClassOrInterfaceType:Node"))
(fn CategoryRequestHelper.insert [self]
  (var jf_ret_43 false)
  (var jf_val_43 nil)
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to add item to Category")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "insert()" e)))
          (set jf_ret_43 true) (set jf_val_43 error)))))
  (if jf_ret_43 jf_val_43
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload CategoryRequestHelper "insert" 0 nil "")
(fn CategoryRequestHelper.delete [self]
  (var jf_ret_45 false)
  (var jf_val_45 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (.. "Successfully Removed " (.. ((. (require "allbinary_java") "to_string") (. (CategoryData.getInstance) "NAME")) (.. "=" ((. (require "allbinary_java") "to_string") (self.childCategoryInterface:getPath))))))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var (try_ok try_error try_value) (pcall (fn []
      (var error (.. "Failed to remove category: " ((. (require "allbinary_java") "to_string") (self.childCategoryInterface:getPath))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "delete()" e)))
      (do
        (values "__jreturn" error)))))
          (if (not try_ok)
            (do
              (set try_error ((. (require "allbinary_java") "throwable") try_error))
              (if ((. (require "allbinary_java") "catches") try_error "Exception")
                (do
                  (set try_ok true)
                  (var e2 try_error)
                  (var error "Failed to remove category and show the path of the failed category")
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
                    (do
                      (self.logUtil:put self.commonStrings.EXCEPTION self "delete()" e2)))
                  (set jf_ret_45 true) (set jf_val_45 error)))))
          (when (not jf_ret_45)
            (if (not try_ok)
              (do
                (error try_error 0)))
            (if (and try_ok (= try_error "__jreturn"))
              (do
                (set jf_ret_45 true) (set jf_val_45 try_value))))))))
  (if jf_ret_45 jf_val_45
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload CategoryRequestHelper "delete" 0 nil "")
(fn CategoryRequestHelper.viewCategory [self]
  (var jf_ret_48 false)
  (var jf_val_48 nil)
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to get Category")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "viewCategory()" e)))
          (set jf_ret_48 true) (set jf_val_48 error)))))
  (if jf_ret_48 jf_val_48
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload CategoryRequestHelper "viewCategory" 0 nil "")
(fn CategoryRequestHelper.viewCategories [self]
  (var jf_ret_50 false)
  (var jf_val_50 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (. (StringUtil.getInstance) "EMPTY_STRING"))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "viewCategories()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to view Categories table")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "viewCategories()" e)))
          (set jf_ret_50 true) (set jf_val_50 error)))))
  (if jf_ret_50 jf_val_50
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload CategoryRequestHelper "viewCategories" 0 nil "")
(fn CategoryRequestHelper.update [self]
  (var jf_ret_52 false)
  (var jf_val_52 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "New Item Successfully added")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "update()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to add Item")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "update()" e)))
          (set jf_ret_52 true) (set jf_val_52 error)))))
  (if jf_ret_52 jf_val_52
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload CategoryRequestHelper "update" 0 nil "")
(set CategoryRequestHelper.categoryRequest ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" "<") "append" (. (CategoryData.getInstance) "REQUEST")) "append" ">")))
CategoryRequestHelper

