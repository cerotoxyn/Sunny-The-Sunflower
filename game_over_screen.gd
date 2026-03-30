[gd_scene format=3 uid="uid://br15y1awfy78g"]

[ext_resource type="Script" uid="uid://66125jwnpj4p" path="res://scripts/coin.gd" id="1_i64fm"]
[ext_resource type="Texture2D" uid="uid://cl88g8bal367f" path="res://assets/images/power-ups/coin.png" id="1_rwqht"]
[ext_resource type="AudioStream" uid="uid://dpiqiqyuat8ot" path="res://assets/sounds/item-pick-up.mp3" id="3_11l1o"]

[sub_resource type="AtlasTexture" id="AtlasTexture_ug5h2"]
atlas = ExtResource("1_rwqht")
region = Rect2(0, 0, 16, 16)

[sub_resource type="AtlasTexture" id="AtlasTexture_yf5d2"]
atlas = ExtResource("1_rwqht")
region = Rect2(16, 0, 16, 16)

[sub_resource type="AtlasTexture" id="AtlasTexture_0g3x0"]
atlas = ExtResource("1_rwqht")
region = Rect2(32, 0, 16, 16)

[sub_resource type="AtlasTexture" id="AtlasTexture_5k2sb"]
atlas = ExtResource("1_rwqht")
region = Rect2(48, 0, 16, 16)

[sub_resource type="AtlasTexture" id="AtlasTexture_sy7x6"]
atlas = ExtResource("1_rwqht")
region = Rect2(64, 0, 16, 16)

[sub_resource type="SpriteFrames" id="SpriteFrames_sm5tx"]
animations = [{
"frames": [{
"duration": 1.0,
"texture": SubResource("AtlasTexture_ug5h2")
}, {
"duration": 1.0,
"texture": SubResource("AtlasTexture_yf5d2")
}, {
"duration": 1.0,
"texture": SubResource("AtlasTexture_0g3x0")
}, {
"duration": 1.0,
"texture": SubResource("AtlasTexture_5k2sb")
}, {
"duration": 1.0,
"texture": SubResource("AtlasTexture_sy7x6")
}],
"loop": true,
"name": &"coin",
"speed": 5.0
}]

[sub_resource type="CircleShape2D" id="CircleShape2D_3vik2"]
radius = 11.0

[node name="Coin" type="Area2D" unique_id=1952545722]
script = ExtResource("1_i64fm")

[node name="AnimatedSprite2D" type="AnimatedSprite2D" parent="." unique_id=1144373258]
texture_filter = 1
scale = Vector2(3, 3)
sprite_frames = SubResource("SpriteFrames_sm5tx")
animation = &"coin"
autoplay = "coin"
frame_progress = 0.94933486

[node name="CollisionShape2D" type="CollisionShape2D" parent="." unique_id=937706635]
shape = SubResource("CircleShape2D_3vik2")

[node name="PickupSound" type="AudioStreamPlayer" parent="." unique_id=1849757967]
stream = ExtResource("3_11l1o")

[connection signal="body_entered" from="." to="." method="_on_body_entered"]
