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
;; package org.allbinary.graphics.j2me
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MyFrame {})
(tset package.loaded "org.allbinary.graphics.j2me.MyFrame" MyFrame)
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
(var awt (java_lazy "java.awt"))
(var File (java_lazy "java.io.File"))
(var HashMap (java_lazy "java.util.HashMap"))
(var swing (java_lazy "javax.swing"))
(var XslHelper (java_lazy "org.allbinary.data.tree.dom.XslHelper"))
(var DomHelper (java_lazy "org.allbinary.dom.DomHelper"))
(var NewWorkAreaJDialog (java_lazy "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog"))
(var RotateJDialog (java_lazy "org.allbinary.graphics.j2me.dialog.RotateJDialog"))
(var WorkAreaDom (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaDom"))
(var WorkAreaJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel"))
(var WorkAreaJPanelInterface (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface"))
(var MyCanvasEvent (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent"))
(var MyCanvasEventService (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService"))
(var MyCanvasEventSource (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource"))
(var FileJDialog (java_lazy "org.allbinary.gui.dialog.FileJDialog"))
(var FileJDialogListenerInterface (java_lazy "org.allbinary.gui.dialog.FileJDialogListenerInterface"))
(var HashMapJDialogListenerInterface (java_lazy "org.allbinary.gui.dialog.HashMapJDialogListenerInterface"))
(var LOGGING (java_lazy "org.allbinary.log.LOGGING"))
(var GuiLog (java_lazy "org.allbinary.logic.communication.log.GuiLog"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var BorderLayout (java_lazy "java.awt.BorderLayout"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var KeyListener (java_lazy "java.awt.event.KeyListener"))
(var MouseAdapter (java_lazy "java.awt.event.MouseAdapter"))
(var MouseEvent (java_lazy "java.awt.event.MouseEvent"))
(var WindowAdapter (java_lazy "java.awt.event.WindowAdapter"))
(var WindowEvent (java_lazy "java.awt.event.WindowEvent"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JFrame (java_lazy "javax.swing.JFrame"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JMenu (java_lazy "javax.swing.JMenu"))
(var JMenuBar (java_lazy "javax.swing.JMenuBar"))
(var JMenuItem (java_lazy "javax.swing.JMenuItem"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTabbedPane (java_lazy "javax.swing.JTabbedPane"))
(var JToolBar (java_lazy "javax.swing.JToolBar"))
(var ChangeEvent (java_lazy "javax.swing.event.ChangeEvent"))
(var ChangeListener (java_lazy "javax.swing.event.ChangeListener"))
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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
(set MyFrame.__index MyFrame)
(set MyFrame.className "MyFrame")
(set MyFrame.javaClassName "org.allbinary.graphics.j2me.MyFrame")
(setmetatable MyFrame {"__index" JFrame})
(set MyFrame.java_implements " FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener ")
(do
  (set MyFrame.java_interfaces (fn []
      [FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener])))
(fn MyFrame._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pMyFrame (CommonStrings.getInstance))
  (set self.guiLog_pMyFrame (GuiLog.getInstance))
  (set self.xslHelper_pMyFrame (XslHelper.getInstance))
  (set self.JAVA_TEMPLATE_pMyFrame "svgExport.xsl")
  (set self.SAVEEXTENSION_pMyFrame ".gxml")
  (set self.JAVAEXTENSION_pMyFrame ".javax")
  (if (= self.fileJDialog_pMyFrame nil)
    (do
      (set self.fileJDialog_pMyFrame nil)))
  (if (= self.rotateJDialog_pMyFrame nil)
    (do
      (set self.rotateJDialog_pMyFrame nil)))
  (if (= self.animateJButton_pMyFrame nil)
    (do
      (set self.animateJButton_pMyFrame nil)))
  (if (= self.autoDamageJMenuItem_pMyFrame nil)
    (do
      (set self.autoDamageJMenuItem_pMyFrame nil)))
  (if (= self.autoExplodeJMenuItem_pMyFrame nil)
    (do
      (set self.autoExplodeJMenuItem_pMyFrame nil)))
  (if (= self.autoGrowJMenuItem_pMyFrame nil)
    (do
      (set self.autoGrowJMenuItem_pMyFrame nil)))
  (if (= self.autoRotateGenerationJMenuItem_pMyFrame nil)
    (do
      (set self.autoRotateGenerationJMenuItem_pMyFrame nil)))
  (if (= self.autoSheildMenuItem_pMyFrame nil)
    (do
      (set self.autoSheildMenuItem_pMyFrame nil)))
  (if (= self.autoShrinkJMenuItem_pMyFrame nil)
    (do
      (set self.autoShrinkJMenuItem_pMyFrame nil)))
  (if (= self.centerJMenuItem_pMyFrame nil)
    (do
      (set self.centerJMenuItem_pMyFrame nil)))
  (if (= self.copyJMenuItem1_pMyFrame nil)
    (do
      (set self.copyJMenuItem1_pMyFrame nil)))
  (if (= self.exitJMenuItem_pMyFrame nil)
    (do
      (set self.exitJMenuItem_pMyFrame nil)))
  (if (= self.explodeAllJMenuItem_pMyFrame nil)
    (do
      (set self.explodeAllJMenuItem_pMyFrame nil)))
  (if (= self.exportJMenuItem1_pMyFrame nil)
    (do
      (set self.exportJMenuItem1_pMyFrame nil)))
  (if (= self.fileJMenu_pMyFrame nil)
    (do
      (set self.fileJMenu_pMyFrame nil)))
  (if (= self.frameJMenu_pMyFrame nil)
    (do
      (set self.frameJMenu_pMyFrame nil)))
  (if (= self.generateJMenu_pMyFrame nil)
    (do
      (set self.generateJMenu_pMyFrame nil)))
  (if (= self.insertAfterJMenuItem_pMyFrame nil)
    (do
      (set self.insertAfterJMenuItem_pMyFrame nil)))
  (if (= self.insertBeforeJMenuItem_pMyFrame nil)
    (do
      (set self.insertBeforeJMenuItem_pMyFrame nil)))
  (if (= self.jButton1_pMyFrame nil)
    (do
      (set self.jButton1_pMyFrame nil)))
  (if (= self.jButton2_pMyFrame nil)
    (do
      (set self.jButton2_pMyFrame nil)))
  (if (= self.jButton3_pMyFrame nil)
    (do
      (set self.jButton3_pMyFrame nil)))
  (if (= self.jButton4_pMyFrame nil)
    (do
      (set self.jButton4_pMyFrame nil)))
  (if (= self.jButton41_pMyFrame nil)
    (do
      (set self.jButton41_pMyFrame nil)))
  (if (= self.jButton5_pMyFrame nil)
    (do
      (set self.jButton5_pMyFrame nil)))
  (if (= self.jMenu1_pMyFrame nil)
    (do
      (set self.jMenu1_pMyFrame nil)))
  (if (= self.jMenuItem1_pMyFrame nil)
    (do
      (set self.jMenuItem1_pMyFrame nil)))
  (if (= self.jPanel1_pMyFrame nil)
    (do
      (set self.jPanel1_pMyFrame nil)))
  (if (= self.jTabbedPane_pMyFrame nil)
    (do
      (set self.jTabbedPane_pMyFrame nil)))
  (if (= self.jToolBar1_pMyFrame nil)
    (do
      (set self.jToolBar1_pMyFrame nil)))
  (if (= self.mainJPanel_pMyFrame nil)
    (do
      (set self.mainJPanel_pMyFrame nil)))
  (if (= self.menuJMenuBar_pMyFrame nil)
    (do
      (set self.menuJMenuBar_pMyFrame nil)))
  (if (= self.newJMenuItem_pMyFrame nil)
    (do
      (set self.newJMenuItem_pMyFrame nil)))
  (if (= self.nextFrameJMenuItem_pMyFrame nil)
    (do
      (set self.nextFrameJMenuItem_pMyFrame nil)))
  (if (= self.objectJMenu_pMyFrame nil)
    (do
      (set self.objectJMenu_pMyFrame nil)))
  (if (= self.openJButton_pMyFrame nil)
    (do
      (set self.openJButton_pMyFrame nil)))
  (if (= self.openJMenuItem_pMyFrame nil)
    (do
      (set self.openJMenuItem_pMyFrame nil)))
  (if (= self.playJButton_pMyFrame nil)
    (do
      (set self.playJButton_pMyFrame nil)))
  (if (= self.previousFrameJMenuItem_pMyFrame nil)
    (do
      (set self.previousFrameJMenuItem_pMyFrame nil)))
  (if (= self.removeJMenuItem_pMyFrame nil)
    (do
      (set self.removeJMenuItem_pMyFrame nil)))
  (if (= self.saveAsJMenuItem_pMyFrame nil)
    (do
      (set self.saveAsJMenuItem_pMyFrame nil)))
  (if (= self.saveJButton_pMyFrame nil)
    (do
      (set self.saveJButton_pMyFrame nil)))
  (if (= self.saveJMenuItem_pMyFrame nil)
    (do
      (set self.saveJMenuItem_pMyFrame nil)))
  (if (= self.statusJPanel_pMyFrame nil)
    (do
      (set self.statusJPanel_pMyFrame nil)))
  (if (= self.stopJjButton_pMyFrame nil)
    (do
      (set self.stopJjButton_pMyFrame nil)))
  (if (= self.viewJMenu_pMyFrame nil)
    (do
      (set self.viewJMenu_pMyFrame nil)))
  (if (= self.zoomInJMenuItem_pMyFrame nil)
    (do
      (set self.zoomInJMenuItem_pMyFrame nil)))
  (if (= self.zoomOutJMenuItem_pMyFrame nil)
    (do
      (set self.zoomOutJMenuItem_pMyFrame nil))))
(fn MyFrame._jinit [self]
  (java_super_init JFrame self)
  (MyFrame._init_fields self)
  (self:initComponents)
  (self:setSize (Dimension.new 550 400))
  (self.mainJPanel_pMyFrame:setSize (Dimension.new 550 400))
  (self.jTabbedPane_pMyFrame:setSize (Dimension.new 550 400))
  (set self.fileJDialog_pMyFrame (FileJDialog.new))
  (self.fileJDialog_pMyFrame:addFinishedListener self)
  (set self.rotateJDialog_pMyFrame (RotateJDialog.new self false))
  self)
(fn MyFrame.new [...]
  (var self (setmetatable {} MyFrame))
  (MyFrame._jinit self ...)
  self)
(fn MyFrame.initComponents [self]
  (set self.jToolBar1_pMyFrame (JToolBar.new))
  (set self.jButton2_pMyFrame (JButton.new))
  (set self.saveJButton_pMyFrame (JButton.new))
  (set self.jButton1_pMyFrame (JButton.new))
  (set self.openJButton_pMyFrame (JButton.new))
  (set self.jButton3_pMyFrame (JButton.new))
  (set self.jButton4_pMyFrame (JButton.new))
  (set self.jButton41_pMyFrame (JButton.new))
  (set self.jButton5_pMyFrame (JButton.new))
  (set self.animateJButton_pMyFrame (JButton.new))
  (set self.playJButton_pMyFrame (JButton.new))
  (set self.stopJjButton_pMyFrame (JButton.new))
  (set self.jPanel1_pMyFrame (JPanel.new))
  (set self.mainJPanel_pMyFrame (JPanel.new))
  (set self.jTabbedPane_pMyFrame (JTabbedPane.new))
  (set self.statusJPanel_pMyFrame (JPanel.new))
  (set MyFrame.statusJLabel (JLabel.new))
  (set self.menuJMenuBar_pMyFrame (JMenuBar.new))
  (set self.fileJMenu_pMyFrame (JMenu.new))
  (set self.newJMenuItem_pMyFrame (JMenuItem.new))
  (set self.openJMenuItem_pMyFrame (JMenuItem.new))
  (set self.saveJMenuItem_pMyFrame (JMenuItem.new))
  (set self.saveAsJMenuItem_pMyFrame (JMenuItem.new))
  (set self.exportJMenuItem1_pMyFrame (JMenuItem.new))
  (set self.exitJMenuItem_pMyFrame (JMenuItem.new))
  (set self.viewJMenu_pMyFrame (JMenu.new))
  (set self.zoomInJMenuItem_pMyFrame (JMenuItem.new))
  (set self.zoomOutJMenuItem_pMyFrame (JMenuItem.new))
  (set self.objectJMenu_pMyFrame (JMenu.new))
  (set self.explodeAllJMenuItem_pMyFrame (JMenuItem.new))
  (set self.frameJMenu_pMyFrame (JMenu.new))
  (set self.previousFrameJMenuItem_pMyFrame (JMenuItem.new))
  (set self.nextFrameJMenuItem_pMyFrame (JMenuItem.new))
  (set self.removeJMenuItem_pMyFrame (JMenuItem.new))
  (set self.copyJMenuItem1_pMyFrame (JMenuItem.new))
  (set self.insertAfterJMenuItem_pMyFrame (JMenuItem.new))
  (set self.insertBeforeJMenuItem_pMyFrame (JMenuItem.new))
  (set self.generateJMenu_pMyFrame (JMenu.new))
  (set self.centerJMenuItem_pMyFrame (JMenuItem.new))
  (set self.autoDamageJMenuItem_pMyFrame (JMenuItem.new))
  (set self.autoExplodeJMenuItem_pMyFrame (JMenuItem.new))
  (set self.autoGrowJMenuItem_pMyFrame (JMenuItem.new))
  (set self.jMenuItem1_pMyFrame (JMenuItem.new))
  (set self.autoRotateGenerationJMenuItem_pMyFrame (JMenuItem.new))
  (set self.autoSheildMenuItem_pMyFrame (JMenuItem.new))
  (set self.autoShrinkJMenuItem_pMyFrame (JMenuItem.new))
  (set self.jMenu1_pMyFrame (JMenu.new))
  (self:addWindowListener ((fn []
      (var java_outer_self self)
      (var o (or (and WindowAdapter.new (WindowAdapter.new)) (setmetatable {} {"__index" WindowAdapter})))
      (fn o.windowClosing [self evt]
        (: (or (and self.exitForm self) java_outer_self) "exitForm" evt)
        (values))
      (java_overload o "windowClosing" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent")))) "ClassOrInterfaceType:WindowEvent")
      o)))
  (self.jButton2_pMyFrame:setText "New")
  (self.jButton2_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButton2ActionPerformed self) java_outer_self) "jButton2ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jToolBar1_pMyFrame:add self.jButton2_pMyFrame)
  (self.saveJButton_pMyFrame:setText "Save")
  (self.saveJButton_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.saveJButtonActionPerformed self) java_outer_self) "saveJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jToolBar1_pMyFrame:add self.saveJButton_pMyFrame)
  (self.jButton1_pMyFrame:setText "Export")
  (self.jButton1_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButton1ActionPerformed self) java_outer_self) "jButton1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jToolBar1_pMyFrame:add self.jButton1_pMyFrame)
  (self.openJButton_pMyFrame:setText "Open")
  (self.openJButton_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.openJButtonActionPerformed self) java_outer_self) "openJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jToolBar1_pMyFrame:add self.openJButton_pMyFrame)
  (self.jButton3_pMyFrame:setText "Copy")
  (self.jToolBar1_pMyFrame:add self.jButton3_pMyFrame)
  (self.jButton4_pMyFrame:setText "Insert Before")
  (self.jToolBar1_pMyFrame:add self.jButton4_pMyFrame)
  (self.jButton41_pMyFrame:setText "Insert After")
  (self.jToolBar1_pMyFrame:add self.jButton41_pMyFrame)
  (self.jButton5_pMyFrame:setText "Delete")
  (self.jToolBar1_pMyFrame:add self.jButton5_pMyFrame)
  (self.animateJButton_pMyFrame:setText "AnimateEdit")
  (self.jToolBar1_pMyFrame:add self.animateJButton_pMyFrame)
  (self.playJButton_pMyFrame:setText "Play")
  (self.playJButton_pMyFrame:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.playJButtonMousePressed self) java_outer_self) "playJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self.jToolBar1_pMyFrame:add self.playJButton_pMyFrame)
  (self.stopJjButton_pMyFrame:setText "Stop")
  (self.stopJjButton_pMyFrame:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.stopJjButtonMousePressed self) java_outer_self) "stopJjButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self.jToolBar1_pMyFrame:add self.stopJjButton_pMyFrame)
  (: (self:getContentPane) "add" self.jToolBar1_pMyFrame BorderLayout.NORTH)
  (self.jPanel1_pMyFrame:setLayout (GridLayout.new 1 0))
  (self.mainJPanel_pMyFrame:setLayout (GridLayout.new 1 0))
  (self.jTabbedPane_pMyFrame:setMinimumSize (Dimension.new 550 400))
  (self.jTabbedPane_pMyFrame:addChangeListener ((fn []
      (var java_outer_self self)
      (var o (or (and ChangeListener.new (ChangeListener.new)) (setmetatable {} {"__index" ChangeListener})))
      (fn o.stateChanged [self evt]
        (: (or (and self.jTabbedPaneStateChanged self) java_outer_self) "jTabbedPaneStateChanged" evt)
        (values))
      (java_overload o "stateChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ChangeEvent")))) "ClassOrInterfaceType:ChangeEvent")
      o)))
  (self.mainJPanel_pMyFrame:add self.jTabbedPane_pMyFrame)
  (self.jPanel1_pMyFrame:add self.mainJPanel_pMyFrame)
  (: (self:getContentPane) "add" self.jPanel1_pMyFrame BorderLayout.CENTER)
  (self.statusJPanel_pMyFrame:setLayout (GridLayout.new 1 0))
  (MyFrame.statusJLabel:setText "Status Bar")
  (self.statusJPanel_pMyFrame:add MyFrame.statusJLabel)
  (: (self:getContentPane) "add" self.statusJPanel_pMyFrame BorderLayout.SOUTH)
  (self.fileJMenu_pMyFrame:setText "File")
  (self.fileJMenu_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.fileJMenuActionPerformed self) java_outer_self) "fileJMenuActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.newJMenuItem_pMyFrame:setText "New")
  (self.newJMenuItem_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newJMenuItemActionPerformed self) java_outer_self) "newJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.fileJMenu_pMyFrame:add self.newJMenuItem_pMyFrame)
  (self.openJMenuItem_pMyFrame:setText "Open")
  (self.openJMenuItem_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.openJMenuItemActionPerformed self) java_outer_self) "openJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.fileJMenu_pMyFrame:add self.openJMenuItem_pMyFrame)
  (self.saveJMenuItem_pMyFrame:setText "Save")
  (self.saveJMenuItem_pMyFrame:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.saveJMenuItemMousePressed self) java_outer_self) "saveJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self.fileJMenu_pMyFrame:add self.saveJMenuItem_pMyFrame)
  (self.saveAsJMenuItem_pMyFrame:setText "SaveAs")
  (self.fileJMenu_pMyFrame:add self.saveAsJMenuItem_pMyFrame)
  (self.exportJMenuItem1_pMyFrame:setText "Export")
  (self.exportJMenuItem1_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.exportJMenuItem1ActionPerformed self) java_outer_self) "exportJMenuItem1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.fileJMenu_pMyFrame:add self.exportJMenuItem1_pMyFrame)
  (self.exitJMenuItem_pMyFrame:setText "Exit")
  (self.exitJMenuItem_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.exitJMenuItemActionPerformed self) java_outer_self) "exitJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.fileJMenu_pMyFrame:add self.exitJMenuItem_pMyFrame)
  (self.menuJMenuBar_pMyFrame:add self.fileJMenu_pMyFrame)
  (self.viewJMenu_pMyFrame:setText "View")
  (self.zoomInJMenuItem_pMyFrame:setText "Zoom In")
  (self.zoomInJMenuItem_pMyFrame:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.zoomInJMenuItemMousePressed self) java_outer_self) "zoomInJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self.viewJMenu_pMyFrame:add self.zoomInJMenuItem_pMyFrame)
  (self.zoomOutJMenuItem_pMyFrame:setText "Zoom Out")
  (self.zoomOutJMenuItem_pMyFrame:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.zoomOutJMenuItemMousePressed self) java_outer_self) "zoomOutJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self.viewJMenu_pMyFrame:add self.zoomOutJMenuItem_pMyFrame)
  (self.menuJMenuBar_pMyFrame:add self.viewJMenu_pMyFrame)
  (self.objectJMenu_pMyFrame:setText "Objects")
  (self.explodeAllJMenuItem_pMyFrame:setText "Explode All")
  (self.explodeAllJMenuItem_pMyFrame:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.explodeAllJMenuItemMousePressed self) java_outer_self) "explodeAllJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self.objectJMenu_pMyFrame:add self.explodeAllJMenuItem_pMyFrame)
  (self.menuJMenuBar_pMyFrame:add self.objectJMenu_pMyFrame)
  (self.frameJMenu_pMyFrame:setText "Frame")
  (self.frameJMenu_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.frameJMenuActionPerformed self) java_outer_self) "frameJMenuActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.previousFrameJMenuItem_pMyFrame:setText "Previous")
  (self.frameJMenu_pMyFrame:add self.previousFrameJMenuItem_pMyFrame)
  (self.nextFrameJMenuItem_pMyFrame:setText (. (CommonLabels.getInstance) "NEXT"))
  (self.frameJMenu_pMyFrame:add self.nextFrameJMenuItem_pMyFrame)
  (self.removeJMenuItem_pMyFrame:setText "Remove")
  (self.frameJMenu_pMyFrame:add self.removeJMenuItem_pMyFrame)
  (self.copyJMenuItem1_pMyFrame:setText "Copy")
  (self.frameJMenu_pMyFrame:add self.copyJMenuItem1_pMyFrame)
  (self.insertAfterJMenuItem_pMyFrame:setText "Ins After")
  (self.frameJMenu_pMyFrame:add self.insertAfterJMenuItem_pMyFrame)
  (self.insertBeforeJMenuItem_pMyFrame:setText "Ins Before")
  (self.frameJMenu_pMyFrame:add self.insertBeforeJMenuItem_pMyFrame)
  (self.menuJMenuBar_pMyFrame:add self.frameJMenu_pMyFrame)
  (self.generateJMenu_pMyFrame:setText "Generate")
  (self.centerJMenuItem_pMyFrame:setText "Center")
  (self.centerJMenuItem_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.centerJMenuItemActionPerformed self) java_outer_self) "centerJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.generateJMenu_pMyFrame:add self.centerJMenuItem_pMyFrame)
  (self.autoDamageJMenuItem_pMyFrame:setText "Damage")
  (self.generateJMenu_pMyFrame:add self.autoDamageJMenuItem_pMyFrame)
  (self.autoExplodeJMenuItem_pMyFrame:setText "Explode")
  (self.autoExplodeJMenuItem_pMyFrame:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.autoExplodeJMenuItemMousePressed self) java_outer_self) "autoExplodeJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self.generateJMenu_pMyFrame:add self.autoExplodeJMenuItem_pMyFrame)
  (self.autoGrowJMenuItem_pMyFrame:setText "Grow")
  (self.generateJMenu_pMyFrame:add self.autoGrowJMenuItem_pMyFrame)
  (self.jMenuItem1_pMyFrame:setText "Mirror")
  (self.jMenuItem1_pMyFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jMenuItem1ActionPerformed self) java_outer_self) "jMenuItem1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.generateJMenu_pMyFrame:add self.jMenuItem1_pMyFrame)
  (self.autoRotateGenerationJMenuItem_pMyFrame:setText "Rotate")
  (self.autoRotateGenerationJMenuItem_pMyFrame:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.autoRotateGenerationJMenuItemMousePressed self) java_outer_self) "autoRotateGenerationJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self.generateJMenu_pMyFrame:add self.autoRotateGenerationJMenuItem_pMyFrame)
  (self.autoSheildMenuItem_pMyFrame:setText "Shield")
  (self.generateJMenu_pMyFrame:add self.autoSheildMenuItem_pMyFrame)
  (self.autoShrinkJMenuItem_pMyFrame:setText "Shrink")
  (self.generateJMenu_pMyFrame:add self.autoShrinkJMenuItem_pMyFrame)
  (self.menuJMenuBar_pMyFrame:add self.generateJMenu_pMyFrame)
  (self.jMenu1_pMyFrame:setText "Help")
  (self.menuJMenuBar_pMyFrame:add self.jMenu1_pMyFrame)
  (self:setJMenuBar self.menuJMenuBar_pMyFrame)
  (self:pack)
  (values))
