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
;; package org.allbinary.graphics.j2me.workarea.tools
(var ToolFactory {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.ToolFactory" ToolFactory)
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
(var StatusFactory (java_lazy "org.allbinary.graphics.j2me.StatusFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GraphicItemFactory (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory"))
(var GraphicsItemInterfaceFactoryInterface (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicsItemInterfaceFactoryInterface"))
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
(set ToolFactory.__index ToolFactory)
(set ToolFactory.className "ToolFactory")
(set ToolFactory.javaClassName "org.allbinary.graphics.j2me.workarea.tools.ToolFactory")
(fn ToolFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pToolFactory (CommonStrings.getInstance))
  (set self.selectedTool_pToolFactory nil)
  (set self.tool_pToolFactory nil)
  (set self.SELECTED_LABEL_pToolFactory "Selected: "))
(fn ToolFactory._jinit [self]
  (ToolFactory._init_fields self)
  self)
(fn ToolFactory.new []
  (ToolFactory._jinit (setmetatable {} ToolFactory)))
(fn ToolFactory.getInstance []
  ToolFactory.instance_f)
(fn ToolFactory.setSelectedTool [self tool]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (StatusFactory.getInstance) "setStatus" (.. ((. (require "allbinary_java") "to_string") self.SELECTED_LABEL_pToolFactory) ((. (require "allbinary_java") "to_string") tool)))
      (set self.tool_pToolFactory tool))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pToolFactory.EXCEPTION self "setSelectionTool" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn ToolFactory.getSelectedToolFactory [self]
  (: (StatusFactory.getInstance) "setStatus" (.. "Tool In Use: " ((. (require "allbinary_java") "to_string") self.tool_pToolFactory)))
  (if (not (rawequal self.tool_pToolFactory nil))
    (do
      (set self.selectedTool_pToolFactory (: (GraphicItemFactory.getInstance) "getInstance" self.tool_pToolFactory))
      (self.logUtil:putF (.. "New Tool: " ((. (require "allbinary_java") "to_string") self.selectedTool_pToolFactory)) self "getSelectedToolFactory")
      self.selectedTool_pToolFactory)
    (do
      nil)))
(set ToolFactory.instance_f (ToolFactory.new))
ToolFactory

