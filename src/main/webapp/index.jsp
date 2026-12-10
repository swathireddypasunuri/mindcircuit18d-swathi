
<!DOCTYPE html>
<html>
<head>
<title>Welcome to DevOps swathi</title>
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    height: 100vh;
    overflow: hidden;
    background: radial-gradient(ellipse at center, #101b35, #02030a 75%);
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: Arial, sans-serif;
}

h1 {
    color: #fff5c2;
    font-size: clamp(35px, 6vw, 75px);
    text-align: center;
    letter-spacing: 5px;
    z-index: 2;
    text-shadow:
        0 0 10px #ffcc33,
        0 0 25px #ff9900,
        0 0 50px #ff6600,
        0 0 90px #ff3300;
    animation: shine 2s infinite alternate;
}

@keyframes shine {
    from { text-shadow: 0 0 15px gold, 0 0 35px orange; }
    to { text-shadow: 0 0 25px white, 0 0 55px gold, 0 0 90px orange; }
}

canvas {
    position: fixed;
    inset: 0;
    width: 100%;
    height: 100%;
}
</style>
</head>

<body>
<canvas id="fireworks"></canvas>
<h1>WELCOME TO DEVOPS</h1>

<script>
const canvas = document.getElementById("fireworks");
const ctx = canvas.getContext("2d");

let rockets = [];
let particles = [];

function resize() {
    canvas.width = window.innerWidth;
    canvas.height = window.innerHeight;
}
resize();
window.addEventListener("resize", resize);

const colors = [
    "#ff3030", "#ffd700", "#00e5ff",
    "#ff44dd", "#7cff00", "#ffffff",
    "#ff8800"
];

function launch() {
    const x = Math.random() * canvas.width;
    const targetY = 60 + Math.random() * canvas.height * 0.55;

    rockets.push({
        x: x,
        y: canvas.height + 10,
        targetY: targetY,
        speed: 5 + Math.random() * 3,
        color: colors[Math.floor(Math.random() * colors.length)],
        trail: []
    });
}

function explode(x, y, color) {
    const count = 100 + Math.floor(Math.random() * 80);

    for (let i = 0; i < count; i++) {
        const angle = Math.random() * Math.PI * 2;
        const speed = 1.5 + Math.random() * 6;

        particles.push({
            x, y,
            vx: Math.cos(angle) * speed,
            vy: Math.sin(angle) * speed,
            life: 1,
            decay: 0.008 + Math.random() * 0.012,
            color: Math.random() > 0.25 ? color : "#ffffff",
            size: 1 + Math.random() * 2.5,
            gravity: 0.045
        });
    }
}

function animate() {
    ctx.fillStyle = "rgba(2, 3, 10, 0.18)";
    ctx.fillRect(0, 0, canvas.width, canvas.height);

    rockets.forEach((r, index) => {
        r.trail.push({x:r.x, y:r.y});
        if (r.trail.length > 8) r.trail.shift();

        r.y -= r.speed;

        ctx.beginPath();
        ctx.moveTo(r.x, r.y);
        ctx.lineTo(r.x, r.y + 12);
        ctx.strokeStyle = r.color;
        ctx.lineWidth = 3;
        ctx.stroke();

        if (r.y <= r.targetY) {
            explode(r.x, r.y, r.color);
            rockets.splice(index, 1);
        }
    });

    particles.forEach((p, index) => {
        p.x += p.vx;
        p.y += p.vy;
        p.vy += p.gravity;
        p.vx *= 0.99;
        p.vy *= 0.99;
        p.life -= p.decay;

        ctx.globalAlpha = Math.max(0, p.life);
        ctx.fillStyle = p.color;
        ctx.shadowBlur = 12;
        ctx.shadowColor = p.color;

        ctx.beginPath();
        ctx.arc(p.x, p.y, p.size, 0, Math.PI * 2);
        ctx.fill();

        if (p.life <= 0) particles.splice(index, 1);
    });

    ctx.globalAlpha = 1;
    ctx.shadowBlur = 0;

    requestAnimationFrame(animate);
}

setInterval(launch, 450);
animate();
</script>
</body>
</html>