(java_overload MyFrame "initComponents" 0 nil "")
(fn MyFrame.explodeAllJMenuItemMousePressed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (MyCanvasEventService.fire (MyCanvasEvent.new (MyCanvasEventSource.new MyCanvasEventService.EXPLODE nil)))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pMyFrame.EXCEPTION self "explodeAllJMenuItemMousePressed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload MyFrame "explodeAllJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn MyFrame.autoExplodeJMenuItemMousePressed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (MyCanvasEventService.fire (MyCanvasEvent.new (MyCanvasEventSource.new MyCanvasEventService.AUTOEXPLODE nil)))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pMyFrame.EXCEPTION self "autoExplodeJMenuItemMousePressed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload MyFrame "autoExplodeJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn MyFrame.stopJjButtonMousePressed [self evt]
  (: (self:getSelectedWorkArea) "stop")
  (values))
(do
  (java_overload MyFrame "stopJjButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn MyFrame.playJButtonMousePressed [self evt]
  (: (self:getSelectedWorkArea) "play")
  (values))
(do
  (java_overload MyFrame "playJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn MyFrame.autoRotateGenerationJMenuItemMousePressed [self evt]
  (self.rotateJDialog_pMyFrame:setVisible true)
  (values))
(do
  (java_overload MyFrame "autoRotateGenerationJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn MyFrame.zoomOutJMenuItemMousePressed [self evt]
  (: (self:getSelectedWorkArea) "changeZoom" (- 1))
  (values))
(do
  (java_overload MyFrame "zoomOutJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn MyFrame.zoomInJMenuItemMousePressed [self evt]
  (: (self:getSelectedWorkArea) "changeZoom" 1)
  (values))
(do
  (java_overload MyFrame "zoomInJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn MyFrame.openJMenuItemActionPerformed [self evt]
  (self:openGraphics)
  (values))
(do
  (java_overload MyFrame "openJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.exportJMenuItem1ActionPerformed [self evt]
  (self:export)
  (values))
(do
  (java_overload MyFrame "exportJMenuItem1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.saveJMenuItemMousePressed [self evt]
  (self:save)
  (values))
(do
  (java_overload MyFrame "saveJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn MyFrame.jTabbedPaneStateChanged [self evt]
  (self:updateSelectedWorkArea)
  (values))
(do
  (java_overload MyFrame "jTabbedPaneStateChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ChangeEvent")))) "ClassOrInterfaceType:ChangeEvent"))
(fn MyFrame.frameJMenuActionPerformed [self evt] nil)
(do
  (java_overload MyFrame "frameJMenuActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.exitJMenuItemActionPerformed [self evt]
  (os.exit 0)
  (values))
(do
  (java_overload MyFrame "exitJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.newJMenuItemActionPerformed [self evt]
  (self:newGraphics)
  (values))
(do
  (java_overload MyFrame "newJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.fileJMenuActionPerformed [self evt] nil)
(do
  (java_overload MyFrame "fileJMenuActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.exitForm [self evt]
  (os.exit 0)
  (values))
(do
  (java_overload MyFrame "exitForm" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent")))) "ClassOrInterfaceType:WindowEvent"))
(fn MyFrame.openJButtonActionPerformed [self evt]
  (self:openGraphics)
  (values))
(do
  (java_overload MyFrame "openJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.jButton2ActionPerformed [self evt]
  (self:newGraphics)
  (values))
(do
  (java_overload MyFrame "jButton2ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.centerJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (MyCanvasEventService.fire (MyCanvasEvent.new (MyCanvasEventSource.new MyCanvasEventService.CENTER nil)))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pMyFrame.EXCEPTION self "centerJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload MyFrame "centerJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.saveJButtonActionPerformed [self evt]
  (self:save)
  (values))
(do
  (java_overload MyFrame "saveJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.jButton1ActionPerformed [self evt]
  (self:export)
  (values))
(do
  (java_overload MyFrame "jButton1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.jMenuItem1ActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (self:getSelectedWorkArea) "autoMirror")
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pMyFrame.EXCEPTION self "centerJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload MyFrame "jMenuItem1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MyFrame.onFiles [self files]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (.. "Reading: " ((. (require "allbinary_java") "to_string") files)) self "onFiles")
      (for [index 0 (- (or files.n (length files)) 1)]
        (var document (: (DomHelper.getInstance) "createDocument" (. files (+ index 1))))
        (var workAreaJPanel (WorkAreaJPanel.new (WorkAreaDom.new document) (self:getSize)))
        (workAreaJPanel:setLayout (GridLayout.new 1 1))
        (self:add workAreaJPanel))
      (self.fileJDialog_pMyFrame:setVisible false)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pMyFrame.EXCEPTION self "onFiles" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload MyFrame "onFiles" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))) "ArrayType:[ClassOrInterfaceType:File"))
(fn MyFrame.newGraphics [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var newName (.. "graphic" ((. (require "allbinary_java") "to_string") MyFrame.numberOfWorkAreas)))
      (var dim (self:getSize))
      (var newDialog (NewWorkAreaJDialog.new self false dim newName)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LOGGING.contains LOGGING.MENUEVENT)
            (do
              (self.guiLog_pMyFrame:put self.commonStrings_pMyFrame.EXCEPTION self "newJMenuItemActionPerformed" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload MyFrame "newGraphics" 0 nil "")
(fn MyFrame.openGraphics [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "openImageJMenuItemActionPerformed")
      (self.fileJDialog_pMyFrame:setVisible true)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LOGGING.contains LOGGING.MENUEVENT)
            (do
              (self.guiLog_pMyFrame:put self.commonStrings_pMyFrame.EXCEPTION self "open" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload MyFrame "openGraphics" 0 nil "")
(fn MyFrame.export [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var workAreaJPanel (self.jTabbedPane_pMyFrame:getSelectedComponent))
      (var file (File.new (.. ((. (require "allbinary_java") "to_string") MyFrame.SAVE_PATH) (.. "/" (.. ((. (require "allbinary_java") "to_string") (workAreaJPanel:getName)) ((. (require "allbinary_java") "to_string") self.JAVAEXTENSION_pMyFrame))))))
      (var document (workAreaJPanel:toDocument))
      (self.logUtil:putF (.. "Export: " ((. (require "allbinary_java") "to_string") (: (DomHelper.getInstance) "toString" document))) self "exportJMenuItem1ActionPerformed")
      (self.xslHelper_pMyFrame:export file (.. ((. (require "allbinary_java") "to_string") MyFrame.TEMPLATE_EXPORT_PATH) (.. "/" ((. (require "allbinary_java") "to_string") self.JAVA_TEMPLATE_pMyFrame))) document)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LOGGING.contains LOGGING.MENUEVENT)
            (do
              (self.guiLog_pMyFrame:put self.commonStrings_pMyFrame.EXCEPTION self "export" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload MyFrame "export" 0 nil "")
(fn MyFrame.save [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var workAreaJPanel (self.jTabbedPane_pMyFrame:getSelectedComponent))
      (: (DomHelper.getInstance) "save" (File.new (.. ((. (require "allbinary_java") "to_string") MyFrame.SAVE_PATH) (.. "/" (.. ((. (require "allbinary_java") "to_string") (workAreaJPanel:getName)) ((. (require "allbinary_java") "to_string") self.SAVEEXTENSION_pMyFrame))))) (workAreaJPanel:toDocument))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LOGGING.contains LOGGING.MENUEVENT)
            (do
              (self.guiLog_pMyFrame:put self.commonStrings_pMyFrame.EXCEPTION self self.commonStrings_pMyFrame.SAVE e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload MyFrame "save" 0 nil "")
(fn MyFrame.onHashMap [self hashMap]
  (var angleIncrementInteger (hashMap:get ((. (require "java.lang.Integer") "valueOf") 0)))
  (var totalRotationInteger (hashMap:get ((. (require "java.lang.Integer") "valueOf") 1)))
  (: (self:getSelectedWorkArea) "autoRotate" ((. (require "allbinary_java") "number_value") angleIncrementInteger "intValue") ((. (require "allbinary_java") "number_value") totalRotationInteger "intValue"))
  (values))
(do
  (java_overload MyFrame "onHashMap" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap")))) "ClassOrInterfaceType:HashMap"))
(fn MyFrame.getSelectedWorkArea [self]
  (self.jTabbedPane_pMyFrame:getSelectedComponent))
(java_overload MyFrame "getSelectedWorkArea" 0 nil "")
(fn MyFrame.updateSelectedWorkArea [self]
  (var numberOfTabs (self.jTabbedPane_pMyFrame:getTabCount))
  (for [index 0 (- numberOfTabs 1)]
    (var workAreaJPanel (self.jTabbedPane_pMyFrame:getComponentAt index))
    (workAreaJPanel:deselect))
  (var workAreaJPanel (self.jTabbedPane_pMyFrame:getSelectedComponent))
  (if (not (rawequal workAreaJPanel nil))
    (do
      (workAreaJPanel:select))))
(java_overload MyFrame "updateSelectedWorkArea" 0 nil "")
(fn MyFrame.add [self newCanvasInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (set MyFrame.numberOfWorkAreas (- (band (+ (+ MyFrame.numberOfWorkAreas 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if (rawequal MyFrame.numberOfWorkAreas MyFrame.MAXWORKAREAS)
        (do
          (error ((. (require "java.lang.Exception") "new")) 0)))
      (self.jTabbedPane_pMyFrame:addTab (newCanvasInterface:getName) newCanvasInterface)
      (self.jTabbedPane_pMyFrame:setSelectedComponent newCanvasInterface)
      (var animationThread ((. (require "java.lang.Thread") "new") newCanvasInterface))
      (animationThread:start)
      (self:updateSelectedWorkArea)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LOGGING.contains LOGGING.GRAPHICSCREATION)
            (do
              (self.guiLog_pMyFrame:put self.commonStrings_pMyFrame.EXCEPTION self "addNewCanvas" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload MyFrame "add" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WorkAreaJPanelInterface")))) "ClassOrInterfaceType:WorkAreaJPanelInterface"))
(fn MyFrame.keyPressed [self keyEvent]
  (: (self:getSelectedWorkArea) "keyPressed" keyEvent)
  (values))
(do
  (java_overload MyFrame "keyPressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn MyFrame.keyReleased [self keyEvent] nil)
(do
  (java_overload MyFrame "keyReleased" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn MyFrame.keyTyped [self keyEvent] nil)
(do
  (java_overload MyFrame "keyTyped" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn MyFrame.main [args]
  (var (try_ok try_error try_value) (pcall (fn []
      (AngleFactory.getInstance)
      (: (SmallIntegerSingletonFactory.getInstance) "init")
      (: (MyFrame.new) "show")
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var logUtil (LogUtil.getInstance))
          (logUtil:put (. (CommonStrings.getInstance) "EXCEPTION") nil "main" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(set MyFrame.MAXWORKAREAS 10)
(set MyFrame.numberOfWorkAreas 0)
(set MyFrame.PATH "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication")
(set MyFrame.SAVE_PATH (.. ((. (require "allbinary_java") "to_string") MyFrame.PATH) "/save"))
(set MyFrame.TEMPLATE_EXPORT_PATH (.. ((. (require "allbinary_java") "to_string") MyFrame.PATH) "/templates/export"))
(set MyFrame.statusJLabel nil)
MyFrame

