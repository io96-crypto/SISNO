<%@ page contentType="text/html;charset=UTF-8" %>
<% String pageTitle = "Soporte en Línea"; %>
<%@ include file="header.jsp" %>

<div class="g2">
  <div class="card">
    <div class="sec-head"><h2>Preguntas Frecuentes</h2></div>
    <div id="faq"></div>
  </div>
  <div class="card">
    <div class="sec-head"><h2>Crear Ticket de Soporte</h2></div>
    <div class="field"><label>Asunto</label><input type="text" placeholder="Describe el problema..."></div>
    <div class="field"><label>Módulo</label>
      <select><option>Nómina</option><option>Empleados</option><option>Permisos</option><option>Reportes</option><option>Otro</option></select>
    </div>
    <div class="field"><label>Descripción</label><textarea rows="4" placeholder="Pasos para reproducir..."></textarea></div>
    <div class="field"><label>Prioridad</label><select><option>Normal</option><option>Alta</option><option>Urgente</option></select></div>
    <button class="btn btn-primary" onclick="alert('Ticket creado. Te contactaremos en menos de 2 horas.')">Enviar Ticket</button>
  </div>
</div>

<script>
const faqs = [
  {q:"¿Cómo calcular la nómina?", a:"Ve a Gestión Nómina, selecciona el período y haz clic en ⚡ Calcular."},
  {q:"¿Cómo registrar un empleado?", a:"Ve a Registro Empleados y haz clic en + Nuevo Empleado. Llena todos los campos requeridos."},
  {q:"¿Cómo solicitar un permiso?", a:"Ve a Permisos y Ausencias, llena el formulario en la parte inferior y haz clic en Enviar Solicitud."},
  {q:"¿Cómo ver mis comprobantes de pago?", a:"Ve a Historial de Pagos. Si eres empleado, solo verás tus propios pagos."},
  {q:"¿Cuál es la contraseña por defecto?", a:"Para todos los usuarios de prueba la contraseña es: Admin2024"},
];
const div = document.getElementById('faq');
faqs.forEach((f,i) => {
  div.innerHTML += `<div style="border:1px solid var(--border);border-radius:9px;margin-bottom:8px;overflow:hidden">
    <div onclick="this.nextElementSibling.classList.toggle('open');this.querySelector('span').textContent=this.nextElementSibling.classList.contains('open')?'▲':'▼'"
         style="padding:11px 14px;cursor:pointer;font-size:.84rem;font-weight:600;background:var(--surface2);display:flex;justify-content:space-between">
      ${f.q}<span>▼</span></div>
    <div style="display:none;padding:11px 14px;font-size:.81rem;color:var(--text2)" class="">${f.a}</div>
  </div>`;
  div.querySelectorAll('div > div:last-child').forEach(d=>{
    d.addEventListener? null : null; // JSTL friendly
  });
});
// Fix toggle
div.querySelectorAll('[onclick]').forEach(el=>{
  el.nextElementSibling.style.display='none';
  el.addEventListener('click',function(){
    const body=this.nextElementSibling;
    body.style.display=body.style.display==='none'?'block':'none';
    this.querySelector('span').textContent=body.style.display==='none'?'▼':'▲';
  });
  el.removeAttribute('onclick');
});
</script>

<%@ include file="footer.jsp" %>
