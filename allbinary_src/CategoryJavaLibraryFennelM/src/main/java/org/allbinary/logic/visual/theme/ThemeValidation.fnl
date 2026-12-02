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
;; package org.allbinary.logic.visual.theme
(var ThemeValidation {})
(tset package.loaded "org.allbinary.logic.visual.theme.ThemeValidation" ThemeValidation)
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
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
(var CategoryFactoryInterface (java_lazy "org.allbinary.business.category.CategoryFactoryInterface"))
(var StoreThemeCategoryFactory (java_lazy "org.allbinary.business.category.store.theme.StoreThemeCategoryFactory"))
(var StoreThemeCategoryInterface (java_lazy "org.allbinary.business.category.store.theme.StoreThemeCategoryInterface"))
(var CategoryLoaderFactory (java_lazy "org.allbinary.data.tree.category.CategoryLoaderFactory"))
(var CategoryLoaderInterface (java_lazy "org.allbinary.data.tree.category.CategoryLoaderInterface"))
(var DomData (java_lazy "org.allbinary.data.tree.dom.DomData"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlData (java_lazy "org.allbinary.logic.communication.sql.AbSqlData"))
(var CryptFileReader (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileReader"))
(var ValidationInterface (java_lazy "org.allbinary.logic.control.validate.ValidationInterface"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var PathUtil (java_lazy "org.allbinary.logic.io.path.PathUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CompositeTransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.CompositeTransformInfoInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var CssStyleValidation (java_lazy "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var ThemeInterface (require "org.allbinary.logic.visual.theme.ThemeInterface"))
(var ThemeData (java_lazy "org.allbinary.logic.visual.theme.ThemeData"))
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
(set ThemeValidation.__index ThemeValidation)
(set ThemeValidation.className "ThemeValidation")
(set ThemeValidation.javaClassName "org.allbinary.logic.visual.theme.ThemeValidation")
(set ThemeValidation.java_implements " ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface ")
(do
  (set ThemeValidation.java_interfaces (fn []
      [ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface])))
(fn ThemeValidation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.transformInfoInterface nil)
    (do
      (set self.transformInfoInterface nil)))
  (if (= self.styleValidationInterface nil)
    (do
      (set self.styleValidationInterface nil)))
  (if (= self.themeName nil)
    (do
      (set self.themeName nil)))
  (if (= self.themePreviewImageName nil)
    (do
      (set self.themePreviewImageName nil)))
  (if (= self.webAppAbPath nil)
    (do
      (set self.webAppAbPath nil)))
  (if (= self.categoryAbPath nil)
    (do
      (set self.categoryAbPath nil)))
  (if (= self.fileAbPath nil)
    (do
      (set self.fileAbPath nil))))
(fn ThemeValidation._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (ThemeValidation._new3 self ...)) (= count 2)
    (do
      (ThemeValidation._new2 self ...))
    (do
      (error (.. "No constructor of ThemeValidation takes " (.. count " arguments")))
      (values))))
(fn ThemeValidation.new [...]
  (var self (setmetatable {} ThemeValidation))
  (ThemeValidation._jinit self ...)
  self)
(fn ThemeValidation._new2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "TransformInfoInterface"))) (or (= java_a2 nil) (java_is java_a2 "HashMap")))
    (do
      (ThemeValidation._new2_1 self ...))
    (do
      (ThemeValidation._new2_2 self ...))))
(fn ThemeValidation._new3 [self transformInfoInterface cssStyleValidation categoryThemePath]
  (ThemeValidation._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (var pathData (AbPathData.getInstance))
  (var pathUtil (PathUtil.getInstance))
  (set self.categoryAbPath (pathUtil:removeNameFromPath categoryThemePath))
  (set self.themeName (pathData:getNameFromPath categoryThemePath))
  (set self.styleValidationInterface cssStyleValidation)
  (self:init)
  self)
(fn ThemeValidation._new2_1 [self transformInfoInterface hashMap]
  (ThemeValidation._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (var categoryThemeAbPath (AbPath.new (hashMap:get (. (ThemeData.getInstance) "PATH")) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (var pathData (AbPathData.getInstance))
  (var pathUtil (PathUtil.getInstance))
  (set self.categoryAbPath (pathUtil:removeNameFromPath (tostring categoryThemeAbPath)))
  (set self.themeName (pathData:getNameFromPath (tostring categoryThemeAbPath)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "CategoryThemePath: ")
      (stringBuffer:append (tostring categoryThemeAbPath))
      (stringBuffer:append " & CategoryPath: ")
      (stringBuffer:append (tostring self.categoryAbPath))
      (stringBuffer:append " & ThemeName: ")
      (stringBuffer:append self.themeName)
      (self.logUtil:putF "Http Request Constructor" self (tostring stringBuffer))))
  (self:init)
  self)
(fn ThemeValidation._new2_2 [self storeThemeCategoryInterface node]
  (ThemeValidation._init_fields self)
  (set self.transformInfoInterface (storeThemeCategoryInterface:getTransformInfoInterface))
  (set self.categoryAbPath (storeThemeCategoryInterface:getPath))
  (var themeNameNode (DomSearchHelper.getNode (. (ThemeData.getInstance) "NAME") (node:getChildNodes)))
  (var valueNode (DomSearchHelper.getNode DomData.VALUE (themeNameNode:getChildNodes)))
  (set self.themeName (DomNodeHelper.getTextNodeValue valueNode))
  (var previewImageNameNode (DomSearchHelper.getNode (. (ThemeData.getInstance) "PREVIEW_IMAGE_NAME") (node:getChildNodes)))
  (var previewImageNameValueNode (DomSearchHelper.getNode DomData.VALUE (previewImageNameNode:getChildNodes)))
  (set self.themePreviewImageName (DomNodeHelper.getTextNodeValue previewImageNameValueNode))
  (set self.webAppAbPath (storeThemeCategoryInterface:getWebAppPath))
  (self:init storeThemeCategoryInterface)
  self)
(fn ThemeValidation.init_j0 [self]
  (var categoryFactoryInterface (StoreThemeCategoryFactory.new (self:getTransformInfoInterface)))
  (var categoryLoaderInterface (CategoryLoaderFactory.getInstance categoryFactoryInterface))
  (var rootStoreThemeCategoryInterface (categoryFactoryInterface:getRootInstance))
  (self:init rootStoreThemeCategoryInterface)
  (values))
(fn ThemeValidation.init_j1 [self storeThemeCategoryInterface]
  (set self.fileAbPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (tostring (storeThemeCategoryInterface:getRootFilePath))) ((. (require "allbinary_java") "to_string") (tostring self.categoryAbPath))) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.webAppAbPath (storeThemeCategoryInterface:getWebAppPath)))
(fn ThemeValidation.init [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:init_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:init_j1 ...))
        (do
          (error (.. "No method init takes " (.. count " arguments")))
          (values))))))
