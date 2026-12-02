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
;; package views.generic.inventory
(var InventorySearch {})
(tset package.loaded "views.generic.inventory.InventorySearch" InventorySearch)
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
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var StaticPagesEntity (java_lazy "org.allbinary.data.tables.staticpages.StaticPagesEntity"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SearchParams (java_lazy "org.allbinary.logic.control.search.SearchParams"))
(var SearchRequest (java_lazy "org.allbinary.logic.control.search.SearchRequest"))
(var InputOutputTypeData (java_lazy "org.allbinary.logic.io.InputOutputTypeData"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var InventoryViewSearchInterface (java_lazy "views.admin.inventory.listings.InventoryViewSearchInterface"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var InventorySearchProductUtil (java_lazy "views.generic.inventory.InventorySearchProductUtil"))
(var InventorySearchUtil (java_lazy "views.generic.inventory.InventorySearchUtil"))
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
(set InventorySearch.__index InventorySearch)
(set InventorySearch.className "InventorySearch")
(set InventorySearch.javaClassName "views.generic.inventory.InventorySearch")
(set InventorySearch.java_implements " InventoryViewSearchInterface ")
(do
  (set InventorySearch.java_interfaces (fn []
      [InventoryViewSearchInterface])))
(fn InventorySearch._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.basicItemData (BasicItemData.getInstance))
  (if (= self.searchRequest nil)
    (do
      (set self.searchRequest nil))))
(fn InventorySearch._jinit [self searchRequest]
  (InventorySearch._init_fields self)
  (set self.searchRequest searchRequest)
  self)
(fn InventorySearch.new [...]
  (var self (setmetatable {} InventorySearch))
  (InventorySearch._jinit self ...)
  self)
(fn InventorySearch.searchSingleStaticPage [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var storeFront (self.searchRequest:getStoreFront))
      (var searchParams (self.searchRequest:getParams))
      (var columnValueHashMap (searchParams:get))
      (var file (: (StaticPagesEntity.new) "getFile" (storeFront:getName) (: (Replace.new "-" (. (CommonSeps.getInstance) "SPACE")) "all" (columnValueHashMap:get self.basicItemData.KEYWORDS))))
      (if (: (StringValidationUtil.getInstance) "isEmpty" file)
        (do
          (do
            (values "__jreturn" nil)))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append (storeFront:getCurrentHostName))
          (stringBuffer:append (storeFront:getCurrentHostNamePath))
          (stringBuffer:append (storeFront:getStaticPath))
          (stringBuffer:append file)
          (stringBuffer:append (: (self.searchRequest:getParams) "getEndPage"))
          (stringBuffer:append (. (AbPathData.getInstance) "EXTENSION_SEP"))
          (stringBuffer:append (. (InputOutputTypeData.getInstance) "DEFAULT"))
          (var filePath (: (Replace.new (. (CommonSeps.getInstance) "SPACE") "%20") "all" (tostring stringBuffer)))
          (do
            (values "__jreturn" filePath)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "searchSingleStaticPage" e)))
      (error ((. (require "java.lang.Exception") "new") "Failed retrieve Single Product Page Static") 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn InventorySearch.searchSingleDynamicPage [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var str (self:search))
      (do
        (values "__jreturn" (. str (+ ((. (require "allbinary_java") "number_value") (: (self.searchRequest:getParams) "getStartPageInt") "intValue") 1)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "searchSingleDynamicPage" e)))
      (error ((. (require "java.lang.Exception") "new") "Failed retrieve Single Product Page Dynamically") 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn InventorySearch.search [self]
  (var abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (var inventorySearchUtil (InventorySearchUtil.getInstance))
  (var vector (inventorySearchUtil:getBasicItemIdColumn self.searchRequest))
  (inventorySearchUtil:search abeClientInformation self.searchRequest vector))
(fn InventorySearch.getProduct [self product]
  (var abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (: (InventorySearchProductUtil.getInstance) "getProduct" abeClientInformation self.searchRequest product))
InventorySearch

