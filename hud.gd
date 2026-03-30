[gd_scene format=4 uid="uid://cng1i5al5xg1u"]

[ext_resource type="Texture2D" uid="uid://dfj5ikn182qca" path="res://assets/images/background/Background.png" id="1_bfxgj"]
[ext_resource type="Texture2D" uid="uid://cdwx76iy5fvbb" path="res://assets/images/tilemap/tilemap.png" id="1_x6ivy"]
[ext_resource type="PackedScene" uid="uid://dmth2q83d3t4q" path="res://scenes/player.tscn" id="2_4tcl0"]
[ext_resource type="PackedScene" uid="uid://dg2qnvincl2o4" path="res://scenes/mushroom.tscn" id="4_dywbp"]
[ext_resource type="PackedScene" uid="uid://br15y1awfy78g" path="res://scenes/coin.tscn" id="5_dywbp"]
[ext_resource type="Script" uid="uid://bc8tsvbyc17xy" path="res://scripts/goal_area.gd" id="6_1seuy"]

[sub_resource type="TileSetAtlasSource" id="TileSetAtlasSource_rrv0w"]
texture = ExtResource("1_x6ivy")
1:1/0 = 0
1:1/0/physics_layer_0/polygon_0/points = PackedVector2Array(-8, -8, 8, -8, 8, 8, -8, 8)
2:1/0 = 0
2:1/0/physics_layer_0/polygon_0/points = PackedVector2Array(-8, -8, 8, -8, 8, 8, -8, 8)
3:1/0 = 0
3:1/0/physics_layer_0/polygon_0/points = PackedVector2Array(-8, -8, 8, -8, 8, 8, -8, 8)
5:1/0 = 0
5:1/0/physics_layer_0/polygon_0/points = PackedVector2Array(-8, -8, 8, -8, 8, 3.2374573, -8, 3.2374573, -8, 2.6978817)
1:2/0 = 0
2:2/0 = 0
3:2/0 = 0
1:3/0 = 0
2:3/0 = 0
3:3/0 = 0

[sub_resource type="TileSet" id="TileSet_dgq62"]
physics_layer_0/collision_layer = 1
sources/0 = SubResource("TileSetAtlasSource_rrv0w")

[sub_resource type="RectangleShape2D" id="RectangleShape2D_2r1tl"]
size = Vector2(35, 30)

[node name="LevelRoot" type="Node2D" unique_id=1079068134]

[node name="TextureRect" type="TextureRect" parent="." unique_id=1644634039]
offset_left = -2.0
offset_top = -1.0
offset_right = 1148.0
offset_bottom = 597.0
texture = ExtResource("1_bfxgj")

[node name="Player" parent="TextureRect" unique_id=1712362712 instance=ExtResource("2_4tcl0")]
position = Vector2(36, 353)

