OpenWindow("Anim8or Tutorial", 640, 480, FALSE, TRUE)

main_canvas = OpenCanvas3D(0, 0, 640, 480, 0)

Canvas(main_canvas)
SetClearColor(RGB(120,120,120))

SetCameraPosition(100, 0, -150)
SetCameraRotation(0, -45, 0)

an8_file = LoadAN8("spock.an8")

spock_mesh = LoadMeshFromAN8(an8_file, "scene01")

spock_actor = CreateAnimatedActor(spock_mesh)

main_animation = CreateActorAnimation(spock_actor, 0, 59, 12)


texture = LoadImage("spock_texture.png")

spock_material = GetActorMaterial(spock_actor, 0)
SetMaterialTexture(spock_material, 0, texture)
SetMaterialLighting(spock_material, FALSE)

SetActorAnimation(spock_actor, main_animation, -1)

While Not Key(K_ESCAPE)
	Update()
Wend
