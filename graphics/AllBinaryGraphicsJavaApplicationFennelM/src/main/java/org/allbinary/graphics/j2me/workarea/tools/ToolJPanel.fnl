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
(var ToolJPanel {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel" ToolJPanel)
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
(set ToolJPanel.__index ToolJPanel)
(set ToolJPanel.className "ToolJPanel")
(set ToolJPanel.javaClassName "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel")
(setmetatable ToolJPanel {"__index" JPanel})
(fn ToolJPanel._init_fields [self]
  (if (= self.arcJButton nil)
    (do
      (set self.arcJButton nil)))
  (if (= self.charJButton nil)
    (do
      (set self.charJButton nil)))
  (if (= self.colorJList nil)
    (do
      (set self.colorJList nil)))
  (if (= self.colorJPanel nil)
    (do
      (set self.colorJPanel nil)))
  (if (= self.dottedArcJButton nil)
    (do
      (set self.dottedArcJButton nil)))
  (if (= self.dottedFillArcJButton nil)
    (do
      (set self.dottedFillArcJButton nil)))
  (if (= self.dottedFillRectJButton nil)
    (do
      (set self.dottedFillRectJButton nil)))
  (if (= self.dottedFillRountRectJButton nil)
    (do
      (set self.dottedFillRountRectJButton nil)))
  (if (= self.dottedLineJButton nil)
    (do
      (set self.dottedLineJButton nil)))
  (if (= self.dottedRectButton nil)
    (do
      (set self.dottedRectButton nil)))
  (if (= self.fillArcJButton nil)
    (do
      (set self.fillArcJButton nil)))
  (if (= self.fillRectJButton nil)
    (do
      (set self.fillRectJButton nil)))
  (if (= self.fillRoundRectJButton nil)
    (do
      (set self.fillRoundRectJButton nil)))
  (if (= self.imageJButton nil)
    (do
      (set self.imageJButton nil)))
  (if (= self.lineJButton nil)
    (do
      (set self.lineJButton nil)))
  (if (= self.rectJButton nil)
    (do
      (set self.rectJButton nil)))
  (if (= self.roundRectJButton nil)
    (do
      (set self.roundRectJButton nil)))
  (if (= self.stringJButton nil)
    (do
      (set self.stringJButton nil))))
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
  (set self.lineJButton (JButton.new))
  (set self.rectJButton (JButton.new))
  (set self.arcJButton (JButton.new))
  (set self.stringJButton (JButton.new))
  (set self.charJButton (JButton.new))
  (set self.roundRectJButton (JButton.new))
  (set self.imageJButton (JButton.new))
  (set self.fillArcJButton (JButton.new))
  (set self.fillRectJButton (JButton.new))
  (set self.fillRoundRectJButton (JButton.new))
  (set self.dottedLineJButton (JButton.new))
  (set self.dottedRectButton (JButton.new))
  (set self.dottedArcJButton (JButton.new))
  (set self.dottedFillRectJButton (JButton.new))
  (set self.dottedFillArcJButton (JButton.new))
  (set self.dottedFillRountRectJButton (JButton.new))
  (set self.colorJPanel (JPanel.new))
  (set self.colorJList (JList.new))
  (self:setLayout (GridLayout.new 17 1))
  (self.lineJButton:setFont (Font.new "Dialog" 0 10))
  (self.lineJButton:setText (LinesGraphicItem.getStaticName))
  (self.lineJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mouseClicked [self evt]
        (: (or (and self.lineJButtonMouseClicked self) java_outer_self) "lineJButtonMouseClicked" evt)
        (values))
      (java_overload o "mouseClicked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.lineJButton)
  (self.rectJButton:setFont (Font.new "Dialog" 0 10))
  (self.rectJButton:setText "Rect")
  (self.rectJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mouseClicked [self evt]
        (: (or (and self.rectJButtonMouseClicked self) java_outer_self) "rectJButtonMouseClicked" evt)
        (values))
      (java_overload o "mouseClicked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.rectJButton)
  (self.arcJButton:setFont (Font.new "Dialog" 0 10))
  (self.arcJButton:setText "Arc")
  (self.arcJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.arcJButtonMousePressed self) java_outer_self) "arcJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.arcJButton)
  (self.stringJButton:setFont (Font.new "Dialog" 0 10))
  (self.stringJButton:setText "String")
  (self.stringJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.stringJButtonMousePressed self) java_outer_self) "stringJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.stringJButton)
  (self.charJButton:setFont (Font.new "Dialog" 0 10))
  (self.charJButton:setText "Char")
  (self.charJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.charJButtonMousePressed self) java_outer_self) "charJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.charJButton)
  (self.roundRectJButton:setFont (Font.new "Dialog" 0 10))
  (self.roundRectJButton:setText "Round Rect")
  (self.roundRectJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.roundRectJButtonMousePressed self) java_outer_self) "roundRectJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.roundRectJButton)
  (self.imageJButton:setFont (Font.new "Dialog" 0 10))
  (self.imageJButton:setText "Image")
  (self.imageJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.imageJButtonMousePressed self) java_outer_self) "imageJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.imageJButton)
  (self.fillArcJButton:setFont (Font.new "Dialog" 0 10))
  (self.fillArcJButton:setText "Fill Arc")
  (self.fillArcJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.fillArcJButtonMousePressed self) java_outer_self) "fillArcJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.fillArcJButton)
  (self.fillRectJButton:setFont (Font.new "Dialog" 0 10))
  (self.fillRectJButton:setText "Fill Rect")
  (self.fillRectJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.fillRectJButtonMousePressed self) java_outer_self) "fillRectJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.fillRectJButton)
  (self.fillRoundRectJButton:setFont (Font.new "Dialog" 0 10))
  (self.fillRoundRectJButton:setText "Fill Rnd Rect")
  (self.fillRoundRectJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.fillRoundRectJButtonMousePressed self) java_outer_self) "fillRoundRectJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.fillRoundRectJButton)
  (self.dottedLineJButton:setFont (Font.new "Dialog" 0 10))
  (self.dottedLineJButton:setText "Dot Line")
  (self.dottedLineJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedLineJButtonMousePressed self) java_outer_self) "dottedLineJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.dottedLineJButton)
  (self.dottedRectButton:setFont (Font.new "Dialog" 0 10))
  (self.dottedRectButton:setText "Dot Rect")
  (self.dottedRectButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedRectButtonMousePressed self) java_outer_self) "dottedRectButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.dottedRectButton)
  (self.dottedArcJButton:setFont (Font.new "Dialog" 0 10))
  (self.dottedArcJButton:setText "Dot Arc")
  (self.dottedArcJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedArcJButtonMousePressed self) java_outer_self) "dottedArcJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.dottedArcJButton)
  (self.dottedFillRectJButton:setFont (Font.new "Dialog" 0 10))
  (self.dottedFillRectJButton:setText "Dot Fill Rect")
  (self.dottedFillRectJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedFillRectJButtonMousePressed self) java_outer_self) "dottedFillRectJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.dottedFillRectJButton)
  (self.dottedFillArcJButton:setFont (Font.new "Dialog" 0 10))
  (self.dottedFillArcJButton:setText "Dot Fill Arc")
  (self.dottedFillArcJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedFillArcJButtonMousePressed self) java_outer_self) "dottedFillArcJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.dottedFillArcJButton)
  (self.dottedFillRountRectJButton:setFont (Font.new "Dialog" 0 10))
  (self.dottedFillRountRectJButton:setText "Dot Fill Rnd Rect")
  (self.dottedFillRountRectJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.dottedFillRountRectJButtonMousePressed self) java_outer_self) "dottedFillRountRectJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self:add self.dottedFillRountRectJButton)
  (self.colorJPanel:setLayout (GridLayout.new 1 1))
  (self.colorJPanel:add self.colorJList)
  (self:add self.colorJPanel)
  (values))
