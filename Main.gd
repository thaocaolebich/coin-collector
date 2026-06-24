extends Node2D

const W := 960
const H := 540

func _ready():
    randomize()
    get_viewport().size = Vector2(W, H)

var player := Vector2(480, 270)
var coins := []
var score := 0
var time_left := 45.0
var game_over := false

func _ready():
    super._ready()
    for i in range(12):
        coins.append(Vector2(randf_range(50, W - 50), randf_range(80, H - 40)))

func _process(delta):
    if game_over:
        if Input.is_action_just_pressed("ui_accept"):
            get_tree().reload_current_scene()
        queue_redraw()
        return

    time_left -= delta
    if time_left <= 0:
        game_over = true

    var dir := Vector2(Input.get_axis("ui_left", "ui_right"), Input.get_axis("ui_up", "ui_down"))
    player += dir.normalized() * 280 * delta
    player.x = clamp(player.x, 20, W - 20)
    player.y = clamp(player.y, 70, H - 20)

    for i in range(coins.size() - 1, -1, -1):
        if player.distance_to(coins[i]) < 30:
            coins.remove_at(i)
            coins.append(Vector2(randf_range(50, W - 50), randf_range(80, H - 40)))
            score += 1

    queue_redraw()

func _draw():
    draw_rect(Rect2(0, 0, W, H), Color("#101827"))
    draw_string(ThemeDB.fallback_font, Vector2(20, 32), "Coin Collector | Arrows: Move | Enter: Restart", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color.WHITE)
    draw_string(ThemeDB.fallback_font, Vector2(20, 60), "Score: %d   Time: %d" % [score, int(time_left)], HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("#ffd166"))
    for c in coins:
        draw_circle(c, 12, Color("#ffd166"))
        draw_arc(c, 16, 0, TAU, 32, Color("#fff3b0"), 3)
    draw_circle(player, 18, Color("#06d6a0"))

    if game_over:
        draw_rect(Rect2(280, 190, 400, 140), Color(0, 0, 0, 0.75))
        draw_string(ThemeDB.fallback_font, Vector2(370, 245), "GAME OVER", HORIZONTAL_ALIGNMENT_LEFT, -1, 34, Color.WHITE)
        draw_string(ThemeDB.fallback_font, Vector2(335, 285), "Final Score: %d | Press Enter" % score, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("#ffd166"))
