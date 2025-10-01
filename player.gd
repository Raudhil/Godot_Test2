extends CharacterBody2D
signal hit

@export var speed = 400 # Kecepatan gerak (pixels/detik).

# Fungsi start tetap sama, untuk mengatur posisi awal pemain.
func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false

# Gunakan _physics_process untuk gerakan berbasis fisika.
func _physics_process(delta):
	# Ambil input arah dari keyboard (lebih ringkas dari 4 if)
	var direction = Input.get_vector("Move_Left", "Move_Right", "Move_Up", "Move_Down")

	if direction:
		# Jika ada input, atur kecepatan sesuai arah
		velocity = direction.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		# Jika tidak ada input, berhenti
		velocity = Vector2.ZERO
		$AnimatedSprite2D.stop()
		
	# Gerakkan player dan tangani tabrakan dengan objek solid secara otomatis.
	move_and_slide()
	
	# --- KODE PEMBATAS LAYAR ---
	var screen_width = 1152
	var screen_height = 512
	var player_size = $CollisionShape2D.shape.size
	
	position.x = clamp(position.x, 0, screen_width - player_size.x)
	position.y = clamp(position.y, 0, screen_height - player_size.y)
	# --- AKHIR DARI KODE PEMBATAS ---
	
	# Logika animasi untuk balik badan
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "Walk"
		$AnimatedSprite2D.flip_v = false
		$AnimatedSprite2D.flip_h = velocity.x < 0

# Fungsi ini untuk mendeteksi tabrakan dengan objek lain (misal: musuh).
# Pastikan sinyal "body_entered" dari node CharacterBody2D Anda terhubung ke fungsi ini.
func _on_body_entered(_body):
	hide()
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)
