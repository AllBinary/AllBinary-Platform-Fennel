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
;; package org.allbinary.image.gui
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageToolJFrame {})
(tset package.loaded "org.allbinary.image.gui.ImageToolJFrame" ImageToolJFrame)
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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var File (java_lazy "java.io.File"))
(var Arrays (java_lazy "java.util.Arrays"))
(var Comparator (java_lazy "java.util.Comparator"))
(var ImageIO (java_lazy "javax.imageio.ImageIO"))
(var FileJDialog (java_lazy "org.allbinary.gui.dialog.FileJDialog"))
(var FileJDialogListenerInterface (java_lazy "org.allbinary.gui.dialog.FileJDialogListenerInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageProcessorInputCompositeInterface (java_lazy "org.allbinary.media.image.ImageProcessorInputCompositeInterface"))
(var ColorRange (java_lazy "org.allbinary.media.image.analysis.ColorRange"))
(var ColorRangeInterface (java_lazy "org.allbinary.media.image.analysis.ColorRangeInterface"))
(var ImageAnalysis (java_lazy "org.allbinary.media.image.analysis.ImageAnalysis"))
(var ImageAnalysisResults (java_lazy "org.allbinary.media.image.analysis.ImageAnalysisResults"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JFrame (java_lazy "javax.swing.JFrame"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JMenu (java_lazy "javax.swing.JMenu"))
(var JMenuBar (java_lazy "javax.swing.JMenuBar"))
(var JMenuItem (java_lazy "javax.swing.JMenuItem"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var WindowConstants (java_lazy "javax.swing.WindowConstants"))
(var GroupLayout (java_lazy "org.jdesktop.layout.GroupLayout"))
(var LayoutStyle (java_lazy "org.jdesktop.layout.LayoutStyle"))
(var CanvasImageJPanel (java_lazy "org.allbinary.image.gui.CanvasImageJPanel"))
(var CreateIconImagesJPanel (java_lazy "org.allbinary.image.gui.CreateIconImagesJPanel"))
(var ImageAnalysisResultsJPanel (java_lazy "org.allbinary.image.gui.ImageAnalysisResultsJPanel"))
(var ImageUnifierJPanel (java_lazy "org.allbinary.image.gui.ImageUnifierJPanel"))
(var MirrorImageJPanel (java_lazy "org.allbinary.image.gui.MirrorImageJPanel"))
(var MirrorSpriteImageJPanel (java_lazy "org.allbinary.image.gui.MirrorSpriteImageJPanel"))
(var ResizeImageJPanel (java_lazy "org.allbinary.image.gui.ResizeImageJPanel"))
(var RotationImageJPanel (java_lazy "org.allbinary.image.gui.RotationImageJPanel"))
(var RotationSpriteImageJPanel (java_lazy "org.allbinary.image.gui.RotationSpriteImageJPanel"))
(var SpriteSplitterImageJPanel (java_lazy "org.allbinary.image.gui.SpriteSplitterImageJPanel"))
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
        (var jf_ret_24 false)
        (var jf_val_24 nil)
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
                (var jf_brk_25 false)
                (while (and (not (or jf_brk_25 jf_ret_24)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_24 true) (set jf_val_24 false)))
                      (when (not jf_ret_24)
                        (set jf_brk_25 true))))
                  (when (not (or jf_brk_25 jf_ret_24))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_24 jf_val_24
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
(set ImageToolJFrame.__index ImageToolJFrame)
(set ImageToolJFrame.className "ImageToolJFrame")
(set ImageToolJFrame.javaClassName "org.allbinary.image.gui.ImageToolJFrame")
(setmetatable ImageToolJFrame {"__index" JFrame})
(set ImageToolJFrame.java_implements " FileJDialogListenerInterface ")
(do
  (set ImageToolJFrame.java_interfaces (fn []
      [FileJDialogListenerInterface])))
(fn ImageToolJFrame._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pImageToolJFrame (CommonStrings.getInstance))
  (if (= self.fileJDialog_pImageToolJFrame nil)
    (do
      (set self.fileJDialog_pImageToolJFrame nil)))
  (if (= self.imageProcessorInput_pImageToolJFrame nil)
    (do
      (set self.imageProcessorInput_pImageToolJFrame nil)))
  (if (= self.analysisActionJDialog_pImageToolJFrame nil)
    (do
      (set self.analysisActionJDialog_pImageToolJFrame nil)))
  (if (= self.analyzeJMenuItem_pImageToolJFrame nil)
    (do
      (set self.analyzeJMenuItem_pImageToolJFrame nil)))
  (if (= self.blueJLabel_pImageToolJFrame nil)
    (do
      (set self.blueJLabel_pImageToolJFrame nil)))
  (if (= self.colorRangeJLabel_pImageToolJFrame nil)
    (do
      (set self.colorRangeJLabel_pImageToolJFrame nil)))
  (if (= self.createStripImageJMenuItem_pImageToolJFrame nil)
    (do
      (set self.createStripImageJMenuItem_pImageToolJFrame nil)))
  (if (= self.fileJMenu_pImageToolJFrame nil)
    (do
      (set self.fileJMenu_pImageToolJFrame nil)))
  (if (= self.generateSpriteSplitterMenuItem_pImageToolJFrame nil)
    (do
      (set self.generateSpriteSplitterMenuItem_pImageToolJFrame nil)))
  (if (= self.generateRotationMenuItem_pImageToolJFrame nil)
    (do
      (set self.generateRotationMenuItem_pImageToolJFrame nil)))
  (if (= self.generateMirrorSpriteMenuItem_pImageToolJFrame nil)
    (do
      (set self.generateMirrorSpriteMenuItem_pImageToolJFrame nil)))
  (if (= self.generateRotationSpriteJMenuItem_pImageToolJFrame nil)
    (do
      (set self.generateRotationSpriteJMenuItem_pImageToolJFrame nil)))
  (if (= self.greenJLabel_pImageToolJFrame nil)
    (do
      (set self.greenJLabel_pImageToolJFrame nil)))
  (if (= self.jPanel1_pImageToolJFrame nil)
    (do
      (set self.jPanel1_pImageToolJFrame nil)))
  (if (= self.mainJMenuBar_pImageToolJFrame nil)
    (do
      (set self.mainJMenuBar_pImageToolJFrame nil)))
  (if (= self.maxBlueJTextField_pImageToolJFrame nil)
    (do
      (set self.maxBlueJTextField_pImageToolJFrame nil)))
  (if (= self.maxGreenJTextField_pImageToolJFrame nil)
    (do
      (set self.maxGreenJTextField_pImageToolJFrame nil)))
  (if (= self.maxJLabel_pImageToolJFrame nil)
    (do
      (set self.maxJLabel_pImageToolJFrame nil)))
  (if (= self.maxRedJTextField_pImageToolJFrame nil)
    (do
      (set self.maxRedJTextField_pImageToolJFrame nil)))
  (if (= self.minBlueJTextField_pImageToolJFrame nil)
    (do
      (set self.minBlueJTextField_pImageToolJFrame nil)))
  (if (= self.minGreenJTextField_pImageToolJFrame nil)
    (do
      (set self.minGreenJTextField_pImageToolJFrame nil)))
  (if (= self.minJLabel_pImageToolJFrame nil)
    (do
      (set self.minJLabel_pImageToolJFrame nil)))
  (if (= self.minRedJTextField_pImageToolJFrame nil)
    (do
      (set self.minRedJTextField_pImageToolJFrame nil)))
  (if (= self.mirrorJMenuItem_pImageToolJFrame nil)
    (do
      (set self.mirrorJMenuItem_pImageToolJFrame nil)))
  (if (= self.okJButton_pImageToolJFrame nil)
    (do
      (set self.okJButton_pImageToolJFrame nil)))
  (if (= self.openImageJMenuItem_pImageToolJFrame nil)
    (do
      (set self.openImageJMenuItem_pImageToolJFrame nil)))
  (if (= self.processingJMenu_pImageToolJFrame nil)
    (do
      (set self.processingJMenu_pImageToolJFrame nil)))
  (if (= self.redJLabel_pImageToolJFrame nil)
    (do
      (set self.redJLabel_pImageToolJFrame nil)))
  (if (= self.scaleImagesJMenuItem_pImageToolJFrame nil)
    (do
      (set self.scaleImagesJMenuItem_pImageToolJFrame nil)))
  (if (= self.canvasImagesJMenuItem_pImageToolJFrame nil)
    (do
      (set self.canvasImagesJMenuItem_pImageToolJFrame nil)))
  (if (= self.createIconImagesJMenuItem_pImageToolJFrame nil)
    (do
      (set self.createIconImagesJMenuItem_pImageToolJFrame nil)))
  (if (= self.titleJLabel_pImageToolJFrame nil)
    (do
      (set self.titleJLabel_pImageToolJFrame nil))))
(fn ImageToolJFrame._jinit [self]
  (java_super_init JFrame self)
  (ImageToolJFrame._init_fields self)
  (self:initComponents)
  (var commonPhoneStrings (CommonPhoneStrings.getInstance))
  (self:setSize 640 480)
  (: (self:getMaxRedJTextField) "setText" "255")
  (: (self:getMaxGreenJTextField) "setText" "255")
  (: (self:getMaxBlueJTextField) "setText" "255")
  (: (self:getMinRedJTextField) "setText" commonPhoneStrings.ZERO)
  (: (self:getMinGreenJTextField) "setText" commonPhoneStrings.ZERO)
  (: (self:getMinBlueJTextField) "setText" commonPhoneStrings.ZERO)
  (set self.fileJDialog_pImageToolJFrame (FileJDialog.new))
  (self.fileJDialog_pImageToolJFrame:addFinishedListener self)
  self)
(fn ImageToolJFrame.new [...]
  (var self (setmetatable {} ImageToolJFrame))
  (ImageToolJFrame._jinit self ...)
  self)
(fn ImageToolJFrame.initComponents [self]
  (set self.analysisActionJDialog_pImageToolJFrame (JDialog.new))
  (set self.titleJLabel_pImageToolJFrame (JLabel.new))
  (set self.colorRangeJLabel_pImageToolJFrame (JLabel.new))
  (set self.redJLabel_pImageToolJFrame (JLabel.new))
  (set self.minJLabel_pImageToolJFrame (JLabel.new))
  (set self.maxJLabel_pImageToolJFrame (JLabel.new))
  (set self.greenJLabel_pImageToolJFrame (JLabel.new))
  (set self.blueJLabel_pImageToolJFrame (JLabel.new))
  (set self.minRedJTextField_pImageToolJFrame (JTextField.new))
  (set self.maxRedJTextField_pImageToolJFrame (JTextField.new))
  (set self.maxGreenJTextField_pImageToolJFrame (JTextField.new))
  (set self.minBlueJTextField_pImageToolJFrame (JTextField.new))
  (set self.maxBlueJTextField_pImageToolJFrame (JTextField.new))
  (set self.okJButton_pImageToolJFrame (JButton.new))
  (set self.minGreenJTextField_pImageToolJFrame (JTextField.new))
  (set self.jPanel1_pImageToolJFrame (JPanel.new))
  (set self.mainJMenuBar_pImageToolJFrame (JMenuBar.new))
  (set self.fileJMenu_pImageToolJFrame (JMenu.new))
  (set self.openImageJMenuItem_pImageToolJFrame (JMenuItem.new))
  (set self.processingJMenu_pImageToolJFrame (JMenu.new))
  (set self.analyzeJMenuItem_pImageToolJFrame (JMenuItem.new))
  (set self.generateSpriteSplitterMenuItem_pImageToolJFrame (JMenuItem.new))
  (set self.generateRotationMenuItem_pImageToolJFrame (JMenuItem.new))
  (set self.generateMirrorSpriteMenuItem_pImageToolJFrame (JMenuItem.new))
  (set self.generateRotationSpriteJMenuItem_pImageToolJFrame (JMenuItem.new))
  (set self.createStripImageJMenuItem_pImageToolJFrame (JMenuItem.new))
  (set self.mirrorJMenuItem_pImageToolJFrame (JMenuItem.new))
  (set self.scaleImagesJMenuItem_pImageToolJFrame (JMenuItem.new))
  (set self.canvasImagesJMenuItem_pImageToolJFrame (JMenuItem.new))
  (set self.createIconImagesJMenuItem_pImageToolJFrame (JMenuItem.new))
  (self.analysisActionJDialog_pImageToolJFrame:setMinimumSize (Dimension.new 350 250))
  (self.titleJLabel_pImageToolJFrame:setText "              Color At Action Options            ")
  (self.colorRangeJLabel_pImageToolJFrame:setText "Color Range")
  (self.redJLabel_pImageToolJFrame:setText "Red:")
  (self.minJLabel_pImageToolJFrame:setText "Minimum")
  (self.maxJLabel_pImageToolJFrame:setText "Maximum")
  (self.greenJLabel_pImageToolJFrame:setText "Green:")
  (self.blueJLabel_pImageToolJFrame:setText "Blue:")
  (self.okJButton_pImageToolJFrame:setText "OK")
  (self.okJButton_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okJButtonActionPerformed self) java_outer_self) "okJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var analysisActionJDialogLayout (GroupLayout.new (self.analysisActionJDialog_pImageToolJFrame:getContentPane)))
  (: (self.analysisActionJDialog_pImageToolJFrame:getContentPane) "setLayout" analysisActionJDialogLayout)
  (analysisActionJDialogLayout:setHorizontalGroup (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.LEADING) "add" (: (: (analysisActionJDialogLayout:createSequentialGroup) "addContainerGap") "add" (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.LEADING) "add" (: (: (: (: (: (: (analysisActionJDialogLayout:createSequentialGroup) "add" (: (: (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.LEADING) "add" self.blueJLabel_pImageToolJFrame) "add" self.greenJLabel_pImageToolJFrame) "add" self.redJLabel_pImageToolJFrame) "add" self.colorRangeJLabel_pImageToolJFrame)) "add" 29 29 29) "add" (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.LEADING) "add" GroupLayout.TRAILING self.minJLabel_pImageToolJFrame GroupLayout.DEFAULT_SIZE 58 (. (require "java.lang.Short") "MAX_VALUE")) "add" (: (: (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.TRAILING false) "add" GroupLayout.LEADING self.minBlueJTextField_pImageToolJFrame) "add" GroupLayout.LEADING self.minGreenJTextField_pImageToolJFrame) "add" GroupLayout.LEADING self.minRedJTextField_pImageToolJFrame GroupLayout.DEFAULT_SIZE 42 (. (require "java.lang.Short") "MAX_VALUE")) "add" GroupLayout.LEADING self.okJButton_pImageToolJFrame))) "addPreferredGap" LayoutStyle.RELATED) "add" (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.TRAILING) "add" GroupLayout.LEADING (: (: (analysisActionJDialogLayout:createSequentialGroup) "add" (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.TRAILING false) "add" GroupLayout.LEADING self.maxRedJTextField_pImageToolJFrame) "add" GroupLayout.LEADING (: (: (analysisActionJDialogLayout:createSequentialGroup) "add" 1 1 1) "add" (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.LEADING) "add" self.maxBlueJTextField_pImageToolJFrame) "add" self.maxGreenJTextField_pImageToolJFrame GroupLayout.PREFERRED_SIZE 43 GroupLayout.PREFERRED_SIZE)))) "addPreferredGap" LayoutStyle.RELATED 17 (. (require "java.lang.Short") "MAX_VALUE"))) "add" GroupLayout.LEADING self.maxJLabel_pImageToolJFrame GroupLayout.DEFAULT_SIZE 61 (. (require "java.lang.Short") "MAX_VALUE"))) "addContainerGap")) "add" GroupLayout.TRAILING (: (: (analysisActionJDialogLayout:createSequentialGroup) "add" self.titleJLabel_pImageToolJFrame) "add" 25 25 25)))))
  (analysisActionJDialogLayout:setVerticalGroup (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.LEADING) "add" (: (: (: (: (: (: (: (: (: (: (: (: (analysisActionJDialogLayout:createSequentialGroup) "add" self.titleJLabel_pImageToolJFrame) "addPreferredGap" LayoutStyle.RELATED) "add" (: (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.BASELINE) "add" self.minJLabel_pImageToolJFrame) "add" self.colorRangeJLabel_pImageToolJFrame) "add" self.maxJLabel_pImageToolJFrame)) "addPreferredGap" LayoutStyle.RELATED) "add" (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.TRAILING) "add" self.redJLabel_pImageToolJFrame) "add" (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.BASELINE) "add" self.minRedJTextField_pImageToolJFrame GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "add" self.maxRedJTextField_pImageToolJFrame GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) "addPreferredGap" LayoutStyle.RELATED) "add" (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.TRAILING) "add" self.greenJLabel_pImageToolJFrame) "add" (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.BASELINE) "add" self.minGreenJTextField_pImageToolJFrame GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "add" self.maxGreenJTextField_pImageToolJFrame GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) "addPreferredGap" LayoutStyle.RELATED) "add" (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.TRAILING) "add" self.blueJLabel_pImageToolJFrame) "add" (: (: (analysisActionJDialogLayout:createParallelGroup GroupLayout.BASELINE) "add" self.minBlueJTextField_pImageToolJFrame GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "add" self.maxBlueJTextField_pImageToolJFrame GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) "add" 16 16 16) "add" self.okJButton_pImageToolJFrame) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (self:setDefaultCloseOperation WindowConstants.EXIT_ON_CLOSE)
  (: (self:getContentPane) "setLayout" (GridLayout.new 1 0))
  (self.jPanel1_pImageToolJFrame:setLayout (GridLayout.new 1 0))
  (: (self:getContentPane) "add" self.jPanel1_pImageToolJFrame)
  (self.fileJMenu_pImageToolJFrame:setText "File")
  (self.fileJMenu_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.fileJMenuActionPerformed self) java_outer_self) "fileJMenuActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.openImageJMenuItem_pImageToolJFrame:setText "Open")
  (self.openImageJMenuItem_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.openImageJMenuItemActionPerformed self) java_outer_self) "openImageJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.fileJMenu_pImageToolJFrame:add self.openImageJMenuItem_pImageToolJFrame)
  (self.mainJMenuBar_pImageToolJFrame:add self.fileJMenu_pImageToolJFrame)
  (self.processingJMenu_pImageToolJFrame:setText "Processing")
  (self.processingJMenu_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.processingJMenuActionPerformed self) java_outer_self) "processingJMenuActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.analyzeJMenuItem_pImageToolJFrame:setText "Image Analyze")
  (self.analyzeJMenuItem_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.analyzeJMenuItemActionPerformed self) java_outer_self) "analyzeJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pImageToolJFrame:add self.analyzeJMenuItem_pImageToolJFrame)
  (self.generateMirrorSpriteMenuItem_pImageToolJFrame:setText "Mirror Sprite Generator")
  (self.generateMirrorSpriteMenuItem_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateMirrorSpriteMenuItemActionPerformed self) java_outer_self) "generateMirrorSpriteMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pImageToolJFrame:add self.generateMirrorSpriteMenuItem_pImageToolJFrame)
  (self.generateRotationSpriteJMenuItem_pImageToolJFrame:setText "Rotation Sprite Generator")
  (self.generateRotationSpriteJMenuItem_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateRotationSpriteJMenuItemActionPerformed self) java_outer_self) "generateRotationSpriteJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pImageToolJFrame:add self.generateRotationSpriteJMenuItem_pImageToolJFrame)
  (self.generateSpriteSplitterMenuItem_pImageToolJFrame:setText "Sprite Splitter Generator")
  (self.generateSpriteSplitterMenuItem_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateSpriteSplitterMenuItemActionPerformed self) java_outer_self) "generateSpriteSplitterMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pImageToolJFrame:add self.generateSpriteSplitterMenuItem_pImageToolJFrame)
  (self.generateRotationMenuItem_pImageToolJFrame:setText "Rotate Image Generator")
  (self.generateRotationMenuItem_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateRotationMenuItemActionPerformed self) java_outer_self) "generateRotationMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pImageToolJFrame:add self.generateRotationMenuItem_pImageToolJFrame)
  (self.createStripImageJMenuItem_pImageToolJFrame:setText "Multi Image Unifier")
  (self.createStripImageJMenuItem_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.createStripImageJMenuItemActionPerformed self) java_outer_self) "createStripImageJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pImageToolJFrame:add self.createStripImageJMenuItem_pImageToolJFrame)
  (self.mirrorJMenuItem_pImageToolJFrame:setText "Mirror Image(s)")
  (self.mirrorJMenuItem_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.mirrorJMenuItemActionPerformed self) java_outer_self) "mirrorJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pImageToolJFrame:add self.mirrorJMenuItem_pImageToolJFrame)
  (self.scaleImagesJMenuItem_pImageToolJFrame:setText "Scale Image(s)")
  (self.scaleImagesJMenuItem_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.scaleImagesJMenuItemActionPerformed self) java_outer_self) "scaleImagesJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pImageToolJFrame:add self.scaleImagesJMenuItem_pImageToolJFrame)
  (self.canvasImagesJMenuItem_pImageToolJFrame:setText "Canvas Image(s)")
  (self.canvasImagesJMenuItem_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.canvasImagesJMenuItemActionPerformed self) java_outer_self) "canvasImagesJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pImageToolJFrame:add self.canvasImagesJMenuItem_pImageToolJFrame)
  (self.createIconImagesJMenuItem_pImageToolJFrame:setText "Create Icon Image(s)")
  (self.createIconImagesJMenuItem_pImageToolJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.createIconsJMenuItemActionPerformed self) java_outer_self) "createIconsJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pImageToolJFrame:add self.createIconImagesJMenuItem_pImageToolJFrame)
  (self.mainJMenuBar_pImageToolJFrame:add self.processingJMenu_pImageToolJFrame)
  (self:setJMenuBar self.mainJMenuBar_pImageToolJFrame)
  (self:pack)
  (values))
