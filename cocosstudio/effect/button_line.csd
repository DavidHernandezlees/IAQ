<GameFile>
  <PropertyGroup Name="button_line" Type="Node" ID="1653ff91-e152-55bc-8780-d0ae73c1d1f1" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="70" Speed="1" ActivedAnimationName="explode2">
        <Timeline ActionTag="450582985" Property="RotationSkew">
          <ScaleFrame FrameIndex="5" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="20" Tween="True" X="5" Y="5">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="35" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="40" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="55" Tween="True" X="-5" Y="-5">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="70" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="450582985" Property="VisibleForFrame">
          <BoolFrame FrameIndex="5" Tween="False" Value="True" />
          <BoolFrame FrameIndex="35" Tween="False" Value="False" />
          <BoolFrame FrameIndex="40" Tween="False" Value="True" />
          <BoolFrame FrameIndex="70" Tween="False" Value="False" />
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="explode1" StartIndex="5" EndIndex="35">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="explode2" StartIndex="40" EndIndex="70">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="124" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="root" ActionTag="450582985" Tag="128" IconVisible="True" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="1" ActionTag="711241165" Tag="126" IconVisible="False" LeftMargin="-20.5" RightMargin="-20.5" TopMargin="-11" BottomMargin="-5" ctype="SpriteObjectData">
                <Size X="41" Y="16" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="3" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Line.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
              <AbstractNodeData Name="2" ActionTag="291716956" Tag="127" IconVisible="False" LeftMargin="-20.5" RightMargin="-20.5" TopMargin="-1" BottomMargin="-15" ctype="SpriteObjectData">
                <Size X="41" Y="16" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="-7" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/button/Line1.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
            </Children>
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>