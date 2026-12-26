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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TransformsGeneratorUtil {})
(tset package.loaded "org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil" TransformsGeneratorUtil)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var TransformInfoDomNode (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoDomNode"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfoObjectConfigInterface (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformGeneratorUtil (java_lazy "org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(set TransformsGeneratorUtil.__index TransformsGeneratorUtil)
(set TransformsGeneratorUtil.className "TransformsGeneratorUtil")
(set TransformsGeneratorUtil.javaClassName "org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil")
(fn TransformsGeneratorUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn TransformsGeneratorUtil.getInstance []
  TransformsGeneratorUtil.instance_f)
(fn TransformsGeneratorUtil._jinit [self]
  (TransformsGeneratorUtil._init_fields self)
  self)
(fn TransformsGeneratorUtil.new [...]
  (var self (setmetatable {} TransformsGeneratorUtil))
  (TransformsGeneratorUtil._jinit self ...)
  self)
(fn TransformsGeneratorUtil.generateComponentsFromObjectConfig_j3 [self abeClientInformation transformInfoInterface group]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "Started Group: " ((. (require "allbinary_java") "to_string") group)) self "generateComponentsFromObjectConfig(2)")))
  (var transformInfoObjectConfigInterface (transformInfoInterface:getObjectConfigInterface))
  (var result (self:generateComponentsFromObjectConfig abeClientInformation transformInfoObjectConfigInterface transformInfoInterface group))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "End Group: " ((. (require "allbinary_java") "to_string") group)) self "generateComponentsFromObjectConfig(2)")))
  result)
(fn TransformsGeneratorUtil.generateComponentsFromObjectConfig_j4 [self abeClientInformation transformInfoObjectConfigInterface transformInfoInterface group]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "Started Group: " ((. (require "allbinary_java") "to_string") group)) self "generateComponentsFromObjectConfig()")))
  (var transformInfoObjectConfigComponentVector (transformInfoObjectConfigInterface:getTransformsGroup group))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Processing ")
      (stringBuffer:appendint (transformInfoObjectConfigComponentVector:size))
      (stringBuffer:append " Components Group: ")
      (stringBuffer:append group)
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "generateComponentsFromObjectConfig()")))
  (if (< (transformInfoObjectConfigComponentVector:size) 1)
    (do
      (error ((. (require "java.lang.Exception") "new") "No Pages Generated For Template.") 0)))
  (var size (transformInfoObjectConfigComponentVector:size))
  (for [index 0 (- size 1)]
    (var transformInfoObjectConfigComponent (transformInfoObjectConfigComponentVector:get index))
    (: (TransformGeneratorUtil.getInstance) "generate" abeClientInformation transformInfoObjectConfigComponent transformInfoInterface))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "Done Group: " ((. (require "allbinary_java") "to_string") group)) self "generateComponentsFromObjectConfig()")))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "<!-- Generated all template views successfully for View: ")
  (stringBuffer:append (transformInfoInterface:getName))
  (stringBuffer:append "-->")
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn TransformsGeneratorUtil.generateComponentsFromObjectConfig [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:generateComponentsFromObjectConfig_j3 ...))
    (do
      (if (= count 4)
        (do
          (self:generateComponentsFromObjectConfig_j4 ...))
        (do
          (error (.. "No method generateComponentsFromObjectConfig takes " (.. count " arguments")))
          (values))))))
(set TransformsGeneratorUtil.generateComponentsFromObjectConfig__jdispatcher TransformsGeneratorUtil.generateComponentsFromObjectConfig)
(set TransformsGeneratorUtil.instance_f (TransformsGeneratorUtil.new))
TransformsGeneratorUtil

