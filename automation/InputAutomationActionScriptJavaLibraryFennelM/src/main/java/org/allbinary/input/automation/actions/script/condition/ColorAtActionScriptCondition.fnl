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
;; package org.allbinary.input.automation.actions.script.condition
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ColorAtActionScriptCondition {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition" ColorAtActionScriptCondition)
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
(var Color (java_lazy "java.awt.Color"))
(var Point (java_lazy "java.awt.Point"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var HashMap (java_lazy "java.util.HashMap"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var ColorCacheFactory (java_lazy "org.allbinary.graphics.color.ColorCacheFactory"))
(var ColorCacheable (java_lazy "org.allbinary.graphics.color.ColorCacheable"))
(var CapturedBufferedImagesCacheSingleton (java_lazy "org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AutomaticCacheInterface (java_lazy "org.allbinary.logic.util.cache.AutomaticCacheInterface"))
(var ColorRange (java_lazy "org.allbinary.media.image.analysis.ColorRange"))
(var ColorRangeInterface (java_lazy "org.allbinary.media.image.analysis.ColorRangeInterface"))
(var BufferedImageFrameCacheable (java_lazy "org.allbinary.media.image.cache.BufferedImageFrameCacheable"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var BasicProfileActionScriptCondition (require "org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition"))
(var ColorAtActionScriptConditionInterface (require "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface"))
(var ColorAtActionScriptConditionData (java_lazy "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData"))
(var ColorAtActionScriptConditionJPanel (java_lazy "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel"))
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
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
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
(set ColorAtActionScriptCondition.__index ColorAtActionScriptCondition)
(set ColorAtActionScriptCondition.className "ColorAtActionScriptCondition")
(set ColorAtActionScriptCondition.javaClassName "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition")
(setmetatable ColorAtActionScriptCondition {"__index" BasicProfileActionScriptCondition})
(set ColorAtActionScriptCondition.java_implements " ColorAtActionScriptConditionInterface ")
(do
  (set ColorAtActionScriptCondition.java_interfaces (fn []
      [ColorAtActionScriptConditionInterface])))
(fn ColorAtActionScriptCondition._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.colorAtActionScriptConditionJPanel nil)
    (do
      (set self.colorAtActionScriptConditionJPanel nil)))
  (if (= self.point nil)
    (do
      (set self.point nil)))
  (set self.colorRangeInterface (ColorRange.new)))
(fn ColorAtActionScriptCondition._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (ColorAtActionScriptCondition._new1 self ...)) (= count 0)
    (do
      (ColorAtActionScriptCondition._new0 self ...))
    (do
      (error (.. "No constructor of ColorAtActionScriptCondition takes " (.. count " arguments")))
      (values))))
(fn ColorAtActionScriptCondition.new [...]
  (var self (setmetatable {} ColorAtActionScriptCondition))
  (ColorAtActionScriptCondition._jinit self ...)
  self)
(fn ColorAtActionScriptCondition._new1 [self node]
  (java_super_init BasicProfileActionScriptCondition self ColorAtActionScriptCondition.NAME node)
  (ColorAtActionScriptCondition._init_fields self)
  (set self.point (Point.new 0 0))
  (var actionNode (DomSearchHelper.getNode ColorAtActionScriptConditionData.NAME (node:getChildNodes)))
  (if (not (rawequal actionNode nil))
    (do
      (var nodeList (actionNode:getChildNodes))
      (for [index 0 (- (nodeList:getLength) 1)]
        (var childNode (nodeList:item index))
        (if (rawequal (: (childNode:getNodeName) "compareTo" ColorAtActionScriptConditionData.LOCATION_X) 0)
          (do
            (var locationX (DomNodeHelper.getTextNodeValue childNode))
            (set self.point.x (tostring locationX))) (rawequal (: (childNode:getNodeName) "compareTo" ColorAtActionScriptConditionData.LOCATION_Y) 0)
          (do
            (var locationY (DomNodeHelper.getTextNodeValue childNode))
            (set self.point.y (tostring locationY))) (rawequal (: (childNode:getNodeName) "compareTo" ColorAtActionScriptConditionData.MIN_RED) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMinRed" (tostring string_))) (rawequal (: (childNode:getNodeName) "compareTo" ColorAtActionScriptConditionData.MAX_RED) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMaxRed" (tostring string_))) (rawequal (: (childNode:getNodeName) "compareTo" ColorAtActionScriptConditionData.MIN_GREEN) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMinGreen" (tostring string_))) (rawequal (: (childNode:getNodeName) "compareTo" ColorAtActionScriptConditionData.MAX_GREEN) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMaxGreen" (tostring string_))) (rawequal (: (childNode:getNodeName) "compareTo" ColorAtActionScriptConditionData.MIN_BLUE) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMinBlue" (tostring string_))) (rawequal (: (childNode:getNodeName) "compareTo" ColorAtActionScriptConditionData.MAX_BLUE) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMaxBlue" (tostring string_))))))
    (do
      (error ((. (require "java.lang.Exception") "new") "Color At Action Script Condition Node Null") 0)))
  (self:init)
  self)
