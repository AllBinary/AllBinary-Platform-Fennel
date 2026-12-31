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
;; package org.allbinary.logic.communication.smtp
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var Email {})
(tset package.loaded "org.allbinary.logic.communication.smtp.Email" Email)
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
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var PrintStream (java_lazy "java.io.PrintStream"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Properties (java_lazy "java.util.Properties"))
(var Address (java_lazy "javax.mail.Address"))
(var Authenticator (java_lazy "javax.mail.Authenticator"))
(var Message (java_lazy "javax.mail.Message"))
(var MessagingException (java_lazy "javax.mail.MessagingException"))
(var Session (java_lazy "javax.mail.Session"))
(var InternetAddress (java_lazy "javax.mail.internet.InternetAddress"))
(var InternetHeaders (java_lazy "javax.mail.internet.InternetHeaders"))
(var MimeBodyPart (java_lazy "javax.mail.internet.MimeBodyPart"))
(var MimeMessage (java_lazy "javax.mail.internet.MimeMessage"))
(var MimeMultipart (java_lazy "javax.mail.internet.MimeMultipart"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var EmailInterface (require "org.allbinary.logic.communication.smtp.EmailInterface"))
(var EmailData (java_lazy "org.allbinary.logic.communication.smtp.EmailData"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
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
  (if jf_ret_17 jf_val_17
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
(set Email.__index Email)
(set Email.className "Email")
(set Email.javaClassName "org.allbinary.logic.communication.smtp.Email")
(set Email.java_implements " EmailInterface ")
(do
  (set Email.java_interfaces (fn []
      [EmailInterface])))
(fn Email._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pEmail (CommonStrings.getInstance))
  (if (= self.msg_pEmail nil)
    (do
      (set self.msg_pEmail nil)))
  (if (= self.properties_pEmail nil)
    (do
      (set self.properties_pEmail nil)))
  (if (= self.bs_pEmail nil)
    (do
      (set self.bs_pEmail nil)))
  (if (= self.isDebug_pEmail nil)
    (do
      (set self.isDebug_pEmail false))))
(fn Email._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 7)
    (do
      (Email._new7 self ...)) (= count 8)
    (do
      (Email._new8 self ...))
    (do
      (error (.. "No constructor of Email takes " (.. count " arguments")))
      (values))))
(fn Email.new [...]
  (var self (setmetatable {} Email))
  (Email._jinit self ...)
  self)
(fn Email._new7 [self from to subject server textBody htmlAttachment contentBase]
  (Email._init_fields self)
  (set self.isDebug_pEmail false)
  (self:init from to subject server textBody htmlAttachment contentBase)
  self)
(fn Email._new8 [self from to subject server textBody htmlAttachment contentBase isDebug]
  (Email._init_fields self)
  (set self.isDebug_pEmail isDebug)
  (self:init from to subject server textBody htmlAttachment contentBase)
  self)
(fn Email.init_j7 [self from to subject server textBody htmlAttachment contentBase]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (var mimeBodyParts (java_new_array nil ((fn []
      (if (not (pick-values 1 (stringValidationUtil:isEmpty htmlAttachment)))
        (do
          2)
        (do
          1))))))
      (tset mimeBodyParts 1 (MimeBodyPart.new))
      (: (. mimeBodyParts 1) "setText" textBody)
      (if (not (pick-values 1 (stringValidationUtil:isEmpty htmlAttachment)))
        (do
          (var internetHeaders (InternetHeaders.new))
          (internetHeaders:addHeader "Content-Type" "text/html")
          (if (not (pick-values 1 (stringValidationUtil:isEmpty contentBase)))
            (do
              (internetHeaders:addHeader "Content-Base" contentBase)))
          (tset mimeBodyParts 2 (MimeBodyPart.new internetHeaders [(string.byte htmlAttachment 1 (- 1))]))))
      (self:init server nil [(InternetAddress.new from)] [(InternetAddress.new to)] nil nil subject mimeBodyParts)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
            (do
              (var commonStrings (CommonStrings.getInstance))
              (self.logUtil:put commonStrings.EXCEPTION self "emailConstructor" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn Email.init_j8 [self server authenticator addresses_from addresses_to addresses_cc addresses_bcc subject mimeBodyParts]
  (set self.properties_pEmail (Properties.new))
  (self.properties_pEmail:put Email.SMTP_HOST server)
  (var (try_ok try_error try_value) (pcall (fn []
      (var hostName (. (StringUtil.getInstance) "EMPTY_STRING"))
      (if (: (StringValidationUtil.getInstance) "isEmpty" hostName)
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
            (do
              (self.logUtil:putF "Unable to get HostName so using fake" self "init()")))
          (self.properties_pEmail:put Email.SMTP_LOCAL_HOST "FakeHostName"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
            (do
              (self.logUtil:put "Continuing on Exception: Unable to get HostName" self "init()" e)))
          (self.properties_pEmail:put Email.SMTP_LOCAL_HOST "FakeHostName")))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if self.isDebug_pEmail
    (do
      (self.properties_pEmail:put Email.DEBUG "true")))
  (var session (Session.getInstance self.properties_pEmail authenticator))
  (if self.isDebug_pEmail
    (do
      (session:setDebug true)
      (set self.bs_pEmail ((. (require "java.io.ByteArrayOutputStream") "new")))
      (var printStream (PrintStream.new self.bs_pEmail))
      (session:setDebugOut printStream)))
  (set self.msg_pEmail (MimeMessage.new session))
  (self.msg_pEmail:addFrom addresses_from)
  (self.msg_pEmail:setRecipients Message.RecipientType.TO addresses_to)
  (self.msg_pEmail:setRecipients Message.RecipientType.CC addresses_cc)
  (self.msg_pEmail:setRecipients Message.RecipientType.BCC addresses_bcc)
  (self.msg_pEmail:setSubject subject)
  (var mimeMultipart (MimeMultipart.new))
  (for [i 0 (- (or mimeBodyParts.n (length mimeBodyParts)) 1)]
    (mimeMultipart:addBodyPart (. mimeBodyParts (+ i 1))))
  (self.msg_pEmail:setContent mimeMultipart)
  (values))
(fn Email.init [self ...]
  (var count (select "#" ...))
  (if (= count 7)
    (do
      (self:init_j7 ...))
    (do
      (if (= count 8)
        (do
          (self:init_j8 ...))
        (do
          (error (.. "No method init takes " (.. count " arguments")))
          (values))))))
(set Email.init__jdispatcher Email.init)
(fn Email.getMimeMessage [self]
  self.msg_pEmail)
(fn Email.getDebugInfo [self]
  (if self.isDebug_pEmail
    (do
      (.. "More Logging Before This To Standard Out: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") self.bs_pEmail)))))
    (do
      "Debugging Is Off")))
