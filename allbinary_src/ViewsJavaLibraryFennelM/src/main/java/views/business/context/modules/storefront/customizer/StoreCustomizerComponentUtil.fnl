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
;; package views.business.context.modules.storefront.customizer
(var StoreCustomizerComponentUtil {})
(tset package.loaded "views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil" StoreCustomizerComponentUtil)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var TransformGeneratorUtil (java_lazy "org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil"))
(var TransformInfo (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfo"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var CustomizerUtil (java_lazy "views.business.context.modules.storefront.customizer.CustomizerUtil"))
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
(set StoreCustomizerComponentUtil.__index StoreCustomizerComponentUtil)
(set StoreCustomizerComponentUtil.className "StoreCustomizerComponentUtil")
(set StoreCustomizerComponentUtil.javaClassName "views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil")
(fn StoreCustomizerComponentUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn StoreCustomizerComponentUtil.getInstance []
  StoreCustomizerComponentUtil.instance_f)
(fn StoreCustomizerComponentUtil._jinit [self]
  (StoreCustomizerComponentUtil._init_fields self)
  self)
(fn StoreCustomizerComponentUtil.new [...]
  (var self (setmetatable {} StoreCustomizerComponentUtil))
  (StoreCustomizerComponentUtil._jinit self ...)
  self)
(fn StoreCustomizerComponentUtil.generate_j2 [self abeClientInformation transformInfoInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Generating Modified Views For: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "generateModifiedViews()")))
  (var customizerUtil (CustomizerUtil.getInstance))
  (var allCustomizedViews (customizerUtil:getTransformInfoObjectConfigGroupComponentNodes transformInfoInterface))
  (var size (allCustomizedViews:size))
  (for [index 0 (- size 1)]
    (var nextTransformInfoInterface (allCustomizedViews:get index))
    (var allViewsToBeModified (customizerUtil:getTransformInfoObjectConfigComponentNodesToCustomize transformInfoInterface nextTransformInfoInterface))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
      (do
        (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View or component that was modified by a Customizer: ") ((. (require "allbinary_java") "to_string") (nextTransformInfoInterface:getName))) self "generateModifiedViews()")))
    (self:generate abeClientInformation transformInfoInterface allViewsToBeModified))
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn StoreCustomizerComponentUtil.generate_j3 [self abeClientInformation transformInfoInterface allViewsToBeModifiedVector]
  (var customizerUtil (CustomizerUtil.getInstance))
  (var size (allViewsToBeModifiedVector:size))
  (for [index 0 (- size 1)]
    (var nextTransformInfoInterface (allViewsToBeModifiedVector:get index))
    (var specifiedTransformInfoInterface (customizerUtil:getTransformInfoInterfaceToCustomize transformInfoInterface nextTransformInfoInterface))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
      (do
        (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Retrieved: ") ((. (require "allbinary_java") "to_string") (specifiedTransformInfoInterface:getName))) self "generateModifiedViews()")))
    (: (TransformGeneratorUtil.getInstance) "generate" abeClientInformation nextTransformInfoInterface specifiedTransformInfoInterface)))
(fn StoreCustomizerComponentUtil.generate [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:generate_j2 ...))
    (do
      (if (= count 3)
        (do
          (self:generate_j3 ...))
        (do
          (error (.. "No method generate takes " (.. count " arguments")))
          (values))))))
(set StoreCustomizerComponentUtil.generate__jdispatcher StoreCustomizerComponentUtil.generate)
(set StoreCustomizerComponentUtil.instance_f (StoreCustomizerComponentUtil.new))
StoreCustomizerComponentUtil