(java_overload ImageToolJFrame "initComponents" 0 nil "")
(fn ImageToolJFrame.createStripImageJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var imageUnifierJPanel (ImageUnifierJPanel.new self.imageProcessorInput_pImageToolJFrame))
      (self.jPanel1_pImageToolJFrame:removeAll)
      (self.jPanel1_pImageToolJFrame:add imageUnifierJPanel)
      (self.jPanel1_pImageToolJFrame:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface imageUnifierJPanel))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "createStripImageJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "createStripImageJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.okJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "okJButtonActionPerformed")
      (var imageAnalysisResultsArray (: (ImageAnalysis.getInstance) "process" (self.imageProcessorInput_pImageToolJFrame:getBufferedImageArray) (self:getColorRangeInterface)))
      (self.jPanel1_pImageToolJFrame:removeAll)
      (self.jPanel1_pImageToolJFrame:add (ImageAnalysisResultsJPanel.new imageAnalysisResultsArray))
      (self.jPanel1_pImageToolJFrame:updateUI)
      (self.analysisActionJDialog_pImageToolJFrame:setVisible false)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface nil))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "okJButtonActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.processingJMenuActionPerformed [self evt] nil)
(do
  (java_overload ImageToolJFrame "processingJMenuActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.openImageJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "openImageJMenuItemActionPerformed")
      (self.fileJDialog_pImageToolJFrame:setVisible true)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "openImageJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "openImageJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.onFiles [self files]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (.. "Reading " (.. ((. (require "allbinary_java") "to_string") (or files.n (length files))) " files.")) self "onFiles")
      (Arrays.sort files ((fn []
      (var o (or (and Comparator.new (Comparator.new)) (setmetatable {} {"__index" Comparator})))
      (fn o.compare [self file1 file2]
        (var fileNameIndexValue1 (self:extractIndexNumberIfAnyFromFileName (file1:getName)))
        (var fileNameIndexValue2 (self:extractIndexNumberIfAnyFromFileName (file2:getName)))
        (- (band (+ (- fileNameIndexValue1 fileNameIndexValue2) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (java_overload o "compare" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "File"))) (or (= java_a2 nil) (java_is java_a2 "File")))) "ClassOrInterfaceType:File,ClassOrInterfaceType:File")
      (fn o.extractIndexNumberIfAnyFromFileName [self name]
        (var i 0)
        (var (try_ok try_error try_value) (pcall (fn []
      (var start (- (band (+ (+ (name:lastIndexOf "_") 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (var end_ (name:lastIndexOf "."))
      (var number (string.sub name (+ start 1) end_))
      (set i ((. (require "java.lang.Integer") "parseInt") number)))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (set i 0)))))
        (if (not try_ok)
          (do
            (error try_error 0)))
        i)
      (java_overload o "extractIndexNumberIfAnyFromFileName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String")
      o)))
      (var bufferedImageArray (java_new_array nil (or files.n (length files))))
      (for [index 0 (- (or files.n (length files)) 1)]
        (tset bufferedImageArray (+ index 1) (ImageIO.read (. files (+ index 1))))
        (if (rawequal (. bufferedImageArray (+ index 1)) nil)
          (do
            (error ((. (require "java.lang.Exception") "new") (.. "Unable to read file: " ((. (require "allbinary_java") "to_string") (: (. files (+ index 1)) "getPath")))) 0))))
      (set self.imageProcessorInput_pImageToolJFrame (ImageProcessorInput.new files bufferedImageArray))
      (self.fileJDialog_pImageToolJFrame:setVisible false)
      (if (not (rawequal ImageToolJFrame.imageProcessorInputCompositeInterface nil))
        (do
          (ImageToolJFrame.imageProcessorInputCompositeInterface:setImageProcessorInput self.imageProcessorInput_pImageToolJFrame))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "onFiles" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "onFiles" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))) "ArrayType:[ClassOrInterfaceType:File"))
