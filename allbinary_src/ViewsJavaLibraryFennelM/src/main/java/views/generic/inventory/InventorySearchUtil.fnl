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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
      (self.logUtil:putF (.. "Number Of Items Found: " ((. (require "allbinary_java") "to_string") (column:size))) self "search")))
  (var subStoreVector (storeFrontInterface:getSubStores))
  (var size (subStoreVector:size))
  (for [index 0 (- size 1)]
    (var subStore (subStoreVector:get index))
    (var substoreIdColumn (inventorySearchUtil:getColumnWhereLike inventoryEntityInterface subStore self.basicItemData.ID))
    (column:addAllList substoreIdColumn))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF (.. "Number Of Items Found Including SubStores: " ((. (require "allbinary_java") "to_string") (column:size))) self "search")))
  column)
(fn InventorySearchUtil.getNoResults [self viewDocumentInterface inventoryNode]
  (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.TOTAL_NUMBER_PAGES self.commonPhoneStrings.ZERO))
  (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.TOTAL_NUMBER_ITEMS self.commonPhoneStrings.ZERO))
  (var success (XmlDocumentHelper.toString (viewDocumentInterface:getDoc)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF (.. "No Results Xml: " ((. (require "allbinary_java") "to_string") success)) self "search")))
  success)
(fn InventorySearchUtil.search [self abeClientInformation searchRequest column]
  (var jf_ret_26 false)
  (var jf_val_26 nil)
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
              (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.PAGE ((. (require "allbinary_java") "to_string") startPage)))
              (if (not (rawequal (searchRequest:getFileBaseName) nil))
                (do
                  (inventoryNode:appendChild (searchRequest:getFileBaseNameNode (viewDocumentInterface:getDoc)))))
              (var currentPage (- 1))
              (var size (column:size))
              (var jf_brk_28 false)
              (for [index 0 (- size 1) &until jf_brk_28]
                (var product ((. (require "allbinary_java") "new_string") (column:get index)))
                (var itemInterface (inventoryEntityInterface:getItem product))
                (var keywords (itemInterface:getKeywords))
                (set keywords (string.upper keywords))
                (if (not (rawequal (- (or (string.find keywords keyword 1 true) 0) 1) (- 1)))
                  (do
                    (if (and (>= (- (band (+ (+ currentPage 1) 0x80000000) 0xFFFFFFFF) 0x80000000) startPage) (<= (- (band (+ (+ currentPage 1) 0x80000000) 0xFFFFFFFF) 0x80000000) endPage))
                      (do
                        (var itemNode (: (BasicItemView.new itemInterface (BasicArrayListD.new)) "toXmlNode" (viewDocumentInterface:getDoc)))
                        (itemNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) BasketData.ITEMTOTALINBASKET self.commonPhoneStrings.ONE))
                        (inventoryNode:appendChild (itemNode:cloneNode true))))
                    (set currentPage (- (band (+ (- (pick-values 1 (java_idiv (- (band (+ (+ numberOfResults 1) 0x80000000) 0xFFFFFFFF) 0x80000000) pageLength)) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
                    (set numberOfResultsOnCurrentPage (- (band (+ (+ numberOfResultsOnCurrentPage 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
                    (if (< lastPage currentPage)
                      (do
                        (if (and (>= currentPage startPage) (<= currentPage endPage))
                          (do
                            (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE ((. (require "allbinary_java") "to_string") numberOfResultsOnCurrentPage)))
                            (tset documents (+ currentPage 1) (viewDocumentInterface:getDoc))
                            (tset inventoryNodes (+ currentPage 1) inventoryNode)
                            (set savedPagesInRange (- (band (+ (+ savedPagesInRange 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
                            (set viewDocumentInterface (TransformStoreDocumentFactory.getInstance searchRequest))
                            (set inventoryNode (: (viewDocumentInterface:getDoc) "createElement" InventoryData.INVENTORY))
                            (: (viewDocumentInterface:getBaseNode) "appendChild" inventoryNode)
                            (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.PAGE ((. (require "allbinary_java") "to_string") (- (band (+ (+ currentPage 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
                            (if (not (rawequal (searchRequest:getFileBaseName) nil))
                              (do
                                (inventoryNode:appendChild (searchRequest:getFileBaseNameNode (viewDocumentInterface:getDoc)))))))
                        (set lastPage currentPage)
                        (set numberOfResultsOnCurrentPage 0)))
                    (set numberOfResults (- (band (+ (+ numberOfResults 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
                    (if (>= lastPage (- MAXPAGES 1))
                      (do
                        (set jf_brk_28 true))))))
              (if (and (> numberOfResultsOnCurrentPage 0) (and (>= (- (band (+ (+ currentPage 1) 0x80000000) 0xFFFFFFFF) 0x80000000) startPage) (<= (- (band (+ (+ currentPage 1) 0x80000000) 0xFFFFFFFF) 0x80000000) endPage)))
                (do
                  (inventoryNode:appendChild (ModDomHelper.createNameValueNodes (viewDocumentInterface:getDoc) SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE ((. (require "allbinary_java") "to_string") (- (band (+ (- numberOfResultsOnCurrentPage 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
                  (tset documents (+ (+ lastPage 1) 1) (viewDocumentInterface:getDoc))
                  (tset inventoryNodes (+ (+ lastPage 1) 1) inventoryNode)
                  (set savedPagesInRange (- (band (+ (+ savedPagesInRange 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
              (if (> numberOfResultsOnCurrentPage 0)
                (do
                  (set lastPage (- (band (+ (+ lastPage 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
              (if (> endPage (- MAXPAGES 1))
                (do
                  (set endPage (- MAXPAGES 1))))
              (for [index startPage endPage]
                (if (<= index lastPage)
                  (do
                    (var tempDocument (. documents (+ index 1)))
                    (: (. inventoryNodes (+ index 1)) "appendChild" (ModDomHelper.createNameValueNodes tempDocument SearchData.TOTAL_NUMBER_PAGES ((. (require "allbinary_java") "to_string") (- (band (+ (+ lastPage 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
                    (: (. inventoryNodes (+ index 1)) "appendChild" (ModDomHelper.createNameValueNodes tempDocument SearchData.TOTAL_NUMBER_ITEMS ((. (require "allbinary_java") "to_string") numberOfResults)))
                    (for [pageIndex 0 lastPage]
                      (stringBuffer:delete 0 (: stringBuffer "length"))
                      (stringBuffer:append (searchRequest:getFileBaseName))
                      (if (> (: stringBuffer "length") 0)
                        (do
                          (if (not (rawequal pageIndex 0))
                            (do
                              (stringBuffer:append ((. (require "java.lang.Integer") "toString") pageIndex))))
                          (: (. inventoryNodes (+ index 1)) "appendChild" (ModDomHelper.createNameValueNodes tempDocument SearchData.PAGE_INFO ((. (require "java.lang.Integer") "toString") pageIndex) ((. (require "allbinary_java") "to_string") stringBuffer))))
                        (do
                          (: (. inventoryNodes (+ index 1)) "appendChild" (ModDomHelper.createNameValueNodes tempDocument SearchData.PAGE_INFO ((. (require "java.lang.Integer") "toString") pageIndex) SearchData.SEARCH)))))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGINGERROR"))
            (do
              (self.logUtil:put self.commonStrings.FAILURE self "search" e)))
          (set jf_ret_26 true) (set jf_val_26 nil)))))
  (if jf_ret_26 jf_val_26
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(set InventorySearchUtil.instance_f (InventorySearchUtil.new))
InventorySearchUtil

