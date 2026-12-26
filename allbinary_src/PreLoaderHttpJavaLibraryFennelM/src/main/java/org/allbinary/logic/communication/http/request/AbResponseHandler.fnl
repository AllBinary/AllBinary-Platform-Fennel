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
;; package org.allbinary.logic.communication.http.request
(var AbResponseHandler {})
(tset package.loaded "org.allbinary.logic.communication.http.request.AbResponseHandler" AbResponseHandler)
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
(var RequestDispatcher (java_lazy "javax.servlet.RequestDispatcher"))
(var ServletException (java_lazy "javax.servlet.ServletException"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var HttpServletResponse (java_lazy "javax.servlet.http.HttpServletResponse"))
(var JspTagException (java_lazy "javax.servlet.jsp.JspTagException"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set AbResponseHandler.__index AbResponseHandler)
(set AbResponseHandler.className "AbResponseHandler")
(set AbResponseHandler.javaClassName "org.allbinary.logic.communication.http.request.AbResponseHandler")
(fn AbResponseHandler._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn AbResponseHandler._jinit [self]
  (AbResponseHandler._init_fields self)
  self)
(fn AbResponseHandler.new [...]
  (var self (setmetatable {} AbResponseHandler))
  (AbResponseHandler._jinit self ...)
  self)
(fn AbResponseHandler.sendJspTagRedirect [pageContext e]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
        (do
          (logUtil:put "Jsp Tag Exception" "AbResponseHandler" "sendJspRedirect()" e)))
      (AbResponseHandler.sendRedirect pageContext (. (FREEBLISKET_PATH_GLOBALS.getInstance) "ERRORPAGE"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e2 try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LICENSINGERROR"))
            (do
              (logUtil:put "Exception in Redirect Handling" "AbResponseHandler" "sendJspRedirect" e)))
          (error (java_exception "JspTagException") 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn AbResponseHandler.sendServletRedirect [pageContext e]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
        (do
          (logUtil:put "Jsp Tag Exception" "AbResponseHandler" "sendJspRedirect()" e)))
      (AbResponseHandler.sendRedirect pageContext (. (FREEBLISKET_PATH_GLOBALS.getInstance) "ERRORPAGE"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e2 try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LICENSINGERROR"))
            (do
              (logUtil:put "Exception in Redirect Handling" "AbResponseHandler" "sendJspRedirect" e)))
          (error (java_exception "ServletException") 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn AbResponseHandler.sendJspTagLicensingRedirect [pageContext e]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
        (do
          (logUtil:put "Licensing Exception" "AbResponseHandler" "sendJspTagLicensingRedirect()" e)))
      (AbResponseHandler.sendRedirect pageContext (. (FREEBLISKET_PATH_GLOBALS.getInstance) "LICENSEERRORPAGE"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e2 try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LICENSINGERROR"))
            (do
              (logUtil:put "Exception in Redirect Handling" "AbResponseHandler" "sendJspTagLicensingRedirect" e)))
          (error (java_exception "JspTagException") 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn AbResponseHandler.sendServletLicensingRedirect [pageContext e]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
        (do
          (logUtil:put "Licensing Exception" "AbResponseHandler" "sendServletLicensingRedirect()" e)))
      (AbResponseHandler.sendRedirect pageContext (. (FREEBLISKET_PATH_GLOBALS.getInstance) "LICENSEERRORPAGE"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e2 try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LICENSINGERROR"))
            (do
              (logUtil:put "Exception in Redirect Handling" "AbResponseHandler" "sendServletLicensingRedirect" e)))
          (error (java_exception "ServletException") 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn AbResponseHandler.sendRedirect [pageContext page]
  (var request (pageContext:getRequest))
  (var response (pageContext:getResponse))
  (var requestDispatcher (request:getRequestDispatcher page))
  (if (response:isCommitted)
    (do
      (response:sendRedirect page))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (requestDispatcher:forward request response)
      (values))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "Exception")
            (do
              (set try_ok true)
              (var e try_error)
              (: (pageContext:getOut) "print" (.. "Error: " ((. (require "allbinary_java") "to_string") page)))))))
      (if (not try_ok)
        (do
          (error try_error 0))))))
AbResponseHandler