(fn ImageToolJFrame.fileJMenuActionPerformed [self evt] nil)
(do
  (java_overload ImageToolJFrame "fileJMenuActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.analyzeJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "analyzeJMenuItemActionPerformed")
      (self.analysisActionJDialog_pImageToolJFrame:setVisible true)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "analyzeJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "analyzeJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.generateRotationSpriteJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "generateRotationSpriteJMenuItemActionPerformed")
      (var spriteImageJPanel (RotationSpriteImageJPanel.new self.imageProcessorInput_pImageToolJFrame))
      (self.jPanel1_pImageToolJFrame:removeAll)
      (self.jPanel1_pImageToolJFrame:add spriteImageJPanel)
      (self.jPanel1_pImageToolJFrame:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface spriteImageJPanel))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "generateRotationSpriteJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "generateRotationSpriteJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.generateSpriteSplitterMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "generateRotationSpriteJMenuItemActionPerformed")
      (var imageJPanel (SpriteSplitterImageJPanel.new self.imageProcessorInput_pImageToolJFrame))
      (self.jPanel1_pImageToolJFrame:removeAll)
      (self.jPanel1_pImageToolJFrame:add imageJPanel)
      (self.jPanel1_pImageToolJFrame:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface imageJPanel))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "generateRotationMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "generateSpriteSplitterMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.generateRotationMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "generateRotationSpriteJMenuItemActionPerformed")
      (var rotationImageJPanel (RotationImageJPanel.new self.imageProcessorInput_pImageToolJFrame))
      (self.jPanel1_pImageToolJFrame:removeAll)
      (self.jPanel1_pImageToolJFrame:add rotationImageJPanel)
      (self.jPanel1_pImageToolJFrame:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface rotationImageJPanel))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "generateRotationMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "generateRotationMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.scaleImagesJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings_pImageToolJFrame.START self "scaleImagesJMenuItemActionPerformed")
      (var resizeImageJPanel (ResizeImageJPanel.new self.imageProcessorInput_pImageToolJFrame))
      (self.jPanel1_pImageToolJFrame:removeAll)
      (self.jPanel1_pImageToolJFrame:add resizeImageJPanel)
      (self.jPanel1_pImageToolJFrame:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface resizeImageJPanel))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "scaleImagesJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "scaleImagesJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.createIconsJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings_pImageToolJFrame.START self "createIconsJMenuItemActionPerformed")
      (var createIconImagesJPanel (CreateIconImagesJPanel.new self.imageProcessorInput_pImageToolJFrame))
      (self.jPanel1_pImageToolJFrame:removeAll)
      (self.jPanel1_pImageToolJFrame:add createIconImagesJPanel)
      (self.jPanel1_pImageToolJFrame:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface createIconImagesJPanel))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "scaleImagesJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "createIconsJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.canvasImagesJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings_pImageToolJFrame.START self "canvasImagesJMenuItemActionPerformed")
      (var resizeImageJPanel (CanvasImageJPanel.new self.imageProcessorInput_pImageToolJFrame))
      (self.jPanel1_pImageToolJFrame:removeAll)
      (self.jPanel1_pImageToolJFrame:add resizeImageJPanel)
      (self.jPanel1_pImageToolJFrame:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface resizeImageJPanel))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "scaleImagesJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "canvasImagesJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.generateMirrorSpriteMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "generateMirrorSpriteJMenuItemActionPerformed")
      (var spriteImageJPanel (MirrorSpriteImageJPanel.new self.imageProcessorInput_pImageToolJFrame))
      (self.jPanel1_pImageToolJFrame:removeAll)
      (self.jPanel1_pImageToolJFrame:add spriteImageJPanel)
      (self.jPanel1_pImageToolJFrame:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface spriteImageJPanel))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "generateMirrorSpriteJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "generateMirrorSpriteMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.mirrorJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "generateMirrorJMenuItemActionPerformed")
      (var mirrorImageJPanel (MirrorImageJPanel.new self.imageProcessorInput_pImageToolJFrame))
      (self.jPanel1_pImageToolJFrame:removeAll)
      (self.jPanel1_pImageToolJFrame:add mirrorImageJPanel)
      (self.jPanel1_pImageToolJFrame:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface mirrorImageJPanel))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageToolJFrame.EXCEPTION self "generateMirrorJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageToolJFrame "mirrorJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageToolJFrame.getColorRangeInterface [self]
  (var colorRangeInterface (ColorRange.new))
  (colorRangeInterface:setMinRed ((. (require "allbinary_java") "number_value") (: (self:getMinRedJTextField) "getText") "intValue"))
  (colorRangeInterface:setMaxRed ((. (require "allbinary_java") "number_value") (: (self:getMaxRedJTextField) "getText") "intValue"))
  (colorRangeInterface:setMinGreen ((. (require "allbinary_java") "number_value") (: (self:getMinGreenJTextField) "getText") "intValue"))
  (colorRangeInterface:setMaxGreen ((. (require "allbinary_java") "number_value") (: (self:getMaxGreenJTextField) "getText") "intValue"))
  (colorRangeInterface:setMinBlue ((. (require "allbinary_java") "number_value") (: (self:getMinBlueJTextField) "getText") "intValue"))
  (colorRangeInterface:setMaxBlue ((. (require "allbinary_java") "number_value") (: (self:getMaxBlueJTextField) "getText") "intValue"))
  colorRangeInterface)
