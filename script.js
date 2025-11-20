// ===========================================
// MOSTRAR IP REAL O IP DE VPN DEL USUARIO
// ===========================================
fetch("https://api.ipify.org?format=json")
    .then(res => res.json())
    .then(data => {
        document.getElementById("ip").textContent = "Tu IP detectada es: " + data.ip;
    })
    .catch(err => {
        document.getElementById("ip").textContent = "No se pudo obtener tu IP.";
    });


// ===========================================
// ENVÍO DE DATOS AL WEBHOOK DE N8N
// ===========================================

// ⚠️⚠️⚠️ AQUÍ PONES TU WEBHOOK DE N8N
const URL_WEBHOOK = "https://arimc.app.n8n.cloud/webhook/operaciones_aws";

async function enviarDatos() {
    const operacion = document.getElementById("operacion").value;
    const mensaje = document.getElementById("mensaje");

    if (operacion.trim() === "") {
        mensaje.textContent = "Por favor ingresa una operación.";
        mensaje.style.color = "red";
        return;
    }

    try {
        const respuesta = await fetch(URL_WEBHOOK, {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify({
                operacion: operacion
            })
        });

        if (respuesta.ok) {
            mensaje.textContent = "✔ Operación enviada correctamente.";
            mensaje.style.color = "green";
        } else {
            mensaje.textContent = "❌ Error al enviar.";
            mensaje.style.color = "red";
        }

    } catch (error) {
        mensaje.textContent = "❌ Error de conexión.";
        mensaje.style.color = "red";
    }
}
