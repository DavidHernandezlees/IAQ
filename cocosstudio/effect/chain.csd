<GameFile>
  <PropertyGroup Name="chain" Type="Node" ID="5af048a2-a57a-561d-a320-6afa1a7bff60" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="30" Speed="1">
        <Timeline ActionTag="-800217194" Property="Position">
          <PointFrame FrameIndex="5" Tween="True" X="0" Y="0">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="18" Tween="True" X="-4.2237" Y="43.5152016">
            <EasingData Type="1" />
          </PointFrame>
          <PointFrame FrameIndex="30" Tween="True" X="-4.8520999" Y="-41.6934013">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-800217194" Property="RotationSkew">
          <ScaleFrame FrameIndex="5" Tween="True" X="0" Y="0.0001">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="18" Tween="True" X="-28.6455002" Y="-28.6455002">
            <EasingData Type="1" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="-91.3290024" Y="-91.328598">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-800217194" Property="Alpha">
          <IntFrame FrameIndex="18" Tween="True" Value="255">
            <EasingData Type="1" />
          </IntFrame>
          <IntFrame FrameIndex="30" Tween="True" Value="54">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
        <Timeline ActionTag="-1849486530" Property="Position">
          <PointFrame FrameIndex="5" Tween="True" X="0" Y="0">
            <EasingData Type="2" />
          </PointFrame>
          <PointFrame FrameIndex="18" Tween="True" X="-2.2872" Y="43.3443985">
            <EasingData Type="1" />
          </PointFrame>
          <PointFrame FrameIndex="30" Tween="True" X="-3.8116" Y="-40.0512009">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-1849486530" Property="RotationSkew">
          <ScaleFrame FrameIndex="5" Tween="True" X="90" Y="89.9999008">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="18" Tween="True" X="61.3544998" Y="61.3544998">
            <EasingData Type="1" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="-1.3286" Y="-1.3292">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1849486530" Property="Alpha">
          <IntFrame FrameIndex="18" Tween="True" Value="255">
            <EasingData Type="1" />
          </IntFrame>
          <IntFrame FrameIndex="30" Tween="True" Value="59">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="explode" StartIndex="5" EndIndex="30">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="2" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="x" ActionTag="-800217194" Tag="12" IconVisible="False" RotationSkewX="0" RotationSkewY="0.0001" LeftMargin="-24.4085999" RightMargin="-26.5914001" TopMargin="-18.8148994" BottomMargin="-22.1851006" ctype="SpriteObjectData">
            <Size X="51" Y="41" />
            <AnchorPoint ScaleX="0.4786" ScaleY="0.5411" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/padlock/Chain_c0.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="y" ActionTag="-1849486530" Tag="16" IconVisible="False" RotationSkewX="90" RotationSkewY="89.9999008" LeftMargin="-24.4085999" RightMargin="-26.5914001" TopMargin="-18.8148994" BottomMargin="-22.1851006" ctype="SpriteObjectData">
            <Size X="51" Y="41" />
            <AnchorPoint ScaleX="0.4786" ScaleY="0.5411" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/padlock/Chain_c0.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>