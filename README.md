Pong (LÖVE 2D) – Enhanced Edition

### What’s New
- Image-based visuals:
  - Background image (`image/Board.jpg`) scaled to the virtual resolution.
  - Ball sprite (`image/Ball.png`) rendered with proper scaling.
- Round ball collisions:
  - Accurate circle–rectangle collision against paddles for better hit feel.
- Ball rotation and spin:
  - Ball rotates around its center.
  - Spin added on paddle impacts based on relative vertical motion.
- Dynamic difficulty:
  - Ball size scales with score: starts at `BALL_SIZE`, shrinks as max score rises (min size safeguarded).
  - Serve speed increases with score; faster rallies as the game progresses.
- Edge handling improvements:
  - Scoring waits until the whole ball crosses the left edge (`ball.x + ball.width < 0`).
  - Bottom wall collision uses current ball height for correct bounces.

### Controls
- Player 1: W / S
- Player 2: Up / Down
- Start/Serve/Continue: Enter/Return
- Quit: Esc

### How to Run
1. Install LÖVE 2D (11.x recommended): `https://love2d.org/`
2. From this folder, run:
   - Windows (PowerShell): `love .`
   - Or drag this folder onto `love.exe`.

### Configuration
- `BALL_SIZE` (in `main.lua`): Base starting size for the ball before dynamic scaling.
- Background and ball images live under `image/`.
- Sounds live under `sounds/`.

### Files of Interest
- `main.lua`: Game loop, rendering, difficulty scaling, input, scoring.
- `Ball.lua`: Ball physics, circle–rectangle collision, rotation/spin, rendering.
- `Paddle.lua`: Paddle movement and rendering.
- `push.lua`: Virtual resolution helper.
- `class.lua`: Minimal class helper.

### Notes
- Dynamic size and speed adjust on serve. If you change `BALL_SIZE`, it becomes the new base from which scaling occurs.
