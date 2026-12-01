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
(var InventorySearchProductUtil {})
(tset package.loaded "views.generic.inventory.InventorySearchProductUtil" InventorySearchProductUtil)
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
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicItemView (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemView"))
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
(var InventoryEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity"))
(var InventoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SearchRequest (java_lazy "org.allbinary.logic.control.search.SearchRequest"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var StoreTransformer (java_lazy "org.allbinary.logic.visual.transform.StoreTransformer"))
(var TransformDocumentInterface (java_lazy "org.allbinary.logic.visual.transform.data.TransformDocumentInterface"))
(var TransformStoreDocumentFactory (java_lazy "org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory"))
(var TransformInfoHttpSearch (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set InventorySearchProductUtil.__index InventorySearchProductUtil)
(set InventorySearchProductUtil.className "InventorySearchProductUtil")
(set InventorySearchProductUtil.javaClassName "views.generic.inventory.InventorySearchProductUtil")
(fn InventorySearchProductUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.ITEM_NOT_FOUND "Item Not Found."))
(fn InventorySearchProductUtil._jinit [self]
  (InventorySearchProductUtil._init_fields self)
  self)
(fn InventorySearchProductUtil.new []
  (InventorySearchProductUtil._jinit (setmetatable {} InventorySearchProductUtil)))
(fn InventorySearchProductUtil.getInstance []
  InventorySearchProductUtil.instance_f)
(fn InventorySearchProductUtil.getProduct [self abeClientInformation searchRequest product]
  (var (try_ok try_error try_value) (pcall (fn []
      (var inventoryEntityInterface (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance"))
      (var itemInterface (inventoryEntityInterface:getItem product))
      (if (not (rawequal itemInterface nil))
        (do
          (var viewDocumentInterface (TransformStoreDocumentFactory.getInstance searchRequest))
          (: (viewDocumentInterface:getBaseNode) "appendChild" (: (BasicItemView.new itemInterface (BasicArrayListD.new)) "toXmlNode" (viewDocumentInterface:getDoc)))
          (var success (XmlDocumentHelper.toString (viewDocumentInterface:getDoc)))
          (var outputStr (: (StoreTransformer.new abeClientInformation (TransformInfoHttpSearch.new searchRequest)) "translate" success))
          (do
            (values "__jreturn" outputStr)))
        (do
          (do
            (values "__jreturn" self.ITEM_NOT_FOUND)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "getProduct" e)))
      (error ((. (require "java.lang.Exception") "new") "Failed to getProduct") 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set InventorySearchProductUtil.instance_f (InventorySearchProductUtil.new))
InventorySearchProductUtil

