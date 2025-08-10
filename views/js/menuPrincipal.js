

// SweetAlert2 CDN 
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

  const params = new URLSearchParams(window.location.search);

  if (params.has('success')) {
    const success = params.get('success');
    if (success === 'login_exitoso') {
      Swal.fire({
        icon: 'success',
        title: 'Bienvenido',
        text: 'Inicio de sesión exitoso',
        timer: 2000,
        showConfirmButton: false
      });
      // Limpia la URL para que no repita el mensaje si se refresca
      window.history.replaceState({}, document.title, window.location.pathname);
    }
       

  }
  

  


    