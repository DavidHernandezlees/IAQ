<GameFile>
  <PropertyGroup Name="pencilbox" Type="Node" ID="8d8dac2d-1344-583e-b104-4cc15582c281" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="25" Speed="1" ActivedAnimationName="hit">
        <Timeline ActionTag="1089770185" Property="Position">
          <PointFrame FrameIndex="5" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="13" Tween="True" X="-0.0001" Y="3">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="25" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="72574239" Property="Position">
          <PointFrame FrameIndex="5" Tween="True" X="-11" Y="10">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="13" Tween="True" X="-11" Y="13">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="25" Tween="True" X="-11" Y="10">
            <EasingData Type="2" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="320506960" Property="Position">
          <PointFrame FrameIndex="5" Tween="True" X="11" Y="10">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="13" Tween="True" X="11" Y="13">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="25" Tween="True" X="11" Y="10">
            <EasingData Type="2" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="1016971198" Property="Position">
          <PointFrame FrameIndex="5" Tween="True" X="-3.1285999" Y="-10.6700001">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="25" Tween="True" X="-3.1285999" Y="-10.6700001">
            <EasingData Type="2" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-296142054" Property="Position">
          <PointFrame FrameIndex="5" Tween="True" X="-11" Y="-10">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="13" Tween="True" X="-11" Y="-7">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="25" Tween="True" X="-11" Y="-10">
            <EasingData Type="2" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-1088365182" Property="Position">
          <PointFrame FrameIndex="5" Tween="True" X="11" Y="-10">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="13" Tween="True" X="11" Y="-7">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="25" Tween="True" X="11" Y="-10">
            <EasingData Type="2" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-2102023793" Property="Position">
          <PointFrame FrameIndex="5" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="13" Tween="True" X="0" Y="3">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="25" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="hit" StartIndex="5" EndIndex="25">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="188" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="pencilbox_1" ActionTag="1089770185" Tag="189" IconVisible="False" LeftMargin="-33" RightMargin="-33" TopMargin="-34" BottomMargin="-34" ctype="SpriteObjectData">
            <Size X="66" Y="68" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/pencil/pencilbox.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="1" ActionTag="72574239" Tag="190" IconVisible="False" LeftMargin="-46" RightMargin="-24" TopMargin="-59.5" BottomMargin="-39.5" ctype="SpriteObjectData">
            <Size X="70" Y="99" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="-11" Y="10" />
            <Scale ScaleX="0.36" ScaleY="0.36" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/pencil/pencil_0.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="2" ActionTag="320506960" Tag="191" IconVisible="False" LeftMargin="-24" RightMargin="-46" TopMargin="-59.5" BottomMargin="-39.5" ctype="SpriteObjectData">
            <Size X="70" Y="99" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="11" Y="10" />
            <Scale ScaleX="0.36" ScaleY="0.36" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/pencil/pencil_0.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="pan1" ActionTag="1016971198" Tag="77" IconVisible="False" VisibleForFrame="False" LeftMargin="-36.1286011" RightMargin="-29.8714008" TopMargin="-23.3299999" BottomMargin="-44.6699982" ctype="SpriteObjectData">
            <Size X="66" Y="68" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="-3.1285999" Y="-10.6700001" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/pencil/pan1.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="3" ActionTag="-296142054" Tag="192" IconVisible="False" LeftMargin="-46" RightMargin="-24" TopMargin="-39.5" BottomMargin="-59.5" ctype="SpriteObjectData">
            <Size X="70" Y="99" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="-11" Y="-10" />
            <Scale ScaleX="0.38" ScaleY="0.38" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/pencil/pencil_0.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="4" ActionTag="-1088365182" Tag="193" IconVisible="False" LeftMargin="-24" RightMargin="-46" TopMargin="-39.5" BottomMargin="-59.5" ctype="SpriteObjectData">
            <Size X="70" Y="99" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="11" Y="-10" />
            <Scale ScaleX="0.38" ScaleY="0.38" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/pencil/pencil_0.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="pan2" ActionTag="-2102023793" Tag="78" IconVisible="False" LeftMargin="-33" RightMargin="-33" TopMargin="-34" BottomMargin="-34" ctype="SpriteObjectData">
            <Size X="66" Y="68" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/pencil/pan2.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>