# macos/Runner/Base.lproj/MainMenu.xib

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner/Base.lproj/MainMenu.xib)

343 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | <?xml version="1.0" encoding="UTF-8"?>
     | // Provides XML/HTML document metadata, a comment marker or a declaration. Keep required header syntax intact.
   2 | <document type="com.apple.InterfaceBuilder3.Cocoa.XIB" version="3.0" toolsVersion="14490.70" targetRuntime="MacOSX.Cocoa" propertyAccessControl="none" useAutolayout="YES" customObjectInstantitationMethod="direct">
     | // Defines the document element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   3 |     <dependencies>
     | // Defines the dependencies element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   4 |         <deployment identifier="macosx"/>
     | // Defines the deployment element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   5 |         <plugIn identifier="com.apple.InterfaceBuilder.CocoaPlugin" version="14490.70"/>
     | // Defines the plugIn element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   6 |         <capability name="documents saved in the Xcode 8 format" minToolsVersion="8.0"/>
     | // Defines the capability element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   7 |     </dependencies>
     | // Closes the dependencies element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   8 |     <objects>
     | // Defines the objects element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   9 |         <customObject id="-2" userLabel="File's Owner" customClass="NSApplication">
     | // Defines the customObject element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  10 |             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  11 |                 <outlet property="delegate" destination="Voe-Tx-rLC" id="GzC-gU-4Uq"/>
     | // Defines the outlet element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  12 |             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  13 |         </customObject>
     | // Closes the customObject element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  14 |         <customObject id="-1" userLabel="First Responder" customClass="FirstResponder"/>
     | // Defines the customObject element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  15 |         <customObject id="-3" userLabel="Application" customClass="NSObject"/>
     | // Defines the customObject element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  16 |         <customObject id="Voe-Tx-rLC" customClass="AppDelegate" customModule="Runner" customModuleProvider="target">
     | // Defines the customObject element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  17 |             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  18 |                 <outlet property="applicationMenu" destination="uQy-DD-JDr" id="XBo-yE-nKs"/>
     | // Defines the outlet element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  19 |                 <outlet property="mainFlutterWindow" destination="QvC-M9-y7g" id="gIp-Ho-8D9"/>
     | // Defines the outlet element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  20 |             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  21 |         </customObject>
     | // Closes the customObject element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  22 |         <customObject id="YLy-65-1bz" customClass="NSFontManager"/>
     | // Defines the customObject element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  23 |         <menu title="Main Menu" systemMenu="main" id="AYu-sK-qS6">
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  24 |             <items>
     | // Defines the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  25 |                 <menuItem title="APP_NAME" id="1Xt-HY-uBw">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  26 |                     <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  27 |                     <menu key="submenu" title="APP_NAME" systemMenu="apple" id="uQy-DD-JDr">
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  28 |                         <items>
     | // Defines the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  29 |                             <menuItem title="About APP_NAME" id="5kV-Vb-QxS">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  30 |                                 <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  31 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  32 |                                     <action selector="orderFrontStandardAboutPanel:" target="-1" id="Exp-CZ-Vem"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  33 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  34 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  35 |                             <menuItem isSeparatorItem="YES" id="VOq-y0-SEH"/>
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  36 |                             <menuItem title="Preferences…" keyEquivalent="," id="BOF-NM-1cW"/>
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  37 |                             <menuItem isSeparatorItem="YES" id="wFC-TO-SCJ"/>
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  38 |                             <menuItem title="Services" id="NMo-om-nkz">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  39 |                                 <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  40 |                                 <menu key="submenu" title="Services" systemMenu="services" id="hz9-B4-Xy5"/>
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  41 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  42 |                             <menuItem isSeparatorItem="YES" id="4je-JR-u6R"/>
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  43 |                             <menuItem title="Hide APP_NAME" keyEquivalent="h" id="Olw-nP-bQN">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  44 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  45 |                                     <action selector="hide:" target="-1" id="PnN-Uc-m68"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  46 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  47 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  48 |                             <menuItem title="Hide Others" keyEquivalent="h" id="Vdr-fp-XzO">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  49 |                                 <modifierMask key="keyEquivalentModifierMask" option="YES" command="YES"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  50 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  51 |                                     <action selector="hideOtherApplications:" target="-1" id="VT4-aY-XCT"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  52 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  53 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  54 |                             <menuItem title="Show All" id="Kd2-mp-pUS">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  55 |                                 <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  56 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  57 |                                     <action selector="unhideAllApplications:" target="-1" id="Dhg-Le-xox"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  58 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  59 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  60 |                             <menuItem isSeparatorItem="YES" id="kCx-OE-vgT"/>
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  61 |                             <menuItem title="Quit APP_NAME" keyEquivalent="q" id="4sb-4s-VLi">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  62 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  63 |                                     <action selector="terminate:" target="-1" id="Te7-pn-YzF"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  64 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  65 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  66 |                         </items>
     | // Closes the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  67 |                     </menu>
     | // Closes the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  68 |                 </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  69 |                 <menuItem title="Edit" id="5QF-Oa-p0T">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  70 |                     <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  71 |                     <menu key="submenu" title="Edit" id="W48-6f-4Dl">
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  72 |                         <items>
     | // Defines the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  73 |                             <menuItem title="Undo" keyEquivalent="z" id="dRJ-4n-Yzg">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  74 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  75 |                                     <action selector="undo:" target="-1" id="M6e-cu-g7V"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  76 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  77 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  78 |                             <menuItem title="Redo" keyEquivalent="Z" id="6dh-zS-Vam">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  79 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  80 |                                     <action selector="redo:" target="-1" id="oIA-Rs-6OD"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  81 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  82 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  83 |                             <menuItem isSeparatorItem="YES" id="WRV-NI-Exz"/>
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  84 |                             <menuItem title="Cut" keyEquivalent="x" id="uRl-iY-unG">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  85 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  86 |                                     <action selector="cut:" target="-1" id="YJe-68-I9s"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  87 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  88 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  89 |                             <menuItem title="Copy" keyEquivalent="c" id="x3v-GG-iWU">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  90 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  91 |                                     <action selector="copy:" target="-1" id="G1f-GL-Joy"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  92 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  93 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  94 |                             <menuItem title="Paste" keyEquivalent="v" id="gVA-U4-sdL">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  95 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  96 |                                     <action selector="paste:" target="-1" id="UvS-8e-Qdg"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  97 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  98 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  99 |                             <menuItem title="Paste and Match Style" keyEquivalent="V" id="WeT-3V-zwk">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 100 |                                 <modifierMask key="keyEquivalentModifierMask" option="YES" command="YES"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 101 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 102 |                                     <action selector="pasteAsPlainText:" target="-1" id="cEh-KX-wJQ"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 103 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 104 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 105 |                             <menuItem title="Delete" id="pa3-QI-u2k">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 106 |                                 <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 107 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 108 |                                     <action selector="delete:" target="-1" id="0Mk-Ml-PaM"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 109 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 110 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 111 |                             <menuItem title="Select All" keyEquivalent="a" id="Ruw-6m-B2m">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 112 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 113 |                                     <action selector="selectAll:" target="-1" id="VNm-Mi-diN"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 114 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 115 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 116 |                             <menuItem isSeparatorItem="YES" id="uyl-h8-XO2"/>
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 117 |                             <menuItem title="Find" id="4EN-yA-p0u">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 118 |                                 <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 119 |                                 <menu key="submenu" title="Find" id="1b7-l0-nxx">
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 120 |                                     <items>
     | // Defines the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 121 |                                         <menuItem title="Find…" tag="1" keyEquivalent="f" id="Xz5-n4-O0W">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 122 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 123 |                                                 <action selector="performFindPanelAction:" target="-1" id="cD7-Qs-BN4"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 124 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 125 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 126 |                                         <menuItem title="Find and Replace…" tag="12" keyEquivalent="f" id="YEy-JH-Tfz">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 127 |                                             <modifierMask key="keyEquivalentModifierMask" option="YES" command="YES"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 128 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 129 |                                                 <action selector="performFindPanelAction:" target="-1" id="WD3-Gg-5AJ"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 130 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 131 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 132 |                                         <menuItem title="Find Next" tag="2" keyEquivalent="g" id="q09-fT-Sye">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 133 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 134 |                                                 <action selector="performFindPanelAction:" target="-1" id="NDo-RZ-v9R"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 135 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 136 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 137 |                                         <menuItem title="Find Previous" tag="3" keyEquivalent="G" id="OwM-mh-QMV">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 138 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 139 |                                                 <action selector="performFindPanelAction:" target="-1" id="HOh-sY-3ay"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 140 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 141 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 142 |                                         <menuItem title="Use Selection for Find" tag="7" keyEquivalent="e" id="buJ-ug-pKt">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 143 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 144 |                                                 <action selector="performFindPanelAction:" target="-1" id="U76-nv-p5D"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 145 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 146 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 147 |                                         <menuItem title="Jump to Selection" keyEquivalent="j" id="S0p-oC-mLd">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 148 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 149 |                                                 <action selector="centerSelectionInVisibleArea:" target="-1" id="IOG-6D-g5B"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 150 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 151 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 152 |                                     </items>
     | // Closes the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 153 |                                 </menu>
     | // Closes the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 154 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 155 |                             <menuItem title="Spelling and Grammar" id="Dv1-io-Yv7">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 156 |                                 <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 157 |                                 <menu key="submenu" title="Spelling" id="3IN-sU-3Bg">
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 158 |                                     <items>
     | // Defines the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 159 |                                         <menuItem title="Show Spelling and Grammar" keyEquivalent=":" id="HFo-cy-zxI">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 160 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 161 |                                                 <action selector="showGuessPanel:" target="-1" id="vFj-Ks-hy3"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 162 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 163 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 164 |                                         <menuItem title="Check Document Now" keyEquivalent=";" id="hz2-CU-CR7">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 165 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 166 |                                                 <action selector="checkSpelling:" target="-1" id="fz7-VC-reM"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 167 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 168 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 169 |                                         <menuItem isSeparatorItem="YES" id="bNw-od-mp5"/>
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 170 |                                         <menuItem title="Check Spelling While Typing" id="rbD-Rh-wIN">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 171 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 172 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 173 |                                                 <action selector="toggleContinuousSpellChecking:" target="-1" id="7w6-Qz-0kB"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 174 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 175 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 176 |                                         <menuItem title="Check Grammar With Spelling" id="mK6-2p-4JG">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 177 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 178 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 179 |                                                 <action selector="toggleGrammarChecking:" target="-1" id="muD-Qn-j4w"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 180 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 181 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 182 |                                         <menuItem title="Correct Spelling Automatically" id="78Y-hA-62v">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 183 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 184 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 185 |                                                 <action selector="toggleAutomaticSpellingCorrection:" target="-1" id="2lM-Qi-WAP"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 186 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 187 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 188 |                                     </items>
     | // Closes the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 189 |                                 </menu>
     | // Closes the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 190 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 191 |                             <menuItem title="Substitutions" id="9ic-FL-obx">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 192 |                                 <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 193 |                                 <menu key="submenu" title="Substitutions" id="FeM-D8-WVr">
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 194 |                                     <items>
     | // Defines the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 195 |                                         <menuItem title="Show Substitutions" id="z6F-FW-3nz">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 196 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 197 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 198 |                                                 <action selector="orderFrontSubstitutionsPanel:" target="-1" id="oku-mr-iSq"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 199 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 200 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 201 |                                         <menuItem isSeparatorItem="YES" id="gPx-C9-uUO"/>
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 202 |                                         <menuItem title="Smart Copy/Paste" id="9yt-4B-nSM">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 203 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 204 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 205 |                                                 <action selector="toggleSmartInsertDelete:" target="-1" id="3IJ-Se-DZD"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 206 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 207 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 208 |                                         <menuItem title="Smart Quotes" id="hQb-2v-fYv">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 209 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 210 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 211 |                                                 <action selector="toggleAutomaticQuoteSubstitution:" target="-1" id="ptq-xd-QOA"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 212 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 213 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 214 |                                         <menuItem title="Smart Dashes" id="rgM-f4-ycn">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 215 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 216 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 217 |                                                 <action selector="toggleAutomaticDashSubstitution:" target="-1" id="oCt-pO-9gS"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 218 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 219 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 220 |                                         <menuItem title="Smart Links" id="cwL-P1-jid">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 221 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 222 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 223 |                                                 <action selector="toggleAutomaticLinkDetection:" target="-1" id="Gip-E3-Fov"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 224 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 225 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 226 |                                         <menuItem title="Data Detectors" id="tRr-pd-1PS">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 227 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 228 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 229 |                                                 <action selector="toggleAutomaticDataDetection:" target="-1" id="R1I-Nq-Kbl"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 230 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 231 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 232 |                                         <menuItem title="Text Replacement" id="HFQ-gK-NFA">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 233 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 234 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 235 |                                                 <action selector="toggleAutomaticTextReplacement:" target="-1" id="DvP-Fe-Py6"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 236 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 237 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 238 |                                     </items>
     | // Closes the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 239 |                                 </menu>
     | // Closes the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 240 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 241 |                             <menuItem title="Transformations" id="2oI-Rn-ZJC">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 242 |                                 <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 243 |                                 <menu key="submenu" title="Transformations" id="c8a-y6-VQd">
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 244 |                                     <items>
     | // Defines the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 245 |                                         <menuItem title="Make Upper Case" id="vmV-6d-7jI">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 246 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 247 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 248 |                                                 <action selector="uppercaseWord:" target="-1" id="sPh-Tk-edu"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 249 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 250 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 251 |                                         <menuItem title="Make Lower Case" id="d9M-CD-aMd">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 252 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 253 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 254 |                                                 <action selector="lowercaseWord:" target="-1" id="iUZ-b5-hil"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 255 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 256 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 257 |                                         <menuItem title="Capitalize" id="UEZ-Bs-lqG">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 258 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 259 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 260 |                                                 <action selector="capitalizeWord:" target="-1" id="26H-TL-nsh"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 261 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 262 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 263 |                                     </items>
     | // Closes the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 264 |                                 </menu>
     | // Closes the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 265 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 266 |                             <menuItem title="Speech" id="xrE-MZ-jX0">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 267 |                                 <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 268 |                                 <menu key="submenu" title="Speech" id="3rS-ZA-NoH">
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 269 |                                     <items>
     | // Defines the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 270 |                                         <menuItem title="Start Speaking" id="Ynk-f8-cLZ">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 271 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 272 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 273 |                                                 <action selector="startSpeaking:" target="-1" id="654-Ng-kyl"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 274 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 275 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 276 |                                         <menuItem title="Stop Speaking" id="Oyz-dy-DGm">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 277 |                                             <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 278 |                                             <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 279 |                                                 <action selector="stopSpeaking:" target="-1" id="dX8-6p-jy9"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 280 |                                             </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 281 |                                         </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 282 |                                     </items>
     | // Closes the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 283 |                                 </menu>
     | // Closes the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 284 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 285 |                         </items>
     | // Closes the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 286 |                     </menu>
     | // Closes the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 287 |                 </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 288 |                 <menuItem title="View" id="H8h-7b-M4v">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 289 |                     <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 290 |                     <menu key="submenu" title="View" id="HyV-fh-RgO">
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 291 |                         <items>
     | // Defines the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 292 |                             <menuItem title="Enter Full Screen" keyEquivalent="f" id="4J7-dP-txa">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 293 |                                 <modifierMask key="keyEquivalentModifierMask" control="YES" command="YES"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 294 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 295 |                                     <action selector="toggleFullScreen:" target="-1" id="dU3-MA-1Rq"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 296 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 297 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 298 |                         </items>
     | // Closes the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 299 |                     </menu>
     | // Closes the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 300 |                 </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 301 |                 <menuItem title="Window" id="aUF-d1-5bR">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 302 |                     <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 303 |                     <menu key="submenu" title="Window" systemMenu="window" id="Td7-aD-5lo">
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 304 |                         <items>
     | // Defines the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 305 |                             <menuItem title="Minimize" keyEquivalent="m" id="OY7-WF-poV">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 306 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 307 |                                     <action selector="performMiniaturize:" target="-1" id="VwT-WD-YPe"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 308 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 309 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 310 |                             <menuItem title="Zoom" id="R4o-n2-Eq4">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 311 |                                 <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 312 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 313 |                                     <action selector="performZoom:" target="-1" id="DIl-cC-cCs"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 314 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 315 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 316 |                             <menuItem isSeparatorItem="YES" id="eu3-7i-yIM"/>
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 317 |                             <menuItem title="Bring All to Front" id="LE2-aR-0XJ">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 318 |                                 <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 319 |                                 <connections>
     | // Defines the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 320 |                                     <action selector="arrangeInFront:" target="-1" id="DRN-fu-gQh"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 321 |                                 </connections>
     | // Closes the connections element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 322 |                             </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 323 |                         </items>
     | // Closes the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 324 |                     </menu>
     | // Closes the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 325 |                 </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 326 |                 <menuItem title="Help" id="EPT-qC-fAb">
     | // Defines the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 327 |                     <modifierMask key="keyEquivalentModifierMask"/>
     | // Defines the modifierMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 328 |                     <menu key="submenu" title="Help" systemMenu="help" id="rJ0-wn-3NY"/>
     | // Defines the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 329 |                 </menuItem>
     | // Closes the menuItem element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 330 |             </items>
     | // Closes the items element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 331 |             <point key="canvasLocation" x="142" y="-258"/>
     | // Defines the point element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 332 |         </menu>
     | // Closes the menu element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 333 |         <window title="APP_NAME" allowsToolTipsWhenApplicationIsInactive="NO" autorecalculatesKeyViewLoop="NO" releasedWhenClosed="NO" animationBehavior="default" id="QvC-M9-y7g" customClass="MainFlutterWindow" customModule="Runner" customModuleProvider="target">
     | // Defines the window element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 334 |             <windowStyleMask key="styleMask" titled="YES" closable="YES" miniaturizable="YES" resizable="YES"/>
     | // Defines the windowStyleMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 335 |             <rect key="contentRect" x="335" y="390" width="800" height="600"/>
     | // Defines the rect element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 336 |             <rect key="screenRect" x="0.0" y="0.0" width="2560" height="1577"/>
     | // Defines the rect element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 337 |             <view key="contentView" wantsLayer="YES" id="EiT-Mj-1SZ">
     | // Defines the view element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 338 |                 <rect key="frame" x="0.0" y="0.0" width="800" height="600"/>
     | // Defines the rect element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 339 |                 <autoresizingMask key="autoresizingMask"/>
     | // Defines the autoresizingMask element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 340 |             </view>
     | // Closes the view element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 341 |         </window>
     | // Closes the window element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 342 |     </objects>
     | // Closes the objects element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 343 | </document>
     | // Closes the document element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
````
