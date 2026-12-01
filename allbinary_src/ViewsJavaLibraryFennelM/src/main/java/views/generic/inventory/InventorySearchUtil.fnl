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
(var InventorySearchUtil {})
(tset package.loaded "views.generic.inventory.InventorySearchUtil" InventorySearchUtil)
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
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var InventoryData (java_lazy "org.allbinary.business.user.commerce.inventory.InventoryData"))
(var BasketData (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketData"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var BasicItemView (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemView"))
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
(var InventoryEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity"))
(var InventoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SearchData (java_lazy "org.allbinary.logic.control.search.SearchData"))
(var SearchParams (java_lazy "org.allbinary.logic.control.search.SearchParams"))
(var SearchRequest (java_lazy "org.allbinary.logic.control.search.SearchRequest"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var StoreTransformer (java_lazy "org.allbinary.logic.visual.transform.StoreTransformer"))
(var TransformDocumentInterface (java_lazy "org.allbinary.logic.visual.transform.data.TransformDocumentInterface"))
(var TransformStoreDocumentFactory (java_lazy "org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory"))
(var TransformInfoHttpSearch (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var InventoryColumnUtil (java_lazy "views.generic.inventory.InventoryColumnUtil"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set InventorySearchUtil.__index InventorySearchUtil)
(set InventorySearchUtil.className "InventorySearchUtil")
(set InventorySearchUtil.javaClassName "views.generic.inventory.InventorySearchUtil")
(fn InventorySearchUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.commonPhoneStrings (CommonPhoneStrings.getInstance))
  (set self.basicItemData (BasicItemData.getInstance)))
(fn InventorySearchUtil._jinit [self]
  (InventorySearchUtil._init_fields self)
  self)
(fn InventorySearchUtil.new []
  (InventorySearchUtil._jinit (setmetatable {} InventorySearchUtil)))
(fn InventorySearchUtil.getInstance []
  InventorySearchUtil.instance_f)
(fn InventorySearchUtil.getBasicItemIdColumn [self searchRequest]
  (var inventoryEntityInterface (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance"))
  (var storeFrontInterface (searchRequest:getStoreFront))
  (var inventorySearchUtil (InventoryColumnUtil.getInstance))
  (var column (inventorySearchUtil:getColumnWhereLike inventoryEntityInterface (storeFrontInterface:getCategoryPath) self.basicItemData.ID))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Number Of Items Found: ") ((. (require "allbinary_java") "to_string") (column:size))) self "search")))
  (var subStoreVector (storeFrontInterface:getSubStores))
  (var size (subStoreVector:size))
  (for [index 0 (- size 1)]
    (var subStore (subStoreVector:get index))
    (var substoreIdColumn (inventorySearchUtil:getColumnWhereLike inventoryEntityInterface subStore self.basicItemData.ID))
    (column:addAllList substoreIdColumn))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Number Of Items Found Including SubStores: ") ((. (require "allbinary_java") "to_string") (column:size))) self "search")))
  column)
(fn InventorySearchUtil.getNoResults [self viewDocumentInterface inventoryNode]
  (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.TOTAL_NUMBER_PAGES self.commonPhoneStrings.ZERO))
  (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.TOTAL_NUMBER_ITEMS self.commonPhoneStrings.ZERO))
  (var success (XmlDocumentHelper.toString (viewDocumentInterface:getDoc)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "No Results Xml: ") ((. (require "allbinary_java") "to_string") success)) self "search")))
  success)