(java_overload ToolJPanel "initComponents" 0)
(fn ToolJPanel.dottedFillRountRectJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedFillRountRectJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedFillRountRectJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.dottedFillArcJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedFillArcJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedFillArcJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.dottedFillRectJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedFillRectJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedFillRectJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.dottedArcJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedArcJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedArcJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.dottedRectButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedRectButton:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedRectButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.dottedLineJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.dottedLineJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "dottedLineJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.fillRoundRectJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.fillRoundRectJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "fillRoundRectJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.fillRectJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.fillRectJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "fillRectJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.fillArcJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.fillArcJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "fillArcJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.imageJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.imageJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "imageJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.roundRectJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.roundRectJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "roundRectJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.charJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.charJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "charJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.stringJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.stringJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "stringJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.arcJButtonMousePressed [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.arcJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "arcJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.rectJButtonMouseClicked [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.rectJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "rectJButtonMouseClicked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn ToolJPanel.lineJButtonMouseClicked [self evt]
  (: (ToolFactory.getInstance) "setSelectedTool" (self.lineJButton:getText))
  (values))
(do
  (java_overload ToolJPanel "lineJButtonMouseClicked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
ToolJPanel

