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
;; package views.admin.inventory
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InventoryItemView {})
(tset package.loaded "views.admin.inventory.InventoryItemView" InventoryItemView)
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
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var BasicItem (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItem"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var BasicItemView (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemView"))
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
(var DownloadableItem (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem"))
(var DownloadableItemView (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var HttpFileUploadUtil (java_lazy "org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil"))
(var HttpRequestUtil (java_lazy "org.allbinary.logic.communication.http.request.HttpRequestUtil"))
(var MultipartRequestParams (java_lazy "org.allbinary.logic.communication.http.request.MultipartRequestParams"))
(var RequestMapInterface (java_lazy "org.allbinary.logic.communication.http.request.RequestMapInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var PathUtil (java_lazy "org.allbinary.logic.io.path.PathUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var MediaData (java_lazy "org.allbinary.logic.visual.media.MediaData"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var FileItem (java_lazy "org.apache.commons.fileupload.FileItem"))
(var HttpStoreComponentView (require "views.business.context.modules.storefront.HttpStoreComponentView"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var InventoryUploadMediaUtil (java_lazy "views.admin.inventory.InventoryUploadMediaUtil"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set InventoryItemView.__index InventoryItemView)
(set InventoryItemView.className "InventoryItemView")
(set InventoryItemView.javaClassName "views.admin.inventory.InventoryItemView")
(setmetatable InventoryItemView {"__index" HttpStoreComponentView})
(set InventoryItemView.java_implements " RequestMapInterface ")
(do
  (set InventoryItemView.java_interfaces (fn []
      [RequestMapInterface])))
(fn InventoryItemView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicItemData (BasicItemData.getInstance))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.imageFileName nil)
    (do
      (set self.imageFileName nil)))
  (if (= self.mediaData nil)
    (do
      (set self.mediaData nil)))
  (if (= self.itemInterface nil)
    (do
      (set self.itemInterface nil)))
  (if (= self.downloadableItemVector nil)
    (do
      (set self.downloadableItemVector nil)))
  (if (= self.requestHashMap nil)
    (do
      (set self.requestHashMap nil))))
(fn InventoryItemView._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (InventoryItemView._new1 self ...)) (= count 2)
    (do
      (InventoryItemView._new2 self ...))
    (do
      (error (.. "No constructor of InventoryItemView takes " (.. count " arguments")))
      (values))))
(fn InventoryItemView.new [...]
  (var self (setmetatable {} InventoryItemView))
  (InventoryItemView._jinit self ...)
  self)
(fn InventoryItemView._new1 [self transformInfoInterface]
  (java_super_init HttpStoreComponentView self transformInfoInterface)
  (InventoryItemView._init_fields self)
  (set self.request (: (self:getPageContext) "getRequest"))
  (self:getFormData)
  self)
(fn InventoryItemView._new2 [self transformInfoInterface empty]
  (java_super_init HttpStoreComponentView self transformInfoInterface)
  (InventoryItemView._init_fields self)
  (set self.request (: (self:getPageContext) "getRequest"))
  self)
(fn InventoryItemView.getTypeId [self]
  InventoryItemView.TYPE_ID)
(java_overload InventoryItemView "getTypeId" 0)
(fn InventoryItemView.getFormData [self]
  (self:setRequestHashMap (: (MultipartRequestParams.new self.request) "toHashMap"))
  (var imageFileItemObject (: (self:getRequestHashMap) "get" self.basicItemData.IMAGE))
  (if (: (HttpFileUploadUtil.getInstance) "isValid" imageFileItemObject)
    (do
      (var fileItem imageFileItemObject)
      (if (and (not (rawequal fileItem nil)) (> (fileItem:getSize) 1))
        (do
          (set self.imageFileName (: (HttpRequestUtil.getInstance) "generateFileName" (fileItem:getName)))
          (var pathData (AbPathData.getInstance))
          (var pathUtil (PathUtil.getInstance))
          (set self.mediaData (MediaData.get (pathData:getExtension self.imageFileName)))
          (set self.imageFileName (pathUtil:getWithoutExtension self.imageFileName))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append "Uploaded File Data: ")
              (stringBuffer:append self.imageFileName)
              (stringBuffer:append " Extension: ")
              (stringBuffer:append (self.mediaData:getName))
              (self.logUtil:putF (tostring stringBuffer) self "getFormData()")))))))
  (set self.itemInterface (BasicItem.new (self:getRequestHashMap))))
(java_overload InventoryItemView "getFormData" 0)
(fn InventoryItemView.addDomNodeInterfaces [self]
  (var vector (BasicArrayListD.new))
  (var downloadableItem nil)
  (var size (self.downloadableItemVector:size))
  (for [index 0 (- size 1)]
    (set downloadableItem (self.downloadableItemVector:get index))
    (vector:add (DownloadableItemView.new downloadableItem)))
  (self:addDomNodeInterface (BasicItemView.new self.itemInterface vector))
  (values))
(java_overload InventoryItemView "addDomNodeInterfaces" 0)
(fn InventoryItemView.getItemInterface [self]
  self.itemInterface)
(java_overload InventoryItemView "getItemInterface" 0)
(fn InventoryItemView.view [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:addDomNodeInterfaces)
      (do
        (values "__jreturn" ((java_super HttpStoreComponentView "view" 0) self))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "view()" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload InventoryItemView "view" 0)
(fn InventoryItemView.processImageFiles [self]
  (var set_jf (: (self:getRequestHashMap) "keySet"))
  (var fieldNameArray (set_jf:toArray))
  (var size (or fieldNameArray.n (length fieldNameArray)))
  (for [index 0 (- size 1)]
    (var fieldName (. fieldNameArray (+ index 1)))
    (if (rawequal (or (or (and (< fieldName self.basicItemData.IMAGE) (- 1)) (and (> fieldName self.basicItemData.IMAGE) 1)) 0) 0)
      (do
        (var storeFrontInterface (StoreFrontFactory.getInstance (: (self:getWeblisketSession) "getStoreName")))
        (var inventoryUploadMediaUtil (InventoryUploadMediaUtil.new storeFrontInterface self.itemInterface))
        (var fileItem (: (self:getRequestHashMap) "get" self.basicItemData.IMAGE))
        (set self.itemInterface (inventoryUploadMediaUtil:saveFiles (fileItem:get) self.imageFileName self.mediaData))))))
(java_overload InventoryItemView "processImageFiles" 0)
(fn InventoryItemView.setRequestHashMap [self requestHashMap]
  (set self.requestHashMap requestHashMap))
(do
  (java_overload InventoryItemView "setRequestHashMap" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))))))
(fn InventoryItemView.getRequestHashMap [self]
  self.requestHashMap)
(java_overload InventoryItemView "getRequestHashMap" 0)
(set InventoryItemView.TYPE_ID 10)
InventoryItemView

