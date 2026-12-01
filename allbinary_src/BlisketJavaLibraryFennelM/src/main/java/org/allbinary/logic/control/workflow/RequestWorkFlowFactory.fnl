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
;; package org.allbinary.logic.control.workflow
(var RequestWorkFlowFactory {})
(tset package.loaded "org.allbinary.logic.control.workflow.RequestWorkFlowFactory" RequestWorkFlowFactory)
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
(var ServletConfig (java_lazy "javax.servlet.ServletConfig"))
(var ServletContext (java_lazy "javax.servlet.ServletContext"))
(var ServletRequest (java_lazy "javax.servlet.ServletRequest"))
(var ServletResponse (java_lazy "javax.servlet.ServletResponse"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var WorkFlowEntityFactory (java_lazy "org.allbinary.data.tables.workflow.WorkFlowEntityFactory"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var WorkFlowData (java_lazy "org.allbinary.logic.control.workflow.WorkFlowData"))
(var WorkFlowInterface (java_lazy "org.allbinary.logic.control.workflow.WorkFlowInterface"))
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
(set RequestWorkFlowFactory.__index RequestWorkFlowFactory)
(set RequestWorkFlowFactory.className "RequestWorkFlowFactory")
(set RequestWorkFlowFactory.javaClassName "org.allbinary.logic.control.workflow.RequestWorkFlowFactory")
(fn RequestWorkFlowFactory._jinit [self]
  self)
(fn RequestWorkFlowFactory.new [...]
  (var self (setmetatable {} RequestWorkFlowFactory))
  (RequestWorkFlowFactory._jinit self ...)
  self)
(fn RequestWorkFlowFactory.getInstance_j4 [request response servletConfig servletContext]
  (var httpRequest request)
  (var requestCommand (httpRequest:getPathInfo))
  (var index (- (or (string.find requestCommand (. (AbPathData.getInstance) "SEPARATOR") 1 true) 0) 1))
  (var storeName (string.sub requestCommand (+ 0 1) index))
  (var requestName (string.sub requestCommand (+ index 1) (length requestCommand)))
  (: (: (WorkFlowEntityFactory.getInstance) "create2") "get" requestName storeName))
(fn RequestWorkFlowFactory.getInstance_j2 [hashMap pageContext]
  (var workFlowName (: (pageContext:getRequest) "getParameter" (. (WorkFlowData.getInstance) "NAME")))
  (var weblisketSession (WeblisketSession.new hashMap pageContext))
  (var storeName (weblisketSession:getStoreName))
  (: (: (WorkFlowEntityFactory.getInstance) "create2") "get" workFlowName storeName))
(fn RequestWorkFlowFactory.getInstance [...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (RequestWorkFlowFactory.getInstance_j4 ...))
    (do
      (if (= count 2)
        (do
          (RequestWorkFlowFactory.getInstance_j2 ...))
        (do
          (error (.. "No method getInstance takes " (.. count " arguments")))
          (values))))))
(set RequestWorkFlowFactory.getInstance__jdispatcher RequestWorkFlowFactory.getInstance)
RequestWorkFlowFactory