(fn ColorAtActionScriptCondition._new0 [self]
  (java_super_init BasicProfileActionScriptCondition self ColorAtActionScriptCondition.NAME)
  (ColorAtActionScriptCondition._init_fields self)
  (set self.point (Point.new 0 0))
  (self:init)
  self)
(fn ColorAtActionScriptCondition.init [self]
  (set self.colorAtActionScriptConditionJPanel (ColorAtActionScriptConditionJPanel.new self)))
(java_overload ColorAtActionScriptCondition "init" 0)
(fn ColorAtActionScriptCondition.getPoint [self]
  self.point)
(java_overload ColorAtActionScriptCondition "getPoint" 0)
(fn ColorAtActionScriptCondition.setPoint [self point]
  (set self.point point))
(do
  (java_overload ColorAtActionScriptCondition "setPoint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Point"))))))
(fn ColorAtActionScriptCondition.showDialog [self]
  (: (self.colorAtActionScriptConditionJPanel:getColorAtActionJDialog) "setVisible" true)
  (values))
(java_overload ColorAtActionScriptCondition "showDialog" 0)
(fn ColorAtActionScriptCondition.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put ColorAtActionScriptConditionData.LOCATION_X (tostring (. (self:getPoint) "x")))
  (hashMap:put ColorAtActionScriptConditionData.LOCATION_Y (tostring (. (self:getPoint) "y")))
  (hashMap:put ColorAtActionScriptConditionData.MIN_RED (tostring (: (self:getColorRangeInterface) "getMinRed")))
  (hashMap:put ColorAtActionScriptConditionData.MAX_RED (tostring (: (self:getColorRangeInterface) "getMaxRed")))
  (hashMap:put ColorAtActionScriptConditionData.MIN_GREEN (tostring (: (self:getColorRangeInterface) "getMinGreen")))
  (hashMap:put ColorAtActionScriptConditionData.MAX_GREEN (tostring (: (self:getColorRangeInterface) "getMaxGreen")))
  (hashMap:put ColorAtActionScriptConditionData.MIN_BLUE (tostring (: (self:getColorRangeInterface) "getMinBlue")))
  (hashMap:put ColorAtActionScriptConditionData.MAX_BLUE (tostring (: (self:getColorRangeInterface) "getMaxBlue")))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "HashMap: ") ((. (require "allbinary_java") "to_string") (tostring hashMap))) self "toHashMap()")
  hashMap)
(java_overload ColorAtActionScriptCondition "toHashMap" 0)
(fn ColorAtActionScriptCondition.toXmlNode [self document]
  (var node ((java_super BasicProfileActionScriptCondition "toXmlNode" 1) self document))
  (node:appendChild (ModDomHelper.createNodeWithValueNodes document ColorAtActionScriptConditionData.NAME (self:toHashMap)))
  node)
(do
  (java_overload ColorAtActionScriptCondition "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn ColorAtActionScriptCondition.shouldProcess [self frame]
  (var capturedBufferedImageCacheable (: (pick-values 1 (CapturedBufferedImagesCacheSingleton.getInstance)) "get" (tostring frame)))
  (var bufferedImage (capturedBufferedImageCacheable:getBufferedImage))
  (var automaticCacheInterface (ColorCacheFactory.getInstance))
  (var colorInteger (tostring (bufferedImage:getRGB (. (self:getPoint) "x") (. (self:getPoint) "y"))))
  (var colorCacheable (automaticCacheInterface:get colorInteger))
  (var color (colorCacheable:getColor))
  (if (self.colorRangeInterface:isInRange color)
    (do
      ((java_super BasicProfileActionScriptCondition "shouldProcess" 1) self frame))
    (do
      false)))
(do
  (java_overload ColorAtActionScriptCondition "shouldProcess" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn ColorAtActionScriptCondition.log [self]
  (var message (tostring (: (: (: (: (StringMaker.new) "append" "getPoint(): ") "append" (tostring (self:getPoint))) "append" (. (CommonSeps.getInstance) "NEW_LINE")) "append" (tostring (self:getColorRangeInterface)))))
  (self.logUtil:putF message self "log")
  (values))
(java_overload ColorAtActionScriptCondition "log" 0)
(fn ColorAtActionScriptCondition.getColorRangeInterface [self]
  self.colorRangeInterface)
(java_overload ColorAtActionScriptCondition "getColorRangeInterface" 0)
(fn ColorAtActionScriptCondition.setColorRangeInterface [self colorRangeInterface]
  (set self.colorRangeInterface colorRangeInterface))
(do
  (java_overload ColorAtActionScriptCondition "setColorRangeInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ColorRangeInterface"))))))
(set ColorAtActionScriptCondition.NAME "If Color At")
ColorAtActionScriptCondition

