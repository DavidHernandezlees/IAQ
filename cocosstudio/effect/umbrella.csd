<GameFile>
  <PropertyGroup Name="umbrella" Type="Node" ID="f5a4e771-39c8-597f-ad04-be6e96fcee90" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="75" Speed="1" ActivedAnimationName="explode">
        <Timeline ActionTag="1649890726" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="-18.9071007" Y="-44.4276009">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="10" Tween="True" X="-18.9071007" Y="-44.4276009">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="25" Tween="True" X="-22.1336994" Y="-45.2344017">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="40" Tween="True" X="-18.9071007" Y="-44.4276009">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="45" Tween="True" X="-18.9071007" Y="-44.4276009">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="60" Tween="True" X="-26.1669998" Y="-43.6211014">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="75" Tween="True" X="-18.9071007" Y="-44.4276009">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="1649890726" Property="RotationSkew">
          <ScaleFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="25" Tween="True" X="5.0346999" Y="5.0341001">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="40" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="45" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="60" Tween="True" X="15.0382004" Y="15.0377998">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="75" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="1649890726" Property="AnchorPoint">
          <ScaleFrame FrameIndex="0" Tween="True" X="0.3649" Y="0.1827">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="10" Tween="True" X="0.3649" Y="0.1827">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="40" Tween="True" X="0.3649" Y="0.1827">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="45" Tween="True" X="0.3649" Y="0.1827">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="75" Tween="True" X="0.3649" Y="0.1827">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="hit" StartIndex="10" EndIndex="40">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="shake" StartIndex="45" EndIndex="75">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="explode" StartIndex="80" EndIndex="150">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="23" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="umbrella_bg_1" ActionTag="-1517559419" Tag="24" IconVisible="False" LeftMargin="-70" RightMargin="-70" TopMargin="-70" BottomMargin="-70" ctype="SpriteObjectData">
            <Size X="140" Y="140" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/umbrella_bg.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="empty" ActionTag="1649890726" Tag="25" IconVisible="False" LeftMargin="-69.993103" RightMargin="-70.006897" TopMargin="-69.9944" BottomMargin="-70.0056" ctype="SpriteObjectData">
            <Size X="140" Y="140" />
            <Children>
              <AbstractNodeData Name="piece_0" ActionTag="737572447" Tag="26" IconVisible="False" ctype="SpriteObjectData">
                <Size X="140" Y="140" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="70" Y="70" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.5" Y="0.5" />
                <PreSize X="1" Y="1" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/umbrella_0.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="piece_1" ActionTag="-1871462956" Tag="27" IconVisible="False" ctype="SpriteObjectData">
                <Size X="140" Y="140" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="70" Y="70" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.5" Y="0.5" />
                <PreSize X="1" Y="1" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/umbrella_1.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="piece_2" ActionTag="-1383884129" Tag="28" IconVisible="False" ctype="SpriteObjectData">
                <Size X="140" Y="140" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="70" Y="70" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.5" Y="0.5" />
                <PreSize X="1" Y="1" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/umbrella_2.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="piece_3" ActionTag="-222315106" Tag="29" IconVisible="False" ctype="SpriteObjectData">
                <Size X="140" Y="140" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="70" Y="70" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.5" Y="0.5" />
                <PreSize X="1" Y="1" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/umbrella_3.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="piece_4" ActionTag="1772398629" Tag="30" IconVisible="False" ctype="SpriteObjectData">
                <Size X="140" Y="140" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="70" Y="70" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.5" Y="0.5" />
                <PreSize X="1" Y="1" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/umbrella_4.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="umbrella_more_7" ActionTag="1144023316" Tag="1113" IconVisible="False" LeftMargin="52.4126015" RightMargin="53.5873985" TopMargin="50.8148003" BottomMargin="56.1851997" ctype="SpriteObjectData">
                <Size X="34" Y="33" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="69.4125977" Y="72.6852036" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.4958" Y="0.5192" />
                <PreSize X="0.2286" Y="0.2214" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/umbrella_more.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
            </Children>
            <AnchorPoint ScaleX="0.3649" ScaleY="0.1827" />
            <Position X="-18.9071007" Y="-44.4276009" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/umbrella_empty.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>