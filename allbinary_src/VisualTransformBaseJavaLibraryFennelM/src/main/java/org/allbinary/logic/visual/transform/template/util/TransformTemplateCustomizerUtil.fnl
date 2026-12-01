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
;; package org.allbinary.logic.visual.transform.template.util
(var TransformTemplateCustomizerUtil {})
(tset package.loaded "org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil" TransformTemplateCustomizerUtil)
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
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var CustomizerTransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData"))
(var BodyData (java_lazy "org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData"))
(var TitleData (java_lazy "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set TransformTemplateCustomizerUtil.__index TransformTemplateCustomizerUtil)
(set TransformTemplateCustomizerUtil.className "TransformTemplateCustomizerUtil")
(set TransformTemplateCustomizerUtil.javaClassName "org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil")
(fn TransformTemplateCustomizerUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.CUSTOMIZER_NAME nil)
    (do
      (set self.CUSTOMIZER_NAME nil)))
  (if (= self.BODY_VIEWNAMEKEY nil)
    (do
      (set self.BODY_VIEWNAMEKEY nil)))
  (if (= self.TITLE_VIEWNAMEKEY nil)
    (do
      (set self.TITLE_VIEWNAMEKEY nil)))
  (if (= self.GLOBALS_NEW nil)
    (do
      (set self.GLOBALS_NEW nil)))
  (if (= self.GLOBALS_INSERT nil)
    (do
      (set self.GLOBALS_INSERT nil)))
  (if (= self.GLOBALS_DELETE nil)
    (do
      (set self.GLOBALS_DELETE nil)))
  (if (= self.GLOBALS_EDIT nil)
    (do
      (set self.GLOBALS_EDIT nil)))
  (if (= self.GLOBALS_UPDATE nil)
    (do
      (set self.GLOBALS_UPDATE nil))))
(fn TransformTemplateCustomizerUtil.getInstance []
  TransformTemplateCustomizerUtil.instance_f)
(fn TransformTemplateCustomizerUtil._jinit [self]
  (TransformTemplateCustomizerUtil._init_fields self)
  (var commonStrings (CommonStrings.getInstance))
  (var SPACE (. (CommonSeps.getInstance) "SPACE"))
  (set self.CUSTOMIZER_NAME (.. ((. (require "allbinary_java") "to_string") SPACE) ((. (require "allbinary_java") "to_string") CustomizerTransformInfoData.NAME)))
  (set self.BODY_VIEWNAMEKEY (.. ((. (require "allbinary_java") "to_string") SPACE) ((. (require "allbinary_java") "to_string") (. (BodyData.getInstance) "VIEWNAMEKEY"))))
  (set self.TITLE_VIEWNAMEKEY (.. ((. (require "allbinary_java") "to_string") SPACE) ((. (require "allbinary_java") "to_string") (. (TitleData.getInstance) "VIEWNAMEKEY"))))
  (set self.GLOBALS_NEW (.. ((. (require "allbinary_java") "to_string") GLOBALS2.NEW) ((. (require "allbinary_java") "to_string") SPACE)))
  (set self.GLOBALS_INSERT (.. ((. (require "allbinary_java") "to_string") commonStrings.INSERT) ((. (require "allbinary_java") "to_string") SPACE)))
  (set self.GLOBALS_DELETE (.. ((. (require "allbinary_java") "to_string") commonStrings.DELETE) ((. (require "allbinary_java") "to_string") SPACE)))
  (set self.GLOBALS_EDIT (.. ((. (require "allbinary_java") "to_string") GLOBALS2.EDIT) ((. (require "allbinary_java") "to_string") SPACE)))
  (set self.GLOBALS_UPDATE (.. ((. (require "allbinary_java") "to_string") commonStrings.UPDATE) ((. (require "allbinary_java") "to_string") SPACE)))
  self)
(fn TransformTemplateCustomizerUtil.new [...]
  (var self (setmetatable {} TransformTemplateCustomizerUtil))
  (TransformTemplateCustomizerUtil._jinit self ...)
  self)
(fn TransformTemplateCustomizerUtil.getPageNameHack [self viewName storeName]
  (var SPACE (. (CommonSeps.getInstance) "SPACE"))
  (var ONE_EMPTY_STRING_ARRAY (. (StringUtil.getInstance) "ONE_EMPTY_STRING_ARRAY"))
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put [(.. ((. (require "allbinary_java") "to_string") viewName) ((. (require "allbinary_java") "to_string") SPACE))] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [(.. ((. (require "allbinary_java") "to_string") storeName) ((. (require "allbinary_java") "to_string") SPACE))] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.CUSTOMIZER_NAME] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.BODY_VIEWNAMEKEY] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.TITLE_VIEWNAMEKEY] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.GLOBALS_NEW] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.GLOBALS_INSERT] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.GLOBALS_DELETE] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.GLOBALS_EDIT] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.GLOBALS_UPDATE] ONE_EMPTY_STRING_ARRAY)
  (var replace nil)
  (var rootViewName (replace:all viewName))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "RootViewName for ObjectConfig: ") ((. (require "allbinary_java") "to_string") rootViewName)) self "getPageNameHack")))
  rootViewName)
(set TransformTemplateCustomizerUtil.instance_f (TransformTemplateCustomizerUtil.new))
TransformTemplateCustomizerUtil