(set ThemeValidation.init__jdispatcher ThemeValidation.init)
(fn ThemeValidation.getTransformInfoInterface [self]
  self.transformInfoInterface)
(fn ThemeValidation.getName [self]
  self.themeName)
(fn ThemeValidation.getPreviewImageName [self]
  self.themePreviewImageName)
(fn ThemeValidation.getPreviewImagePath [self]
  (.. ((. (require "allbinary_java") "to_string") (tostring self.webAppAbPath)) ((. (require "allbinary_java") "to_string") (tostring self.categoryAbPath))))
(fn ThemeValidation.getPath [self]
  (tostring self.categoryAbPath))
(fn ThemeValidation.getCssStyleValidation [self]
  (if (rawequal self.styleValidationInterface nil)
    (do
      (var cssStyleFileAbPath (AbPath.new (tostring self.fileAbPath) (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") self.themeName) ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "EXTENSION_SEP")))) ((. (require "allbinary_java") "to_string") (. (CategoryData.getInstance) "UNCRYPTED_EXTENSION")))))
      (var cryptFileReader (CryptFileReader.new (. (CategoryData.getInstance) "UNCRYPTED_EXTENSION") (. (CategoryData.getInstance) "ENCRYPTED_EXTENSION")))
      (var document (DomDocumentHelper.create (cryptFileReader:get cssStyleFileAbPath)))
      (set self.styleValidationInterface (CssStyleValidation.new document))))
  self.styleValidationInterface)
(fn ThemeValidation.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var isValid true)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF self.commonStrings.START self self.commonStrings.IS_VALID)))
      (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" (tostring self.categoryAbPath) AbSqlData.MINSTRING AbSqlData.MAXSTRING)))
        (do
          (set isValid false)))
      (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" self.themeName AbSqlData.MINSTRING AbSqlData.MAXSTRING)))
        (do
          (set isValid false)))
      (if (not (pick-values 1 (: (self:getCssStyleValidation) "isValid")))
        (do
          (set isValid false)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "End: ") ((. (require "allbinary_java") "to_string") isValid)) self self.commonStrings.IS_VALID)))
      (do
        (values "__jreturn" isValid)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put "Failed to validate form" self self.commonStrings.IS_VALID e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn ThemeValidation.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Theme Validation Error")
      (do
        (values "__jreturn" (tostring stringBuffer))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put "Failed to generate validation error info" self "validationInfo()" e)))
      "Error Validating Form")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn ThemeValidation.toValidationInfoDoc [self]
  nil)
(fn ThemeValidation.toValidationInfoNode [self document]
  nil)
(fn ThemeValidation.getKey [self]
  (self:getName))
(fn ThemeValidation.toVector [self]
  (var vector (BasicArrayListD.new))
  (vector:add (self:getName))
  (vector:add (self:getPath))
  (vector:add (self:getPreviewImageName))
  (vector:add (self:getPreviewImagePath))
  vector)
(fn ThemeValidation.toHashMap [self]
  (var themeData (ThemeData.getInstance))
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put themeData.NAME (self:getName))
  (hashMap:put themeData.PATH (self:getPath))
  (hashMap:put themeData.PREVIEW_IMAGE_NAME (self:getPreviewImageName))
  (hashMap:put themeData.PREVIEW_IMAGE_PATH (self:getPreviewImagePath))
  hashMap)
(fn ThemeValidation.toXmlNode [self document]
  (var node (ModDomHelper.createNameValueNodes document (. (ThemeData.getInstance) "NAME") (self:toHashMap)))
  (var domNodeInterface (self:getCssStyleValidation))
  (node:appendChild (domNodeInterface:toXmlNode document))
  node)
ThemeValidation

