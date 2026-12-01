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
;; package org.allbinary.logic.visual.transform.generator
(var TransformGeneratorUtil {})
(tset package.loaded "org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil" TransformGeneratorUtil)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var InputOutputTypeData (java_lazy "org.allbinary.logic.io.InputOutputTypeData"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var TransformFactory (java_lazy "org.allbinary.logic.visual.transform.TransformFactory"))
(var TransformInterface (java_lazy "org.allbinary.logic.visual.transform.TransformInterface"))
(var TransformInfoDomNode (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoDomNode"))
(var TransformInfoHttpInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var StoreFileGenerator (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set TransformGeneratorUtil.__index TransformGeneratorUtil)
(set TransformGeneratorUtil.className "TransformGeneratorUtil")
(set TransformGeneratorUtil.javaClassName "org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil")
(fn TransformGeneratorUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn TransformGeneratorUtil.getInstance []
  TransformGeneratorUtil.instance_f)
(fn TransformGeneratorUtil._jinit [self]
  (TransformGeneratorUtil._init_fields self)
  self)
(fn TransformGeneratorUtil.new [...]
  (var self (setmetatable {} TransformGeneratorUtil))
  (TransformGeneratorUtil._jinit self ...)
  self)
(fn TransformGeneratorUtil.generate_j3_1 [self abeClientInformation transformInfoInterface ownerTransformInfoInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Generating View: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "generate()")))
      (var componentInterface (: (TransformFactory.getInstance) "getInstance" abeClientInformation (transformInfoInterface:getName) ownerTransformInfoInterface))
      (var result (componentInterface:view))
      (var httpTransformInfoInterface (componentInterface:getTransformInfoInterface))
      (var inputOutputTypeData (InputOutputTypeData.getInstance))
      (if (>= (- (or (string.find result "<HTML>" 1 true) 0) 1) 0)
        (do
          (: (httpTransformInfoInterface:getPropertiesHashMap) "put" inputOutputTypeData.NAME inputOutputTypeData.DEFAULT))
        (do
          (: (httpTransformInfoInterface:getPropertiesHashMap) "put" inputOutputTypeData.NAME inputOutputTypeData.DEFAULT_FRAGMENT)))
      (: (StoreFileGenerator.new (componentInterface:getTransformInfoInterface)) "process" result)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put "Failed to generate a view" self "generate()" e)))
      (error e 0))))
(fn TransformGeneratorUtil.generate_j3_2 [self abeClientInformation transformInfoDomNode ownerTransformInfoInterface]
  (self:generate abeClientInformation (transformInfoDomNode:getTransformInfoInterface) ownerTransformInfoInterface)
  (values))
(fn TransformGeneratorUtil.generate [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:generate_j3 ...))
    (do
      (error (.. "No method generate takes " (.. count " arguments")))
      (values))))
(set TransformGeneratorUtil.generate__jdispatcher TransformGeneratorUtil.generate)
(fn TransformGeneratorUtil.generate_j3 [self ...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (or (= java_a2 nil) (java_is java_a2 "TransformInfoInterface"))) (or (= java_a3 nil) (java_is java_a3 "TransformInfoInterface")))
    (do
      (TransformGeneratorUtil.generate_j3_1 self ...))
    (do
      (TransformGeneratorUtil.generate_j3_2 self ...))))
(set TransformGeneratorUtil.instance_f (TransformGeneratorUtil.new))
TransformGeneratorUtil

