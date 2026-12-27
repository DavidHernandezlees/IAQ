<GameFile>
  <PropertyGroup Name="crown" Type="Node" ID="443b82e5-ce3f-5536-a757-f7631dea8484" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="100" Speed="1" ActivedAnimationName="explode">
        <Timeline ActionTag="387575249" Property="Alpha">
          <IntFrame FrameIndex="80" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="100" Tween="True" Value="0">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
        <Timeline ActionTag="658025275" Property="Alpha">
          <IntFrame FrameIndex="80" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="100" Tween="True" Value="0">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
        <Timeline ActionTag="-1575501962" Property="Scale">
          <ScaleFrame FrameIndex="20" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="44" Tween="True" X="0.01" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="51" Tween="True" X="0.01" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="75" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1575501962" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="True" />
          <BoolFrame FrameIndex="20" Tween="False" Value="True" />
          <BoolFrame FrameIndex="45" Tween="False" Value="False" />
          <BoolFrame FrameIndex="50" Tween="False" Value="False" />
          <BoolFrame FrameIndex="51" Tween="False" Value="True" />
          <BoolFrame FrameIndex="75" Tween="False" Value="True" />
          <BoolFrame FrameIndex="80" Tween="False" Value="False" />
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="10" EndIndex="15">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="show" StartIndex="20" EndIndex="45">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="hide" StartIndex="50" EndIndex="75">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="explode" StartIndex="80" EndIndex="100">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="46" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="crown_back_4" ActionTag="387575249" Tag="1088" IconVisible="False" LeftMargin="-33" RightMargin="-33" TopMargin="-33" BottomMargin="-33" ctype="SpriteObjectData">
            <Size X="66" Y="66" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/crown_back.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="crown_7" ActionTag="898148183" Tag="1091" IconVisible="False" LeftMargin="-27.7649002" RightMargin="-28.2350998" TopMargin="-24.8451996" BottomMargin="-31.1548004" ctype="SpriteObjectData">
            <Size X="56" Y="56" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0.2351" Y="-3.1547999" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/crown.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="crown_front_6" ActionTag="658025275" Tag="1090" IconVisible="False" LeftMargin="-33" RightMargin="-33" TopMargin="-33" BottomMargin="-33" ctype="SpriteObjectData">
            <Size X="66" Y="66" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/crown_front.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="crown_door_5" ActionTag="-1575501962" Tag="1089" IconVisible="False" LeftMargin="-33.0028" RightMargin="-32.9972" TopMargin="-33.0000992" BottomMargin="-32.9999008" ctype="SpriteObjectData">
            <Size X="66" Y="66" />
            <AnchorPoint ScaleX="0.1572" ScaleY="0.5028" />
            <Position X="-22.6275997" Y="0.1849" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/crown_door.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>