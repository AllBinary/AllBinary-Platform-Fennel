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
;; package org.allbinary.logic.visual.dhtml.style.css
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CssElementView {})
(tset package.loaded "org.allbinary.logic.visual.dhtml.style.css.CssElementView" CssElementView)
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
(var DomData (java_lazy "org.allbinary.data.tree.dom.DomData"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CssPropertiesValidationFactory (java_lazy "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertiesValidationFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var CssElementData (java_lazy "org.allbinary.logic.visual.dhtml.style.css.CssElementData"))
(var CssElementsValidationFactory (java_lazy "org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory"))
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
(set CssElementView.__index CssElementView)
(set CssElementView.className "CssElementView")
(set CssElementView.javaClassName "org.allbinary.logic.visual.dhtml.style.css.CssElementView")
(set CssElementView.java_implements " DomNodeInterface ")
(do
  (set CssElementView.java_interfaces (fn []
      [DomNodeInterface])))
(fn CssElementView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.TITLE_pCssElementView "title")
  (set self.DESCRIPTION_pCssElementView "description")
  (if (= self.value_pCssElementView nil)
    (do
      (set self.value_pCssElementView nil)))
  (if (= self.title_pCssElementView nil)
    (do
      (set self.title_pCssElementView nil)))
  (if (= self.description_pCssElementView nil)
    (do
      (set self.description_pCssElementView nil)))
  (if (= self.cssElementVector nil)
    (do
      (set self.cssElementVector nil)))
  (if (= self.cssPropertyVector nil)
    (do
      (set self.cssPropertyVector nil))))
(fn CssElementView._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (CssElementView._new0 self ...)) (= count 1)
    (do
      (CssElementView._new1 self ...))
    (do
      (error (.. "No constructor of CssElementView takes " (.. count " arguments")))
      (values))))
(fn CssElementView.new [...]
  (var self (setmetatable {} CssElementView))
  (CssElementView._jinit self ...)
  self)
(fn CssElementView._new0 [self]
  (CssElementView._init_fields self)
  (set self.cssPropertyVector (BasicArrayListD.new))
  (var stringUtil (StringUtil.getInstance))
  (set self.title_pCssElementView stringUtil.EMPTY_STRING)
  (set self.description_pCssElementView stringUtil.EMPTY_STRING)
  (set self.value_pCssElementView stringUtil.EMPTY_STRING)
  self)
(fn CssElementView._new1 [self node]
  (CssElementView._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (var valueNode (DomSearchHelper.getNode DomData.VALUE (node:getChildNodes)))
      (set self.value_pCssElementView (DomNodeHelper.getTextNodeValue valueNode))
      (var titleValueNode (DomSearchHelper.getNodeNoThrow self.TITLE_pCssElementView (node:getChildNodes)))
      (if (not (rawequal titleValueNode nil))
        (do
          (set self.title_pCssElementView (DomNodeHelper.getTextNodeValue titleValueNode)))
        (do
          (var stringUtil (StringUtil.getInstance))
          (set self.title_pCssElementView stringUtil.EMPTY_STRING)))
      (var descriptionValueNode (DomSearchHelper.getNodeNoThrow self.DESCRIPTION_pCssElementView (node:getChildNodes)))
      (if (not (rawequal descriptionValueNode nil))
        (do
          (set self.description_pCssElementView (DomNodeHelper.getTextNodeValue descriptionValueNode)))
        (do
          (set self.description_pCssElementView (. (StringUtil.getInstance) "EMPTY_STRING"))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (StringMaker.new) "append" "Value: ") "append" self.value_pCssElementView) "append" "\nTitle: ") "append" self.title_pCssElementView) "append" "\nDescription: ") "append" self.description_pCssElementView)) self self.commonStrings.CONSTRUCTOR)))
      (var cssElementStyleNodeVector (DomSearchHelper.getAllNodes (. (CssElementData.getInstance) "NAME") (node:getChildNodes)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. "Child Css Elements: " ((. (require "allbinary_java") "to_string") (cssElementStyleNodeVector:size))) self "CssElementView()")))
      (set self.cssElementVector (CssElementsValidationFactory.getInstance cssElementStyleNodeVector))
      (var nodeList (node:getChildNodes))
      (set self.cssPropertyVector (CssPropertiesValidationFactory.getInstance nodeList)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:put ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (StringMaker.new) "append" "Value: ") "append" self.value_pCssElementView) "append" "\nTitle: ") "append" self.title_pCssElementView) "append" "\nDescription: ") "append" self.description_pCssElementView)) self self.commonStrings.CONSTRUCTOR e)))
          (error ((. (require "java.lang.Exception") "new") "CssElementView") 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn CssElementView.getValue [self]
  self.value_pCssElementView)
(fn CssElementView.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put DomData.VALUE self.value_pCssElementView)
  (hashMap:put self.TITLE_pCssElementView self.title_pCssElementView)
  (hashMap:put self.DESCRIPTION_pCssElementView self.description_pCssElementView)
  hashMap)
(fn CssElementView.toXmlNode [self document]
  (var hashMap (self:toHashMap))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "CssView HashMap: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") hashMap))) self "toXmlNode")))
  (var node (ModDomHelper.createNodeWithValueNodes document (. (CssElementData.getInstance) "NAME") hashMap))
  (var size (self.cssPropertyVector:size))
  (for [index 0 (- size 1)]
    (var cssPropertyDomNodeInterface (self.cssPropertyVector:get index))
    (node:appendChild (cssPropertyDomNodeInterface:toXmlNode document)))
  (var size2 (self.cssElementVector:size))
  (for [index 0 (- size2 1)]
    (var cssElementDomNodeInterface (self.cssElementVector:get index))
    (node:appendChild (cssElementDomNodeInterface:toXmlNode document)))
  node)
CssElementView

