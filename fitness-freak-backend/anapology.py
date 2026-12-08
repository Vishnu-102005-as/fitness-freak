
import tkinter as tk
import math
import random

# ---------------- CONFIGURATION ----------------
WIDTH = 900
HEIGHT = 650
BG = "#050505"
RED = "#ff3030"
DIM_RED = "#7a1515"
WHITE = "#eeeeee"

root = tk.Tk()
root.title("A Broken Heart | ASCII Animation")
root.geometry(f"{WIDTH}x{HEIGHT}")
root.configure(bg=BG)
root.resizable(False, False)

canvas = tk.Canvas(
    root,
    width=WIDTH,
    height=HEIGHT,
    bg=BG,
    highlightthickness=0
)
canvas.pack()

FONT = ("Courier New", 11, "bold")
TITLE_FONT = ("Courier New", 18, "bold")

# ---------------- ASCII HEART ----------------

HEART = [
    "       @@@@@@@       @@@@@@@",
    "    @@@@@@@@@@@@   @@@@@@@@@@@@",
    "  @@@@@@@@@@@@@@@ @@@@@@@@@@@@@@@",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@",
    " @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@",
    "  @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@",
    "   @@@@@@@@@@@@@@@@@@@@@@@@@@@@@",
    "     @@@@@@@@@@@@@@@@@@@@@@@@@",
    "       @@@@@@@@@@@@@@@@@@@@@",
    "         @@@@@@@@@@@@@@@@@",
    "           @@@@@@@@@@@@@",
    "             @@@@@@@@@",
    "               @@@@@",
    "                 @"
]

# ---------------- ANIMATION STATE ----------------

phase = 0
frame = 0
particles = []
heart_left = []
heart_right = []

messages = [
    "I gave you my everything...",
    "But you left without a goodbye.",
    "Some hearts break silently.",
    "And some memories never fade.",
    "I still remember you."
]

message_index = 0
typed_text = ""
typing_index = 0

# ---------------- DRAW HEART ----------------

def draw_heart(offset=0, color=RED):
    for row, line in enumerate(HEART):
        for col, char in enumerate(line):
            if char == "@":
                x = WIDTH // 2 - 155 + col * 11 + offset
                y = 120 + row * 12

                canvas.create_text(
                    x, y,
                    text=char,
                    fill=color,
                    font=FONT
                )

def draw_cracked_heart():
    center_x = WIDTH // 2
    center_y = 205

    for row, line in enumerate(HEART):
        for col, char in enumerate(line):
            if char != "@":
                continue

            x = center_x - 155 + col * 11
            y = 120 + row * 12

            # Split heart into two pieces
            if col < len(line) / 2:
                x -= min(frame * 0.8, 70)
            else:
                x += min(frame * 0.8, 70)

            # Falling effect
            if frame > 35:
                y += (frame - 35) * 1.5

            # Crack effect
            if col == 14 and row > 3:
                continue

            canvas.create_text(
                x, y,
                text="@",
                fill=RED if frame < 35 else DIM_RED,
                font=FONT
            )

# ---------------- PARTICLES ----------------

def create_particles():
    for _ in range(45):
        particles.append({
            "x": WIDTH // 2 + random.randint(-150, 150),
            "y": random.randint(150, 350),
            "speed": random.uniform(1, 4),
            "drift": random.uniform(-1.5, 1.5),
            "char": random.choice([".", "*", "'", ":", "+"]),
        })

def draw_particles():
    for p in particles:
        p["y"] += p["speed"]
        p["x"] += p["drift"]

        canvas.create_text(
            p["x"], p["y"],
            text=p["char"],
            fill=random.choice([RED, DIM_RED, "#441111"]),
            font=("Courier New", 10)
        )

# ---------------- TYPEWRITER TEXT ----------------

def draw_message():
    global typing_index, typed_text

    message = messages[message_index]

    if typing_index < len(message):
        typed_text += message[typing_index]
        typing_index += 1

    canvas.create_text(
        WIDTH // 2,
        475,
        text=typed_text,
        fill=WHITE,
        font=("Courier New", 15),
        anchor="center"
    )

# ---------------- MAIN LOOP ----------------

def animate():
    global frame, phase
    global message_index, typing_index, typed_text

    canvas.delete("all")

    if phase == 0:
        # Heartbeat
        pulse = math.sin(frame * 0.15) * 4

        draw_heart(
            offset=0,
            color=RED
        )

        canvas.create_text(
            WIDTH // 2,
            420,
            text="♥",
            fill=RED,
            font=("Courier New", int(20 + pulse))
        )

        if frame > 100:
            phase = 1
            frame = 0

    elif phase == 1:
        # Heart cracks
        draw_cracked_heart()

        canvas.create_text(
            WIDTH // 2,
            420,
            text="...",
            fill=DIM_RED,
            font=("Courier New", 20)
        )

        if frame > 75:
            phase = 2
            frame = 0
            create_particles()

    elif phase == 2:
        # Heart disappears
        draw_particles()

        if frame > 45:
            phase = 3
            frame = 0
            typing_index = 0
            typed_text = ""

    elif phase == 3:
        # Emotional message
        draw_particles()
        draw_message()

        if typing_index >= len(messages[message_index]):
            if frame > 100:
                phase = 4
                frame = 0

    elif phase == 4:
        # Fade-out transition
        draw_particles()

        if frame > 70:
            phase = 0
            frame = 0
            particles.clear()

            message_index = (
                message_index + 1
            ) % len(messages)

    # Footer
    canvas.create_text(
        WIDTH // 2,
        600,
        text="SOME STORIES NEVER GET AN ENDING...",
        fill="#551111",
        font=("Courier New", 10)
    )

    frame += 1

    # Approximately 30 FPS
    root.after(33, animate)


# ---------------- START ----------------

animate()
root.mainloop()