(fn Email.log [self]
  (.. "\nHashMap: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") (self:toHashMap)))))
(fn Email.toHashMap [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var hashMap (: (StdUtil.getInstance) "createHashMap"))
      (hashMap:put EmailData.SERVER (self.properties_pEmail:get Email.SMTP_HOST))
      (var addresses (self.msg_pEmail:getFrom))
      (if (not (rawequal addresses nil))
        (do
          (for [index 0 (- (or addresses.n (length addresses)) 1)]
            (hashMap:put EmailData.FROM ((. (require "allbinary_java") "to_string") (. addresses (+ index 1)))))))
      (set addresses (self.msg_pEmail:getRecipients Message.RecipientType.TO))
      (if (not (rawequal addresses nil))
        (do
          (for [index 0 (- (or addresses.n (length addresses)) 1)]
            (hashMap:put EmailData.TO ((. (require "allbinary_java") "to_string") (. addresses (+ index 1)))))))
      (set addresses (self.msg_pEmail:getRecipients Message.RecipientType.CC))
      (if (not (rawequal addresses nil))
        (do
          (for [index 0 (- (or addresses.n (length addresses)) 1)]
            (hashMap:put EmailData.CC ((. (require "allbinary_java") "to_string") (. addresses (+ index 1)))))))
      (set addresses (self.msg_pEmail:getRecipients Message.RecipientType.BCC))
      (if (not (rawequal addresses nil))
        (do
          (for [index 0 (- (or addresses.n (length addresses)) 1)]
            (hashMap:put EmailData.BCC ((. (require "allbinary_java") "to_string") (. addresses (+ index 1)))))))
      (hashMap:put EmailData.SUBJECT (self.msg_pEmail:getSubject))
      (var mimeMultipart (self.msg_pEmail:getContent))
      (if (not (rawequal mimeMultipart nil))
        (do
          (for [index 0 (- (mimeMultipart:getCount) 1)]
            (var content (: (mimeMultipart:getBodyPart index) "getContent"))
            (hashMap:put EmailData.CONTENT content))))
      (do
        (values "__jreturn" hashMap)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
            (do
              (self.logUtil:put self.commonStrings_pEmail.EXCEPTION self "toHashMap()" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn Email.toXmlNode [self document]
  (var node (ModDomHelper.createNameValueNodes document EmailData.NAME (self:toHashMap)))
  node)
(fn Email.toXmlDoc [self]
  (error ((. (require "java.lang.Exception") "new") (. (CommonStrings.getInstance) "NOT_IMPLEMENTED")) 0)
  (values))
(set Email.DEBUG "mail.debug")
(set Email.SMTP_HOST "mail.smtp.host")
(set Email.SMTP_PORT "mail.smtp.port")
(set Email.SMTP_USER "mail.smtp.user")
(set Email.SMTP_RETURN_ADDRESS "mail.from")
(set Email.SMTP_LOCAL_HOST "mail.smtp.localhost")
Email