(fn InventorySearchUtil.search [self abeClientInformation searchRequest column]
  (var (try_ok try_error try_value) (pcall (fn []
      (var inventoryEntityInterface (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance"))
      (var searchParams (searchRequest:getParams))
      (var startPage ((. (require "allbinary_java") "number_value") (searchParams:getStartPageInt) "intValue"))
      (var endPage ((. (require "allbinary_java") "number_value") (searchParams:getEndPageInt) "intValue"))
      (var pageLength ((. (require "allbinary_java") "number_value") (searchParams:getLengthInt) "intValue"))
      (var savedPagesInRange 0)
      (var columnValueHashMap (searchParams:get))
      (var keyword (: (Replace.new "-" (. (CommonSeps.getInstance) "SPACE")) "all" (columnValueHashMap:get self.basicItemData.KEYWORDS)))
      (if (: (StringValidationUtil.getInstance) "isEmpty" keyword)
        (do
          (do
            (values "__jreturn" nil)))
        (do
          (var stringBuffer (StringMaker.new))
          (if (>= startPage 0)
            (do
              (if (rawequal pageLength 0)
                (do
                  (set pageLength SearchData.DEFAULT_PAGE_LENGTH)))
              (var MAXPAGES 100)
              (var productListingPages (java_new_array nil MAXPAGES))
              (var documents (java_new_array nil MAXPAGES))
              (var inventoryNodes (java_new_array nil MAXPAGES))
              (set keyword (string.upper keyword))
              (var lastPage (- 1))
              (var numberOfResultsOnCurrentPage 0)
              (var numberOfResults 0)
              (var viewDocumentInterface (TransformStoreDocumentFactory.getInstance searchRequest))
              (var inventoryNode (: (viewDocumentInterface:getDoc) "createElement" InventoryData.INVENTORY))
              (: (viewDocumentInterface:getBaseNode) "appendChild" inventoryNode)
              (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.PAGE (tostring startPage)))
              (if (not (rawequal (searchRequest:getFileBaseName) nil))
                (do
                  (inventoryNode:appendChild (searchRequest:getFileBaseNameNode (viewDocumentInterface:getDoc)))))
              (var currentPage (- 1))
              (var size (column:size))
              (var jf_brk_20 false)
              (for [index 0 (- size 1) &until jf_brk_20]
                (var product (tostring (column:get index)))
                (var itemInterface (inventoryEntityInterface:getItem product))
                (var keywords (itemInterface:getKeywords))
                (set keywords (string.upper keywords))
                (if (not (rawequal (- (or (string.find keywords keyword 1 true) 0) 1) (- 1)))
                  (do
                    (if (and (>= (+ currentPage 1) startPage) (<= (+ currentPage 1) endPage))
                      (do
                        (var itemNode (: (BasicItemView.new itemInterface (BasicArrayListD.new)) "toXmlNode" (viewDocumentInterface:getDoc)))
                        (itemNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) BasketData.ITEMTOTALINBASKET self.commonPhoneStrings.ONE))
                        (inventoryNode:appendChild (itemNode:cloneNode true))))
                    (set currentPage (- (pick-values 1 (java_idiv (+ numberOfResults 1) pageLength)) 1))
                    (set numberOfResultsOnCurrentPage (+ numberOfResultsOnCurrentPage 1))
                    (if (< lastPage currentPage)
                      (do
                        (if (and (>= currentPage startPage) (<= currentPage endPage))
                          (do
                            (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE (tostring numberOfResultsOnCurrentPage)))
                            (tset documents (+ currentPage 1) (viewDocumentInterface:getDoc))
                            (tset inventoryNodes (+ currentPage 1) inventoryNode)
                            (set savedPagesInRange (+ savedPagesInRange 1))
                            (set viewDocumentInterface (TransformStoreDocumentFactory.getInstance searchRequest))
                            (set inventoryNode (: (viewDocumentInterface:getDoc) "createElement" InventoryData.INVENTORY))
                            (: (viewDocumentInterface:getBaseNode) "appendChild" inventoryNode)
                            (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.PAGE (tostring (+ currentPage 1))))
                            (if (not (rawequal (searchRequest:getFileBaseName) nil))
                              (do
                                (inventoryNode:appendChild (searchRequest:getFileBaseNameNode (viewDocumentInterface:getDoc)))))))
                        (set lastPage currentPage)
                        (set numberOfResultsOnCurrentPage 0)))
                    (set numberOfResults (+ numberOfResults 1))
                    (if (>= lastPage (- MAXPAGES 1))
                      (do
                        (set jf_brk_20 true))))))
              (if (and (> numberOfResultsOnCurrentPage 0) (and (>= (+ currentPage 1) startPage) (<= (+ currentPage 1) endPage)))
                (do
                  (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE (tostring (- numberOfResultsOnCurrentPage 1))))
                  (tset documents (+ (+ lastPage 1) 1) (viewDocumentInterface:getDoc))
                  (tset inventoryNodes (+ (+ lastPage 1) 1) inventoryNode)
                  (set savedPagesInRange (+ savedPagesInRange 1))))
              (if (> numberOfResultsOnCurrentPage 0)
                (do
                  (set lastPage (+ lastPage 1))))
              (if (> endPage (- MAXPAGES 1))
                (do
                  (set endPage (- MAXPAGES 1))))
              (for [index startPage endPage]
                (if (<= index lastPage)
                  (do
                    (var tempDocument (. documents (+ index 1)))
                    (: (. inventoryNodes (+ index 1)) "appendChild" (ModDomHelper.createNameValueNodes tempDocument SearchData.TOTAL_NUMBER_PAGES (tostring (+ lastPage 1))))
                    (: (. inventoryNodes (+ index 1)) "appendChild" (ModDomHelper.createNameValueNodes tempDocument SearchData.TOTAL_NUMBER_ITEMS (tostring numberOfResults)))
                    (for [pageIndex 0 lastPage]
                      (stringBuffer:delete 0 (: stringBuffer "length"))
                      (stringBuffer:append (searchRequest:getFileBaseName))
                      (if (> (: stringBuffer "length") 0)
                        (do
                          (if (not (rawequal pageIndex 0))
                            (do
                              (stringBuffer:append (tostring pageIndex))))
                          (: (. inventoryNodes (+ index 1)) "appendChild" (ModDomHelper.createNameValueNodes tempDocument SearchData.PAGE_INFO (tostring pageIndex) (tostring stringBuffer))))
                        (do
                          (: (. inventoryNodes (+ index 1)) "appendChild" (ModDomHelper.createNameValueNodes tempDocument SearchData.PAGE_INFO (tostring pageIndex) SearchData.SEARCH)))))
                    (var success (XmlDocumentHelper.toString tempDocument))
                    (tset productListingPages (+ index 1) (: (StoreTransformer.new abeClientInformation (TransformInfoHttpSearch.new searchRequest)) "translate" success)))))
              (if (rawequal savedPagesInRange 0)
                (do
                  (var result (self:getNoResults viewDocumentInterface inventoryNode))
                  (tset productListingPages 1 (: (StoreTransformer.new abeClientInformation (TransformInfoHttpSearch.new searchRequest)) "translate" result))))
              (do
                (values "__jreturn" productListingPages)))
            (do
              (do
                (values "__jreturn" nil)))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "search" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set InventorySearchUtil.instance_f (InventorySearchUtil.new))
InventorySearchUtil

