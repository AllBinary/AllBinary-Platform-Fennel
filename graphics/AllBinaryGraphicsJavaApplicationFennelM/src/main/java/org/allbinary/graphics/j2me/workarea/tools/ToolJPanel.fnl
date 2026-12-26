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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ToolJPanel {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel" ToolJPanel)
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
(var Font (java_lazy "java.awt.Font"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var MouseAdapter (java_lazy "java.awt.event.MouseAdapter"))
(var MouseEvent (java_lazy "java.awt.event.MouseEvent"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JList (java_lazy "javax.swing.JList"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var LinesGraphicItem (java_lazy "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem"))
(var ToolFactory (java_lazy "org.allbinary.graphics.j2me.workarea.tools.ToolFactory"))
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
(fn java_super_init [base self ...]
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(set ToolJPanel.__index ToolJPanel)
(set ToolJPanel.className "ToolJPanel")
(set ToolJPanel.javaClassName "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel")
(setmetatable ToolJPanel {"__index" JPanel})
(fn ToolJPanel._init_fields [self]
  (if (= self.arcJButton_pToolJPanel nil)
    (do
      (set self.arcJButton_pToolJPanel nil)))
  (if (= self.charJButton_pToolJPanel nil)
    (do
      (set self.charJButton_pToolJPanel nil)))
  (if (= self.colorJList_pToolJPanel nil)
    (do
      (set self.colorJList_pToolJPanel nil)))
  (if (= self.colorJPanel_pToolJPanel nil)
    (do
      (set self.colorJPanel_pToolJPanel nil)))
  (if (= self.dottedArcJButton_pToolJPanel nil)
    (do
      (set self.dottedArcJButton_pToolJPanel nil)))
  (if (= self.dottedFillArcJButton_pToolJPanel nil)
    (do
      (set self.dottedFillArcJButton_pToolJPanel nil)))
  (if (= self.dottedFillRectJButton_pToolJPanel nil)
    (do
      (set self.dottedFillRectJButton_pToolJPanel nil)))
  (if (= self.dottedFillRountRectJButton_pToolJPanel nil)
    (do
      (set self.dottedFillRountRectJButton_pToolJPanel nil)))
  (if (= self.dottedLineJButton_pToolJPanel nil)
    (do
      (set self.dottedLineJButton_pToolJPanel nil)))
  (if (= self.dottedRectButton_pToolJPanel nil)
    (do
      (set self.dottedRectButton_pToolJPanel nil)))
  (if (= self.fillArcJButton_pToolJPanel nil)
    (do
      (set self.fillArcJButton_pToolJPanel nil)))
  (if (= self.fillRectJButton_pToolJPanel nil)
    (do
      (set self.fillRectJButton_pToolJPanel nil)))
  (if (= self.fillRoundRectJButton_pToolJPanel nil)
    (do
      (set self.fillRoundRectJButton_pToolJPanel nil)))
  (if (= self.imageJButton_pToolJPanel nil)
    (do
      (set self.imageJButton_pToolJPanel nil)))
  (if (= self.lineJButton_pToolJPanel nil)
    (do
      (set self.lineJButton_pToolJPanel nil)))
  (if (= self.rectJButton_pToolJPanel nil)
    (do
      (set self.rectJButton_pToolJPanel nil)))
  (if (= self.roundRectJButton_pToolJPanel nil)
    (do
      (set self.roundRectJButton_pToolJPanel nil)))
  (if (= self.stringJButton_pToolJPanel nil)
    (do
      (set self.stringJButton_pToolJPanel nil))))
(fn ToolJPanel._jinit [self]
  (java_super_init JPanel self)
  (ToolJPanel._init_fields self)
  (self:initComponents)
  self)
(fn ToolJPanel.new [...]
  (var self (setmetatable {} ToolJPanel))
  (ToolJPanel._jinit self ...)
  self)
(fn ToolJPanel.initComponents [self]
  (set self.lineJButton_pToolJPanel (JButton.new))
  (set self.rectJButton_pToolJPanel (JButton.new))
  (set self.arcJButton_pToolJPanel (JButton.new))
  (set self.stringJButton_pToolJPanel (JButton.new))
  (set self.charJButton_pToolJPanel (JButton.new))
  (set self.roundRectJButton_pToolJPanel (JButton.new))
  (set self.imageJButton_pToolJPanel (JButton.new))
  (set self.fillArcJButton_pToolJPanel (JButton.new))
  (set self.fillRectJButton_pToolJPanel (JButton.new))
  (set self.fillRoundRectJButton_pToolJPanel (JButton.new))
  (set self.dottedLineJButton_pToolJPanel (JButton.new))
  (set self.dottedRectButton_pToolJPanel (JButton.new))
  (set self.dottedArcJButton_pToolJPanel (JButton.new))
  (set self.dottedFillRectJButton_pToolJPanel (JButton.new))
  (set self.dottedFillArcJButton_pToolJPanel (JButton.new))
  (set self.dottedFillRountRectJButton_pToolJPanel (JButton.new))
  (set self.colorJPanel_pToolJPanel (JPanel.new))
  (set self.colorJList_pToolJPanel (JList.new))
  (self:setLayout (GridLayout.new 17 1))
  (self.lineJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.lineJButton_pToolJPanel:setText (LinesGraphicItem.getStaticName))
  (self.lineJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mouseClicked [self evt]
        (: (or (and self.lineJButtonMouseClicked self) java_outer_self) "lineJButtonMouseClicked" evt)
        (values))
      (java_overload o "mouseClicked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.lineJButton_pToolJPanel)
  (self.rectJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.rectJButton_pToolJPanel:setText "Rect")
  (self.rectJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mouseClicked [self evt]
        (: (or (and self.rectJButtonMouseClicked self) java_outer_self) "rectJButtonMouseClicked" evt)
        (values))
      (java_overload o "mouseClicked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.rectJButton_pToolJPanel)
  (self.arcJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.arcJButton_pToolJPanel:setText "Arc")
  (self.arcJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.arcJButtonMousePressed self) java_outer_self) "arcJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.arcJButton_pToolJPanel)
  (self.stringJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.stringJButton_pToolJPanel:setText "String")
  (self.stringJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.stringJButtonMousePressed self) java_outer_self) "stringJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.stringJButton_pToolJPanel)
  (self.charJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.charJButton_pToolJPanel:setText "Char")
  (self.charJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.charJButtonMousePressed self) java_outer_self) "charJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.charJButton_pToolJPanel)
  (self.roundRectJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.roundRectJButton_pToolJPanel:setText "Round Rect")
  (self.roundRectJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.roundRectJButtonMousePressed self) java_outer_self) "roundRectJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.roundRectJButton_pToolJPanel)
  (self.imageJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.imageJButton_pToolJPanel:setText "Image")
  (self.imageJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.imageJButtonMousePressed self) java_outer_self) "imageJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.imageJButton_pToolJPanel)
  (self.fillArcJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.fillArcJButton_pToolJPanel:setText "Fill Arc")
  (self.fillArcJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.fillArcJButtonMousePressed self) java_outer_self) "fillArcJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.fillArcJButton_pToolJPanel)
  (self.fillRectJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.fillRectJButton_pToolJPanel:setText "Fill Rect")
  (self.fillRectJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.fillRectJButtonMousePressed self) java_outer_self) "fillRectJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.fillRectJButton_pToolJPanel)
  (self.fillRoundRectJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.fillRoundRectJButton_pToolJPanel:setText "Fill Rnd Rect")
  (self.fillRoundRectJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.fillRoundRectJButtonMousePressed self) java_outer_self) "fillRoundRectJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.fillRoundRectJButton_pToolJPanel)
  (self.dottedLineJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.dottedLineJButton_pToolJPanel:setText "Dot Line")
  (self.dottedLineJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedLineJButtonMousePressed self) java_outer_self) "dottedLineJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.dottedLineJButton_pToolJPanel)
  (self.dottedRectButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.dottedRectButton_pToolJPanel:setText "Dot Rect")
  (self.dottedRectButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedRectButtonMousePressed self) java_outer_self) "dottedRectButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.dottedRectButton_pToolJPanel)
  (self.dottedArcJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.dottedArcJButton_pToolJPanel:setText "Dot Arc")
  (self.dottedArcJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedArcJButtonMousePressed self) java_outer_self) "dottedArcJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.dottedArcJButton_pToolJPanel)
  (self.dottedFillRectJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.dottedFillRectJButton_pToolJPanel:setText "Dot Fill Rect")
  (self.dottedFillRectJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedFillRectJButtonMousePressed self) java_outer_self) "dottedFillRectJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.dottedFillRectJButton_pToolJPanel)
  (self.dottedFillArcJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.dottedFillArcJButton_pToolJPanel:setText "Dot Fill Arc")
  (self.dottedFillArcJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedFillArcJButtonMousePressed self) java_outer_self) "dottedFillArcJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.dottedFillArcJButton_pToolJPanel)
  (self.dottedFillRountRectJButton_pToolJPanel:setFont (Font.new "Dialog" 0 10))
  (self.dottedFillRountRectJButton_pToolJPanel:setText "Dot Fill Rnd Rect")
  (self.dottedFillRountRectJButton_pToolJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedFillRountRectJButtonMousePressed self) java_outer_self) "dottedFillRountRectJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self:add self.dottedFillRountRectJButton_pToolJPanel)
  (self.colorJPanel_pToolJPanel:setLayout (GridLayout.new 1 1))
  (self.colorJPanel_pToolJPanel:add self.colorJList_pToolJPanel)
  (self:add self.colorJPanel_pToolJPanel)
  (values))
(java_overload ToolJPanel "initComponents" 0 nil "")
(fn ToolJPanel.dottedFillRountRectJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedFillRountRectJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedFillRountRectJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.dottedFillArcJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedFillArcJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedFillArcJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.dottedFillRectJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedFillRectJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedFillRectJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.dottedArcJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedArcJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedArcJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.dottedRectButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedRectButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedRectButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.dottedLineJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedLineJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedLineJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.fillRoundRectJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.fillRoundRectJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "fillRoundRectJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.fillRectJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.fillRectJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "fillRectJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.fillArcJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.fillArcJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "fillArcJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.imageJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.imageJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "imageJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.roundRectJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.roundRectJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "roundRectJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.charJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.charJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "charJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.stringJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.stringJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "stringJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.arcJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.arcJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "arcJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.rectJButtonMouseClicked [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.rectJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "rectJButtonMouseClicked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn ToolJPanel.lineJButtonMouseClicked [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.lineJButton_pToolJPanel:getText))
  (values))
(do
  (java_overload ToolJPanel "lineJButtonMouseClicked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
ToolJPanel