(java_overload ImageToolJFrame "getColorRangeInterface" 0 nil "")
(fn ImageToolJFrame.getMaxBlueJTextField [self]
  self.maxBlueJTextField_pImageToolJFrame)
(java_overload ImageToolJFrame "getMaxBlueJTextField" 0 nil "")
(fn ImageToolJFrame.setMaxBlueJTextField [self maxBlueJTextField]
  (set self.maxBlueJTextField_pImageToolJFrame self.maxBlueJTextField_pImageToolJFrame))
(do
  (java_overload ImageToolJFrame "setMaxBlueJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ImageToolJFrame.getMaxGreenJTextField [self]
  self.maxGreenJTextField_pImageToolJFrame)
(java_overload ImageToolJFrame "getMaxGreenJTextField" 0 nil "")
(fn ImageToolJFrame.setMaxGreenJTextField [self maxGreenJTextField]
  (set self.maxGreenJTextField_pImageToolJFrame self.maxGreenJTextField_pImageToolJFrame))
(do
  (java_overload ImageToolJFrame "setMaxGreenJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ImageToolJFrame.getMaxRedJTextField [self]
  self.maxRedJTextField_pImageToolJFrame)
(java_overload ImageToolJFrame "getMaxRedJTextField" 0 nil "")
(fn ImageToolJFrame.setMaxRedJTextField [self maxRedJTextField]
  (set self.maxRedJTextField_pImageToolJFrame self.maxRedJTextField_pImageToolJFrame))
(do
  (java_overload ImageToolJFrame "setMaxRedJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ImageToolJFrame.getMinBlueJTextField [self]
  self.minBlueJTextField_pImageToolJFrame)
(java_overload ImageToolJFrame "getMinBlueJTextField" 0 nil "")
(fn ImageToolJFrame.setMinBlueJTextField [self minBlueJTextField]
  (set self.minBlueJTextField_pImageToolJFrame self.minBlueJTextField_pImageToolJFrame))
(do
  (java_overload ImageToolJFrame "setMinBlueJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ImageToolJFrame.getMinGreenJTextField [self]
  self.minGreenJTextField_pImageToolJFrame)
(java_overload ImageToolJFrame "getMinGreenJTextField" 0 nil "")
(fn ImageToolJFrame.setMinGreenJTextField [self minGreenJTextField]
  (set self.minGreenJTextField_pImageToolJFrame self.minGreenJTextField_pImageToolJFrame))
(do
  (java_overload ImageToolJFrame "setMinGreenJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(fn ImageToolJFrame.getMinRedJTextField [self]
  self.minRedJTextField_pImageToolJFrame)
(java_overload ImageToolJFrame "getMinRedJTextField" 0 nil "")
(fn ImageToolJFrame.setMinRedJTextField [self minRedJTextField]
  (set self.minRedJTextField_pImageToolJFrame self.minRedJTextField_pImageToolJFrame))
(do
  (java_overload ImageToolJFrame "setMinRedJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField")))) "ClassOrInterfaceType:JTextField"))
(set ImageToolJFrame.imageProcessorInputCompositeInterface nil)
ImageToolJFrame

