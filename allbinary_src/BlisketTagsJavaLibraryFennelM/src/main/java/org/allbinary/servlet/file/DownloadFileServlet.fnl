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
;; package org.allbinary.servlet.file
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var DownloadFileServlet {})
(tset package.loaded "org.allbinary.servlet.file.DownloadFileServlet" DownloadFileServlet)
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
(var IOException (java_lazy "java.io.IOException"))
(var InputStream (java_lazy "java.io.InputStream"))
(var HashMap (java_lazy "java.util.HashMap"))
(var ServletException (java_lazy "javax.servlet.ServletException"))
(var HttpServlet (java_lazy "javax.servlet.http.HttpServlet"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var HttpServletResponse (java_lazy "javax.servlet.http.HttpServletResponse"))
(var AuthenticationHelper (java_lazy "admin.taghelpers.AuthenticationHelper"))
(var AuthenticationHelperFactory (java_lazy "admin.taghelpers.AuthenticationHelperFactory"))
(var AuthenticationHelperUtil (java_lazy "admin.taghelpers.AuthenticationHelperUtil"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CloudStreamUtil (java_lazy "org.allbinary.logic.io.CloudStreamUtil"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BlisketServletUtil (java_lazy "org.allbinary.servlet.BlisketServletUtil"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set DownloadFileServlet.__index DownloadFileServlet)
(set DownloadFileServlet.className "DownloadFileServlet")
(set DownloadFileServlet.javaClassName "org.allbinary.servlet.file.DownloadFileServlet")
(setmetatable DownloadFileServlet {"__index" HttpServlet})
(fn DownloadFileServlet._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.DOWNLOAD "download")
  (set self.DEFAULT_BUFFER_SIZE 16384))
(fn DownloadFileServlet._jinit [self]
  (java_super_init HttpServlet self)
  (DownloadFileServlet._init_fields self)
  self)
(fn DownloadFileServlet.new []
  (DownloadFileServlet._jinit (setmetatable {} DownloadFileServlet)))
(fn DownloadFileServlet.processRequest [self request response]
  (var inputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (: (BlisketServletUtil.getInstance) "init" request)
      (var requestPath (request:getRequestURI))
      (if (rawequal requestPath nil)
        (do
          (response:sendError HttpServletResponse.SC_NOT_FOUND)
          (do
            "__jreturn"))
        (do
          (var beginIndex (- (or (string.find requestPath self.DOWNLOAD 1 true) 0) 1))
          (var filePath (. (StringUtil.getInstance) "EMPTY_STRING"))
          (if (>= beginIndex 0)
            (do
              (set filePath (string.sub requestPath (+ (+ beginIndex (length self.DOWNLOAD)) 1))))
            (do
              (response:sendError HttpServletResponse.SC_NOT_FOUND)))
          (var file (AbFile.createAbFile (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") filePath))))
          (if (not (pick-values 1 (file:exists)))
            (do
              (response:sendError HttpServletResponse.SC_NOT_FOUND)
              (do
                "__jreturn"))
            (do
              (var hashMap (: (StdUtil.getInstance) "createHashMap"))
              (var authenticationHelper (: (AuthenticationHelperFactory.new) "getInstance" hashMap request))
              (if (authenticationHelper:isAuthenticated)
                (do
                  (if (: (AuthenticationHelperUtil.getInstance) "isAuthorized" authenticationHelper filePath)
                    (do
                      (set inputStream (: (CloudStreamUtil.getInstance) "getFile" file))
                      (var contentType (: (self:getServletContext) "getMimeType" (file:getName)))
                      (if (rawequal contentType nil)
                        (do
                          (set contentType "application/octet-stream")))
                      (response:reset)
                      (response:setBufferSize self.DEFAULT_BUFFER_SIZE)
                      (response:setContentType contentType)
                      (response:setHeader "Content-Length" (tostring (: file "length")))
                      (var stringBuffer (StringMaker.new))
                      (stringBuffer:append "attachment; filename=\"")
                      (stringBuffer:append (file:getName))
                      (stringBuffer:append (. (CommonSeps.getInstance) "QUOTE"))
                      (response:setHeader "Content-Disposition" (tostring stringBuffer))
                      (: (StreamUtil.getInstance) "get" inputStream (response:getOutputStream) (java_typed_array "B" (java_new_array 0 16348))))
                    (do
                      (response:sendError HttpServletResponse.SC_UNAUTHORIZED "You are not Authorized"))))
                (do
                  (response:sendError HttpServletResponse.SC_UNAUTHORIZED "Please Login"))))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "processRequest()" e)))
      (response:sendError HttpServletResponse.SC_NOT_FOUND)))
  (do
    (: (StreamUtil.getInstance) "close" (response:getOutputStream))
    (if (not (pick-values 1 (: (StreamUtil.getInstance) "close" inputStream)))
      nil))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(do
  (java_overload DownloadFileServlet "processRequest" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest"))) (or (= java_a2 nil) (java_is java_a2 "HttpServletResponse"))))))
(fn DownloadFileServlet.doGet [self request response]
  (self:processRequest request response)
  (values))
(do
  (java_overload DownloadFileServlet "doGet" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest"))) (or (= java_a2 nil) (java_is java_a2 "HttpServletResponse"))))))
(fn DownloadFileServlet.doPost [self request response]
  (self:processRequest request response)
  (values))
(do
  (java_overload DownloadFileServlet "doPost" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest"))) (or (= java_a2 nil) (java_is java_a2 "HttpServletResponse"))))))
(fn DownloadFileServlet.getServletInfo [self]
  "Serves Up Cloud Files")
(java_overload DownloadFileServlet "getServletInfo" 0)
DownloadFileServlet

