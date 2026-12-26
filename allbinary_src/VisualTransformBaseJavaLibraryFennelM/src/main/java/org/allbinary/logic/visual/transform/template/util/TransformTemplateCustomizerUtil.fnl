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
(set TransformTemplateCustomizerUtil.__index TransformTemplateCustomizerUtil)
(set TransformTemplateCustomizerUtil.className "TransformTemplateCustomizerUtil")
(set TransformTemplateCustomizerUtil.javaClassName "org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil")
(fn TransformTemplateCustomizerUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.CUSTOMIZER_NAME_pTransformTemplateCustomizerUtil nil)
    (do
      (set self.CUSTOMIZER_NAME_pTransformTemplateCustomizerUtil nil)))
  (if (= self.BODY_VIEWNAMEKEY_pTransformTemplateCustomizerUtil nil)
    (do
      (set self.BODY_VIEWNAMEKEY_pTransformTemplateCustomizerUtil nil)))
  (if (= self.TITLE_VIEWNAMEKEY_pTransformTemplateCustomizerUtil nil)
    (do
      (set self.TITLE_VIEWNAMEKEY_pTransformTemplateCustomizerUtil nil)))
  (if (= self.GLOBALS_NEW_pTransformTemplateCustomizerUtil nil)
    (do
      (set self.GLOBALS_NEW_pTransformTemplateCustomizerUtil nil)))
  (if (= self.GLOBALS_INSERT_pTransformTemplateCustomizerUtil nil)
    (do
      (set self.GLOBALS_INSERT_pTransformTemplateCustomizerUtil nil)))
  (if (= self.GLOBALS_DELETE_pTransformTemplateCustomizerUtil nil)
    (do
      (set self.GLOBALS_DELETE_pTransformTemplateCustomizerUtil nil)))
  (if (= self.GLOBALS_EDIT_pTransformTemplateCustomizerUtil nil)
    (do
      (set self.GLOBALS_EDIT_pTransformTemplateCustomizerUtil nil)))
  (if (= self.GLOBALS_UPDATE_pTransformTemplateCustomizerUtil nil)
    (do
      (set self.GLOBALS_UPDATE_pTransformTemplateCustomizerUtil nil))))
(fn TransformTemplateCustomizerUtil.getInstance []
  TransformTemplateCustomizerUtil.instance_f)
(fn TransformTemplateCustomizerUtil._jinit [self]
  (TransformTemplateCustomizerUtil._init_fields self)
  (var commonStrings (CommonStrings.getInstance))
  (var SPACE (. (CommonSeps.getInstance) "SPACE"))
  (set self.CUSTOMIZER_NAME_pTransformTemplateCustomizerUtil (.. ((. (require "allbinary_java") "to_string") SPACE) ((. (require "allbinary_java") "to_string") CustomizerTransformInfoData.NAME)))
  (set self.BODY_VIEWNAMEKEY_pTransformTemplateCustomizerUtil (.. ((. (require "allbinary_java") "to_string") SPACE) ((. (require "allbinary_java") "to_string") (. (BodyData.getInstance) "VIEWNAMEKEY"))))
  (set self.TITLE_VIEWNAMEKEY_pTransformTemplateCustomizerUtil (.. ((. (require "allbinary_java") "to_string") SPACE) ((. (require "allbinary_java") "to_string") (. (TitleData.getInstance) "VIEWNAMEKEY"))))
  (set self.GLOBALS_NEW_pTransformTemplateCustomizerUtil (.. ((. (require "allbinary_java") "to_string") GLOBALS2.NEW) ((. (require "allbinary_java") "to_string") SPACE)))
  (set self.GLOBALS_INSERT_pTransformTemplateCustomizerUtil (.. ((. (require "allbinary_java") "to_string") commonStrings.INSERT) ((. (require "allbinary_java") "to_string") SPACE)))
  (set self.GLOBALS_DELETE_pTransformTemplateCustomizerUtil (.. ((. (require "allbinary_java") "to_string") commonStrings.DELETE) ((. (require "allbinary_java") "to_string") SPACE)))
  (set self.GLOBALS_EDIT_pTransformTemplateCustomizerUtil (.. ((. (require "allbinary_java") "to_string") GLOBALS2.EDIT) ((. (require "allbinary_java") "to_string") SPACE)))
  (set self.GLOBALS_UPDATE_pTransformTemplateCustomizerUtil (.. ((. (require "allbinary_java") "to_string") commonStrings.UPDATE) ((. (require "allbinary_java") "to_string") SPACE)))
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
  (hashMap:put [self.CUSTOMIZER_NAME_pTransformTemplateCustomizerUtil] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.BODY_VIEWNAMEKEY_pTransformTemplateCustomizerUtil] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.TITLE_VIEWNAMEKEY_pTransformTemplateCustomizerUtil] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.GLOBALS_NEW_pTransformTemplateCustomizerUtil] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.GLOBALS_INSERT_pTransformTemplateCustomizerUtil] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.GLOBALS_DELETE_pTransformTemplateCustomizerUtil] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.GLOBALS_EDIT_pTransformTemplateCustomizerUtil] ONE_EMPTY_STRING_ARRAY)
  (hashMap:put [self.GLOBALS_UPDATE_pTransformTemplateCustomizerUtil] ONE_EMPTY_STRING_ARRAY)
  (var replace nil)
  (var rootViewName (replace:all viewName))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "RootViewName for ObjectConfig: " ((. (require "allbinary_java") "to_string") rootViewName)) self "getPageNameHack")))
  rootViewName)
(set TransformTemplateCustomizerUtil.instance_f (TransformTemplateCustomizerUtil.new))
TransformTemplateCustomizerUtil

