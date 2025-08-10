document.addEventListener('DOMContentLoaded', function () {
  const urlParams = new URLSearchParams(window.location.search);
  const error = urlParams.get('error');
  console(error);
  if (error) {
    let mensaje = '';
    switch (error) {
      case 'CI':
        mensaje = 'La contraseña es incorrecta';
        break;
      case 'NE':
        mensaje = 'El usuario no existe';
        break;
      case 'IN':
        mensaje = 'El usuario está inactivo. Consulte con su administrador';
        break;
      case 'token_expirado':
        mensaje = 'Tu sesión ha expirado. Por favor, vuelve a iniciar sesión.';
        break;
      case 'token_error':
        mensaje = 'Hubo un problema con tu sesión. Intenta nuevamente.';
        break;
    }
 
    if (mensaje !== '') {
      Swal.fire({
        icon: 'error',
        title: 'Error',
        text: mensaje,
        confirmButtonColor: '#d33'
      });
    }
  }
});
