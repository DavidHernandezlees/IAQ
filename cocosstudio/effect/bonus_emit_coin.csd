<GameFile>
  <PropertyGroup Name="bonus_emit_coin" Type="Node" ID="e70e0ee3-b925-539d-a7b9-b0e70f5420f3" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="30" Speed="0.5">
        <Timeline ActionTag="1161606" Property="Position">
          <PointFrame FrameIndex="0" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="25" Tween="True" X="0" Y="70">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="30" Tween="True" X="0" Y="80">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="1161606" Property="RotationSkew">
          <ScaleFrame FrameIndex="25" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="1161606" Property="FileData">
          <TextureFrame FrameIndex="0" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/bonus_coin1.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="4" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/bonus_coin2.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="8" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/bonus_coin3.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="12" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/bonus_coin4.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="16" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/bonus_coin5.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="20" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/bonus_coin6.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="25" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_effect/bonus_coin1.png" Plist="images/plist/img_effect.plist" />
          </TextureFrame>
        </Timeline>
        <Timeline ActionTag="1161606" Property="BlendFunc">
          <BlendFuncFrame FrameIndex="0" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="4" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="8" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="12" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="16" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="20" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="25" Tween="False" Src="1" Dst="771" />
        </Timeline>
        <Timeline ActionTag="1161606" Property="Alpha">
          <IntFrame FrameIndex="12" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="25" Tween="True" Value="182">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="30" Tween="True" Value="0">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
      </Animation>
      <ObjectData Name="Node" Tag="0" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="coin" ActionTag="1161606" Tag="2" IconVisible="False" LeftMargin="-31" RightMargin="-31" TopMargin="-32" BottomMargin="-32" ctype="SpriteObjectData">
            <Size X="62" Y="64" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_effect/bonus_coin1.png" Plist="images/plist/img_effect.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>