[node name="TileMapLayer" type="TileMapLayer" parent="." unique_id=1621259974]
texture_filter = 1
scale = Vector2(3, 3)
tile_map_data = PackedByteArray("AAAXAAwAAAABAAIAAAAWAAwAAAABAAIAAAAVAAwAAAABAAIAAAAUAAwAAAABAAIAAAATAAwAAAABAAIAAAASAAwAAAABAAIAAAARAAwAAAACAAIAAAAQAAwAAAACAAIAAAAPAAwAAAACAAIAAAAOAAwAAAACAAIAAAANAAwAAAACAAIAAAAMAAwAAAABAAIAAAALAAwAAAABAAIAAAAKAAwAAAABAAIAAAAJAAwAAAABAAIAAAAIAAwAAAABAAIAAAAHAAwAAAABAAIAAAAGAAwAAAABAAIAAAAFAAwAAAABAAIAAAAEAAwAAAABAAIAAAADAAwAAAABAAIAAAACAAwAAAABAAIAAAABAAwAAAABAAIAAAAAAAwAAAABAAIAAAAAAAsAAAADAAEAAAAAAAoAAAADAAIAAAAAAAkAAAABAAIAAAAAAAgAAAABAAEAAAAAAA0AAAADAAMAAAABAA0AAAADAAMAAAACAA0AAAADAAMAAAADAA0AAAADAAMAAAAEAA0AAAADAAMAAAAFAA0AAAADAAMAAAAGAA0AAAADAAMAAAAHAA0AAAADAAMAAAAIAA0AAAADAAMAAAAJAA0AAAADAAMAAAAKAA0AAAADAAMAAAALAA0AAAADAAMAAAAMAA0AAAADAAMAAAANAA0AAAADAAMAAAAOAA0AAAADAAMAAAAPAA0AAAADAAMAAAAQAA0AAAADAAMAAAARAA0AAAADAAMAAAASAA0AAAADAAMAAAATAA0AAAADAAMAAAAUAA0AAAADAAMAAAAVAA0AAAADAAMAAAAWAA0AAAADAAMAAAAXAA0AAAADAAMAAAABAAsAAAABAAEAAAACAAsAAAABAAEAAAADAAsAAAABAAEAAAAEAAsAAAABAAEAAAABAAgAAAABAAEAAAACAAgAAAABAAEAAAABAAkAAAABAAIAAAABAAoAAAADAAIAAAACAAoAAAADAAIAAAACAAkAAAABAAIAAAAHAAsAAAACAAEAAAAIAAsAAAACAAEAAAAJAAsAAAACAAEAAAAKAAsAAAACAAEAAAALAAsAAAACAAEAAAAMAAsAAAACAAEAAAAIAAkAAAACAAEAAAAJAAkAAAACAAEAAAAKAAkAAAACAAEAAAALAAkAAAACAAEAAAANAAQAAAABAAEAAAAOAAQAAAABAAEAAAAPAAQAAAABAAEAAAAQAAQAAAABAAEAAAAIAAoAAAABAAIAAAAJAAoAAAABAAIAAAAKAAoAAAABAAIAAAALAAoAAAABAAIAAAANAAUAAAABAAMAAAAQAAUAAAADAAMAAAAPAAUAAAACAAMAAAAOAAUAAAACAAMAAAANAAsAAAABAAEAAAAOAAsAAAABAAEAAAAPAAsAAAABAAEAAAAQAAsAAAABAAEAAAARAAsAAAABAAEAAAASAAsAAAABAAEAAAATAAsAAAABAAEAAAAUAAsAAAABAAEAAAAVAAsAAAABAAEAAAAWAAsAAAABAAEAAAAXAAsAAAABAAEAAAAWAAgAAAABAAEAAAAXAAgAAAABAAEAAAAWAAkAAAABAAIAAAAXAAkAAAABAAIAAAAWAAoAAAADAAMAAAAXAAoAAAADAAMAAAAHAAkAAAABAAEAAAAHAAoAAAACAAIAAAAFAAsAAAACAAEAAAAGAAsAAAACAAEAAAAUAAoAAAACAAEAAAAVAAkAAAACAAEAAAAVAAoAAAACAAMAAAADAAkAAAABAAEAAAADAAoAAAABAAIAAAAEAAcAAAAFAAEAAAAGAAYAAAAFAAEAAAAIAAUAAAAFAAEAAAAKAAQAAAAFAAEAAAAGAAoAAAABAAEAAAAMAAoAAAABAAEAAAASAAUAAAAFAAEAAAAUAAYAAAAFAAEAAAA=")
tile_set = SubResource("TileSet_dgq62")

[node name="Enemies" type="Node2D" parent="." unique_id=1075634729]

[node name="Mushroom" parent="Enemies" unique_id=1901625960 instance=ExtResource("4_dywbp")]
position = Vector2(705, 508)

[node name="Mushroom2" parent="Enemies" unique_id=867781762 instance=ExtResource("4_dywbp")]
position = Vector2(234, 509)

[node name="Mushroom3" parent="Enemies" unique_id=247665862 instance=ExtResource("4_dywbp")]
position = Vector2(621, 178)

[node name="Coins" type="Node2D" parent="." unique_id=1866237983]

[node name="Coin" parent="Coins" unique_id=1952545722 instance=ExtResource("5_dywbp")]
position = Vector2(806, 517)

[node name="Coin2" parent="Coins" unique_id=1483708124 instance=ExtResource("5_dywbp")]
position = Vector2(446, 419)

[node name="Coin3" parent="Coins" unique_id=1917501134 instance=ExtResource("5_dywbp")]
position = Vector2(720, 179)

[node name="GoalArea" type="Area2D" parent="." unique_id=770434460]
position = Vector2(1131, 364)
collision_layer = 16
script = ExtResource("6_1seuy")

[node name="CollisionShape2D" type="CollisionShape2D" parent="GoalArea" unique_id=1871643147]
position = Vector2(7.5, 5)
shape = SubResource("RectangleShape2D_2r1tl")

[connection signal="body_entered" from="GoalArea" to="GoalArea" method="_on_body_entered"]
