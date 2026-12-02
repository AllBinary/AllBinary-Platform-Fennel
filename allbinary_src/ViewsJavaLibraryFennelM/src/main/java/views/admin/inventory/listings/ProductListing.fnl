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
;; package views.admin.inventory.listings
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ProductListing {})
(tset package.loaded "views.admin.inventory.listings.ProductListing" ProductListing)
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
(var HashSet (java_lazy "java.util.HashSet"))
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var StoreFrontsEntity (java_lazy "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity"))
(var StaticPagesEntity (java_lazy "org.allbinary.data.tables.staticpages.StaticPagesEntity"))
(var InventoryEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SearchParams (java_lazy "org.allbinary.logic.control.search.SearchParams"))
(var SearchRequest (java_lazy "org.allbinary.logic.control.search.SearchRequest"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var DataOutputStreamFactory (java_lazy "org.allbinary.logic.io.DataOutputStreamFactory"))
(var InputOutputTypeData (java_lazy "org.allbinary.logic.io.InputOutputTypeData"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var Directory (java_lazy "org.allbinary.logic.io.file.directory.Directory"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var SpecialCharacterUtil (java_lazy "org.allbinary.logic.string.SpecialCharacterUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var UniqueTokens (java_lazy "org.allbinary.logic.string.tokens.UniqueTokens"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var InventoryColumnUtil (java_lazy "views.generic.inventory.InventoryColumnUtil"))
(var InventorySearchUtil (java_lazy "views.generic.inventory.InventorySearchUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var ProductListingInterface (require "views.admin.inventory.listings.ProductListingInterface"))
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
(set ProductListing.__index ProductListing)
(set ProductListing.className "ProductListing")
(set ProductListing.javaClassName "views.admin.inventory.listings.ProductListing")
(set ProductListing.java_implements " ProductListingInterface ")
(do
  (set ProductListing.java_interfaces (fn []
      [ProductListingInterface])))
(fn ProductListing._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.directory (Directory.getInstance))
  (set self.basicItemData (BasicItemData.getInstance))
  (if (= self.storeFronts nil)
    (do
      (set self.storeFronts nil)))
  (if (= self.staticPages nil)
    (do
      (set self.staticPages nil)))
  (if (= self.inventory nil)
    (do
      (set self.inventory nil)))
  (if (= self.searchRequest nil)
    (do
      (set self.searchRequest nil)))
  (set self.INVENTORY ".InventoryView"))
(fn ProductListing._jinit [self searchRequest]
  (ProductListing._init_fields self)
  (set self.searchRequest searchRequest)
  (set self.storeFronts (StoreFrontsEntity.new))
  (set self.staticPages (StaticPagesEntity.new))
  (set self.inventory (InventoryEntity.new))
  self)
(fn ProductListing.new [...]
  (var self (setmetatable {} ProductListing))
  (ProductListing._jinit self ...)
  self)
(fn ProductListing.getHashSet [self storeFront]
  (var inventoryColumnUtil (InventoryColumnUtil.getInstance))
  (var keywords (inventoryColumnUtil:getColumnWhereLike self.inventory (storeFront:getCategoryPath) self.basicItemData.KEYWORDS))
  (var subStoreVector (storeFront:getSubStores))
  (var size (subStoreVector:size))
  (for [index 0 (- size 1)]
    (var subStore (subStoreVector:get index))
    (var substoreKeywords (inventoryColumnUtil:getColumnWhereLike self.inventory (.. ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR")) ((. (require "allbinary_java") "to_string") subStore)) self.basicItemData.CATEGORY))
    (keywords:addAllList substoreKeywords))
  (var uniqueTokens (UniqueTokens.new))
  (var keywordHashSet (uniqueTokens:getWhithoutDashesAndSkipNumberOnlyTokens keywords))
  keywordHashSet)
(fn ProductListing.savePage [self file data]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "STATICPAGEGENERATIONLOGGING"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Creating File: ") ((. (require "allbinary_java") "to_string") file)) self "generateAll()")))
  (var newFile (AbFile.createAbFile file))
  (if (newFile:exists)
    (do
      (newFile:delete)))
  (newFile:createNewFile)
  (if (newFile:exists)
    (do
      (var idOutData (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" newFile))
      (idOutData:writeBytes data)
      (idOutData:flush)
      (: (StreamUtil.getInstance) "close" idOutData)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "STATICPAGEGENERATIONLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Wrote Total Bytes: ") ((. (require "allbinary_java") "to_string") (: newFile "length"))) self "generateAll()"))))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Could Not Create: ") ((. (require "allbinary_java") "to_string") file))) 0))))
(fn ProductListing.create [self keywordData keywordFilenameHashMap vector staticPath]
  (var stringBuffer (StringMaker.new))
  (var hashMap (SpecialCharacterUtil.getHashMap))
  (hashMap:put (. (CommonSeps.getInstance) "SPACE") (. (StringUtil.getInstance) "EMPTY_STRING"))
  (var pageName (: (Replace.new hashMap) "all" keywordData))
  (var searchParams (self.searchRequest:getParams))
  (searchParams:add self.basicItemData.KEYWORDS keywordData)
  (searchParams:setStartPage (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.searchRequest:setParams searchParams)
  (self.searchRequest:setFileBaseName pageName)
  (var abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (var inventorySearchUtil (InventorySearchUtil.getInstance))
  (var productListingPages (inventorySearchUtil:search abeClientInformation self.searchRequest vector))
  (var jf_brk_28 false)
  (for [index 0 (- (or productListingPages.n (length productListingPages)) 1) &until jf_brk_28]
    (if (rawequal (. productListingPages (+ index 1)) nil)
      (do
        (set jf_brk_28 true)))
    (when (not jf_brk_28)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "STATICPAGEGENERATIONLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Saving Listing: ") ((. (require "allbinary_java") "to_string") index)) self "generateAll()")))
      (var indexStr (. (StringUtil.getInstance) "EMPTY_STRING"))
      (if (> index 0)
        (do
          (set indexStr (tostring index))))
      (keywordFilenameHashMap:put keywordData (.. ((. (require "allbinary_java") "to_string") pageName) ((. (require "allbinary_java") "to_string") indexStr)))
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append (tostring staticPath))
      (stringBuffer:append pageName)
      (stringBuffer:append indexStr)
      (stringBuffer:append (. (AbPathData.getInstance) "EXTENSION_SEP"))
      (stringBuffer:append (. (InputOutputTypeData.getInstance) "DEFAULT"))
      (var file (tostring stringBuffer))
      (if (not (pick-values 1 (self.directory:create staticPath)))
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Could Not Create Directory: ") ((. (require "allbinary_java") "to_string") staticPath))) 0)))
      (self:savePage file (. productListingPages (+ index 1))))))
(fn ProductListing.addStaticPageInfoToDatabase [self storeFront keywordFilenameHashMap]
  (var keywordHashSet (keywordFilenameHashMap:keySet))
  (var keywordArray (keywordHashSet:toArray))
  (var size (or keywordArray.n (length keywordArray)))
  (for [index 0 (- size 1)]
    (var insertVector (BasicArrayListD.new))
    (var keywordData (. keywordArray (+ index 1)))
    (var fileName (keywordFilenameHashMap:get keywordData))
    (insertVector:add (storeFront:getName))
    (insertVector:add keywordData)
    (insertVector:add fileName)
    (self.staticPages:insert insertVector)))
(fn ProductListing.generateAll_j0 [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var storeFront (self.searchRequest:getStoreFront))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (URLGLOBALS.getWebappPath))
      (stringBuffer:append (storeFront:getName))
      (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
      (stringBuffer:append (storeFront:getStaticPath))
      (var staticPath (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "STATICPAGEGENERATIONLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Store Static Pages Path: ") ((. (require "allbinary_java") "to_string") staticPath)) self "generateAll()")))
      (var keywordHashSet (self:getHashSet storeFront))
      (var keywordArray (keywordHashSet:toArray))
      (var size (or keywordArray.n (length keywordArray)))
      (var keywordFilenameHashMap (: (StdUtil.getInstance) "createHashMap"))
      (if (rawequal size 0)
        (do
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append "Products For ")
          (stringBuffer:append (storeFront:getName))
          (stringBuffer:append " Store Not Found")
          (do
            (values "__jreturn" (tostring stringBuffer))))
        (do
          (var inventorySearchUtil (InventorySearchUtil.getInstance))
          (var vector (inventorySearchUtil:getBasicItemIdColumn self.searchRequest))
          (for [index 0 (- size 1)]
            (var keywordData (. keywordArray (+ index 1)))
            (if (> (length keywordData) 1)
              (do
                (self:create keywordData keywordFilenameHashMap vector staticPath))))
          (self:addStaticPageInfoToDatabase storeFront keywordFilenameHashMap)
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append "Static Files Generated Successfully For ")
          (stringBuffer:append (storeFront:getName))
          (stringBuffer:append " it used packages ")
          (stringBuffer:append (storeFront:getPackageLocation))
          (stringBuffer:append self.INVENTORY)
          (do
            (values "__jreturn" (tostring stringBuffer))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn ProductListing.generateAll_j1 [self storeName]
  (var storeName storeName)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (if (not (rawequal storeName nil))
        (do
          (if (not (rawequal (or (or (and (< storeName GLOBALS2.GENERATEALLSTORES) (- 1)) (and (> storeName GLOBALS2.GENERATEALLSTORES) 1)) 0) 0))
            (do
              (self.searchRequest:setStoreFront (self.storeFronts:getStoreFrontInterface storeName))
              (stringBuffer:append (self:generateAll))
              (stringBuffer:append "<br />"))
            (do
              (var storeFrontVector (self.storeFronts:getStoreFrontNames))
              (var size (storeFrontVector:size))
              (for [index 0 (- size 1)]
                (set storeName (storeFrontVector:get index))
                (self.searchRequest:setStoreFront (self.storeFronts:getStoreFrontInterface storeName))
                (stringBuffer:append (self:generateAll))
                (stringBuffer:append "<br />"))))
          (stringBuffer:append "All Static Pages Generated<br/>")
          (do
            (values "__jreturn" (tostring stringBuffer))))
        (do
          (do
            (values "__jreturn" "Generation Failed No Store Specified<br/>")))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn ProductListing.generateAll [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:generateAll_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:generateAll_j1 ...))
        (do
          (error (.. "No method generateAll takes " (.. count " arguments")))
          (values))))))
(set ProductListing.generateAll__jdispatcher ProductListing.generateAll)
ProductListing

