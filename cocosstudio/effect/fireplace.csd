<GameFile>
  <PropertyGroup Name="fireplace" Type="Node" ID="f5755530-dd8a-575f-9dcc-82faae88bde9" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="50" Speed="1" ActivedAnimationName="fire">
        <Timeline ActionTag="104224982" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="True" />
          <BoolFrame FrameIndex="20" Tween="False" Value="True" />
          <BoolFrame FrameIndex="21" Tween="False" Value="False" />
          <BoolFrame FrameIndex="50" Tween="False" Value="True" />
        </Timeline>
        <Timeline ActionTag="1227998044" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="True" />
          <BoolFrame FrameIndex="10" Tween="False" Value="True" />
        </Timeline>
        <Timeline ActionTag="-263760045" Property="Scale">
          <ScaleFrame FrameIndex="21" Tween="True" X="0.01" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="33" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="37" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="49" Tween="True" X="0.01" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-263760045" Property="VisibleForFrame">
          <BoolFrame FrameIndex="20" Tween="False" Value="False" />
          <BoolFrame FrameIndex="21" Tween="False" Value="True" />
          <BoolFrame FrameIndex="50" Tween="False" Value="False" />
        </Timeline>
        <Timeline ActionTag="-1028856930" Property="Scale">
          <ScaleFrame FrameIndex="21" Tween="True" X="0.01" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="33" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="37" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="49" Tween="True" X="0.01" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1028856930" Property="VisibleForFrame">
          <BoolFrame FrameIndex="20" Tween="False" Value="False" />
          <BoolFrame FrameIndex="21" Tween="False" Value="True" />
          <BoolFrame FrameIndex="50" Tween="False" Value="False" />
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="fire" StartIndex="10" EndIndex="15">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="toggle" StartIndex="20" EndIndex="50">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="112" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="lamp_1" ActionTag="-2022009744" Tag="152" IconVisible="False" LeftMargin="-35" RightMargin="-35" TopMargin="-35" BottomMargin="-35" ctype="SpriteObjectData">
            <Size X="70" Y="70" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/fireplace.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="Node_1" ActionTag="104224982" Tag="151" IconVisible="True" LeftMargin="-2" RightMargin="2" TopMargin="-4.7800002" BottomMargin="4.7800002" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="Particle_1" ActionTag="-654087772" Tag="1015" IconVisible="True" LeftMargin="2.8217001" RightMargin="-2.8217001" TopMargin="13.5121002" BottomMargin="-13.5121002" ctype="ParticleObjectData">
                <Size X="0" Y="0" />
                <AnchorPoint ScaleX="0" ScaleY="0" />
                <Position X="2.8217001" Y="-13.5121002" />
                <Scale ScaleX="0.4" ScaleY="0.4" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="Normal" Path="effect/particle/huo.plist" Plist="" />
                <BlendFunc Src="1" Dst="1" />
              </AbstractNodeData>
            </Children>
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="-2" Y="4.7800002" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
          </AbstractNodeData>
          <AbstractNodeData Name="Sprite_3" ActionTag="1227998044" Tag="154" IconVisible="False" Alpha="133" LeftMargin="-24.4780006" RightMargin="-25.5219994" TopMargin="-25.8320007" BottomMargin="-30.1679993" ctype="SpriteObjectData">
            <Size X="50" Y="56" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0.522" Y="-2.168" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/fire_flame.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="fire_door1_2" ActionTag="-263760045" Tag="1065" IconVisible="False" VisibleForFrame="False" LeftMargin="-35.0000992" RightMargin="-34.9999008" TopMargin="-35" BottomMargin="-35" ctype="SpriteObjectData">
            <Size X="70" Y="70" />
            <AnchorPoint ScaleX="0.1041" ScaleY="0.5" />
            <Position X="-27.7131004" Y="0" />
            <Scale ScaleX="0.01" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/fire_door1.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="fire_door2_3" ActionTag="-1028856930" Tag="1066" IconVisible="False" VisibleForFrame="False" LeftMargin="-35" RightMargin="-35" TopMargin="-35" BottomMargin="-35" ctype="SpriteObjectData">
            <Size X="70" Y="70" />
            <AnchorPoint ScaleX="0.9" ScaleY="0.5" />
            <Position X="28" Y="0" />
            <Scale ScaleX="0.01" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/fire_door2.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
          <AbstractNodeData Name="fire_bar_1" ActionTag="387281843" Tag="1064" IconVisible="False" LeftMargin="-35" RightMargin="-35" TopMargin="-35" BottomMargin="-35" ctype="SpriteObjectData">
            <Size X="70" Y="70" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/fire_bar.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>