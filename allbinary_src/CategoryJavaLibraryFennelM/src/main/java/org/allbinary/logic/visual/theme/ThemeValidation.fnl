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
  (if (= self.transformInfoInterface_pThemeValidation nil)
    (do
      (set self.transformInfoInterface_pThemeValidation nil)))
  (if (= self.styleValidationInterface_pThemeValidation nil)
    (do
      (set self.styleValidationInterface_pThemeValidation nil)))
  (if (= self.themeName_pThemeValidation nil)
    (do
      (set self.themeName_pThemeValidation nil)))
  (if (= self.themePreviewImageName_pThemeValidation nil)
    (do
      (set self.themePreviewImageName_pThemeValidation nil)))
  (if (= self.webAppAbPath_pThemeValidation nil)
    (do
      (set self.webAppAbPath_pThemeValidation nil)))
  (if (= self.categoryAbPath_pThemeValidation nil)
    (do
      (set self.categoryAbPath_pThemeValidation nil)))
  (if (= self.fileAbPath_pThemeValidation nil)
    (do
      (set self.fileAbPath_pThemeValidation nil))))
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
  (set self.transformInfoInterface_pThemeValidation transformInfoInterface)
  (var pathData (AbPathData.getInstance))
  (var pathUtil (PathUtil.getInstance))
  (set self.categoryAbPath_pThemeValidation (pathUtil:removeNameFromPath categoryThemePath))
  (set self.themeName_pThemeValidation (pathData:getNameFromPath categoryThemePath))
  (set self.styleValidationInterface_pThemeValidation cssStyleValidation)
  (self:init)
  self)
(fn ThemeValidation._new2_1 [self transformInfoInterface hashMap]
  (ThemeValidation._init_fields self)
  (set self.transformInfoInterface_pThemeValidation transformInfoInterface)
  (var categoryThemeAbPath (AbPath.new (hashMap:get (. (ThemeData.getInstance) "PATH")) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (var pathData (AbPathData.getInstance))
  (var pathUtil (PathUtil.getInstance))
  (set self.categoryAbPath_pThemeValidation (pathUtil:removeNameFromPath ((. (require "allbinary_java") "to_string") categoryThemeAbPath)))
  (set self.themeName_pThemeValidation (pathData:getNameFromPath ((. (require "allbinary_java") "to_string") categoryThemeAbPath)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "CategoryThemePath: ")
      (stringBuffer:append ((. (require "allbinary_java") "to_string") categoryThemeAbPath))
      (stringBuffer:append " & CategoryPath: ")
      (stringBuffer:append ((. (require "allbinary_java") "to_string") self.categoryAbPath_pThemeValidation))
      (stringBuffer:append " & ThemeName: ")
      (stringBuffer:append self.themeName_pThemeValidation)
      (self.logUtil:putF "Http Request Constructor" self ((. (require "allbinary_java") "to_string") stringBuffer))))
  (self:init)
  self)
(fn ThemeValidation._new2_2 [self storeThemeCategoryInterface node]
  (ThemeValidation._init_fields self)
  (set self.transformInfoInterface_pThemeValidation (storeThemeCategoryInterface:getTransformInfoInterface))
  (set self.categoryAbPath_pThemeValidation (storeThemeCategoryInterface:getPath))
  (var themeNameNode (DomSearchHelper.getNode (. (ThemeData.getInstance) "NAME") (node:getChildNodes)))
  (var valueNode (DomSearchHelper.getNode DomData.VALUE (themeNameNode:getChildNodes)))
  (set self.themeName_pThemeValidation (DomNodeHelper.getTextNodeValue valueNode))
  (var previewImageNameNode (DomSearchHelper.getNode (. (ThemeData.getInstance) "PREVIEW_IMAGE_NAME") (node:getChildNodes)))
  (var previewImageNameValueNode (DomSearchHelper.getNode DomData.VALUE (previewImageNameNode:getChildNodes)))
  (set self.themePreviewImageName_pThemeValidation (DomNodeHelper.getTextNodeValue previewImageNameValueNode))
  (set self.webAppAbPath_pThemeValidation (storeThemeCategoryInterface:getWebAppPath))
  (self:init storeThemeCategoryInterface)
  self)
(fn ThemeValidation.init_j0 [self]
  (var categoryFactoryInterface (StoreThemeCategoryFactory.new (self:getTransformInfoInterface)))
  (var categoryLoaderInterface (CategoryLoaderFactory.getInstance categoryFactoryInterface))
  (var rootStoreThemeCategoryInterface (categoryFactoryInterface:getRootInstance))
  (self:init rootStoreThemeCategoryInterface)
  (values))
(fn ThemeValidation.init_j1 [self storeThemeCategoryInterface]
  (set self.fileAbPath_pThemeValidation (AbPath.new (.. ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") (storeThemeCategoryInterface:getRootFilePath))) ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self.categoryAbPath_pThemeValidation))) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.webAppAbPath_pThemeValidation (storeThemeCategoryInterface:getWebAppPath)))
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
  self.transformInfoInterface_pThemeValidation)
(fn ThemeValidation.getName [self]
  self.themeName_pThemeValidation)
(fn ThemeValidation.getPreviewImageName [self]
  self.themePreviewImageName_pThemeValidation)
(fn ThemeValidation.getPreviewImagePath [self]
  (.. ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self.webAppAbPath_pThemeValidation)) ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self.categoryAbPath_pThemeValidation))))
