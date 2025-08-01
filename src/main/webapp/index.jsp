<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Calculadora con java</title>
 
   <style>
   
       
     body {
         background-image: url('https://wallpapercave.com/wp/wp8594945.jpg');
    background-size: cover;           
    background-position: center;      
    background-repeat: no-repeat;    
    margin: 0;
    padding: 0;
      font-family: Arial;
    
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }
        .contenedor{
       display:flex;
       flex-direction: column;
       justify-content: center;
       align-items: center;
       height: 200px;
       border: 1px solid #ccc;
       padding: 20px;
        }
        
        
    .calc {
      background: #222;
      padding: 20px;
      border-radius: 10px;
      box-shadow: 0 0 10px black;
      width: 250px;
    }
    .pantalla {
      width: 94%;
      height: 40px;
      font-size: 20px;
      margin-bottom: 10px;
      text-align: right;
      padding: 5px;
    }
    .botones {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 10px;
    }
    button {
      padding: 15px;
      font-size: 18px;
      border: none;
      border-radius: 5px;
      background: #444;
      color: white;
      cursor: pointer;
    }
    button:hover {
      background: #666;
    }
    button.equal {
      background: #007bff;
    }
    button.clear {
      background: #dc3545;
    }
      button.delete {
      background: #ffc107;
    }
    .footer-text {
            text-align: center;
            color: white;
            font-family: sans-serif;
            margin-top: 10px;
        }

        .footer-text h1 {
            margin: 5px 0 0 0;
            font-size: 24px;
        }

        .footer-text h2 {
            margin: 5px 0;
            font-size: 16px;
            font-weight: normal;
        }
    
  </style>

    
    
    </head>

    <body>
      
  
  <form action="CalculadoraServelet" method="post" id="form">
     
   <div class="footer-text">  
       <h1>Calculadora</h1>
       <h2>Hecho con java</h2>
   </div>
    <p id="resultado"></p>
    
 <input type="text" name="expresion" class="pantalla" id="pantalla" readonly />
   <div class="botones">
  
      <button type="button" onclick="agregar('7')">7</button>
      <button type="button" onclick="agregar('8')">8</button>
      <button type="button" onclick="agregar('9')">9</button>
      <button type="button" onclick="agregar('/')">/</button>

      <button type="button" onclick="agregar('4')">4</button>
      <button type="button" onclick="agregar('5')">5</button>
      <button type="button" onclick="agregar('6')">6</button>
      <button type="button" onclick="agregar('*')">*</button>

      <button type="button" onclick="agregar('1')">1</button>
      <button type="button" onclick="agregar('2')">2</button>
      <button type="button" onclick="agregar('3')">3</button>
      <button type="button" onclick="agregar('-')">-</button>

      <button type="button" onclick="agregar('0')">0</button>
      <button type="button" onclick="agregar('.')">.</button>
      
      <button type="button" onclick="limpiar()" class="clear">C</button>
      <button type="button" onclick="agregar('+')">+</button>
    
      <button type="button" onclick="agregar('(')">(</button>
      <button type="button" onclick="agregar(')')">)</button>
      
      
  
           
          <button type="button" onclick="borrar()" class="delete">←</button>
          
      <button type="button" onclick="enviarExpresion()" class="equal">=</button>

 
      
     
    </div>
  </form>

  <script>
  function agregar(valor) {
    document.getElementById('pantalla').value += valor;
  }

  function limpiar() {
    document.getElementById('pantalla').value = '';
    document.getElementById('resultado').innerText = '';
  }

  function borrar() {
    let pantalla = document.getElementById('pantalla');
    pantalla.value = pantalla.value.slice(0, -1);
  }

   function enviarExpresion() {
    const expresion = document.getElementById('pantalla').value;

    fetch('CalculadoraServelet', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded'
      },
      body: 'expresion=' + encodeURIComponent(expresion)
    })
    .then(response => response.text())
    .then(data => {
      document.getElementById('pantalla').value = data; 
    })
    .catch(error => {
      document.getElementById('pantalla').value = "Error";
    });
  }
  document.addEventListener('keydown', function(event) {
    const pantalla = document.getElementById('pantalla');

    
    const teclasPermitidas = [
      '0', '1', '2', '3', '4', '5', '6', '7', '8', '9',
      '+', '-', '*', '/', '.','(', ')'
    ];

    
    if (event.key === 'Enter') {
      event.preventDefault();
      enviarExpresion();
      return;
    }

    
    if (event.key === 'Backspace') {
      event.preventDefault();
      borrar();
      return;
    }

    
    if (!teclasPermitidas.includes(event.key)) {
      event.preventDefault();
    } else {
      pantalla.value += event.key;
      event.preventDefault(); 
    }});
    
    
    
</script>

  </script>
    </body>
</html>