(fn ThemeValidation.getPath [self]
  ((. (require "allbinary_java") "to_string") self.categoryAbPath_pThemeValidation))
(fn ThemeValidation.getCssStyleValidation [self]
  (if (rawequal self.styleValidationInterface_pThemeValidation nil)
    (do
      (var cssStyleFileAbPath (AbPath.new ((. (require "allbinary_java") "to_string") self.fileAbPath_pThemeValidation) (.. ((. (require "allbinary_java") "to_string") self.themeName_pThemeValidation) (.. ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "EXTENSION_SEP")) ((. (require "allbinary_java") "to_string") (. (CategoryData.getInstance) "UNCRYPTED_EXTENSION"))))))
      (var cryptFileReader (CryptFileReader.new (. (CategoryData.getInstance) "UNCRYPTED_EXTENSION") (. (CategoryData.getInstance) "ENCRYPTED_EXTENSION")))
      (var document (DomDocumentHelper.create (cryptFileReader:get cssStyleFileAbPath)))
      (set self.styleValidationInterface_pThemeValidation (CssStyleValidation.new document))))
  self.styleValidationInterface_pThemeValidation)
(fn ThemeValidation.isValid [self]
  (var jf_ret_39 false)
  (var jf_val_39 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var isValid true)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF self.commonStrings.START self self.commonStrings.IS_VALID)))
      (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" ((. (require "allbinary_java") "to_string") self.categoryAbPath_pThemeValidation) AbSqlData.MINSTRING AbSqlData.MAXSTRING)))
        (do
          (set isValid false)))
      (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" self.themeName_pThemeValidation AbSqlData.MINSTRING AbSqlData.MAXSTRING)))
        (do
          (set isValid false)))
      (if (not (pick-values 1 (: (self:getCssStyleValidation) "isValid")))
        (do
          (set isValid false)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. "End: " ((. (require "allbinary_java") "to_string") isValid)) self self.commonStrings.IS_VALID)))
      (do
        (values "__jreturn" isValid)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put "Failed to validate form" self self.commonStrings.IS_VALID e)))
          (set jf_ret_39 true) (set jf_val_39 false)))))
  (if jf_ret_39 jf_val_39
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn ThemeValidation.validationInfo [self]
  (var jf_ret_41 false)
  (var jf_val_41 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Theme Validation Error")
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") stringBuffer))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:put "Failed to generate validation error info" self "validationInfo()" e)))
          (set jf_ret_41 true) (set jf_val_41 "Error Validating Form")))))
  (if jf_ret_41 jf_val_41
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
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

