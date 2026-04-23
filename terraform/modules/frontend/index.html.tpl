<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>DreamSquad Terraform Challenge</title>

  <style>
    body {
      font-family: Arial, sans-serif;
      background: #F4F6FA;
      margin: 0;
      padding: 0;
      color: #0B1B4D;
    }

    header {
      background: #0B1B4D;
      color: white;
      padding: 20px;
      text-align: center;
      font-size: 22px;
      font-weight: bold;
    }

    .container {
      max-width: 700px;
      margin: 60px auto;
      background: white;
      border-radius: 12px;
      padding: 30px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
      text-align: center;
    }

    h1 {
      color: #0B1B4D;
      margin-bottom: 10px;
    }

    p {
      color: #444;
      font-size: 16px;
      line-height: 1.6;
    }

    .backend-box {
      background: #F4F6FA;
      border: 1px solid #e5e7eb;
      border-radius: 8px;
      padding: 12px;
      margin: 20px 0;
      font-family: monospace;
      font-size: 14px;
      word-break: break-all;
      text-align: left;
    }

    button {
      background: #EF5A8A;
      color: white;
      border: none;
      padding: 14px 24px;
      font-size: 16px;
      border-radius: 8px;
      cursor: pointer;
      transition: 0.2s;
      margin-top: 10px;
    }

    button:hover {
      background: #d94b78;
    }

    #result {
      margin-top: 25px;
      background: #F4F6FA;
      border: 1px solid #e5e7eb;
      padding: 15px;
      border-radius: 8px;
      min-height: 60px;
      text-align: left;
      white-space: pre-wrap;
      font-family: monospace;
    }

    .success {
      color: #0B7A42;
    }

    .error {
      color: #C0392B;
    }

    footer {
      margin-top: 40px;
      text-align: center;
      color: #777;
      font-size: 14px;
    }
  </style>
</head>

<body>
  <header>
    DreamSquad Terraform Challenge
  </header>

  <div class="container">
    <h1>Frontend S3 + Backend ECS</h1>

    <p>
      Esta página foi provisionada automaticamente utilizando Terraform.
    </p>

    <p><strong>Backend endpoint:</strong></p>

    <div class="backend-box">
      ${backend_url}
    </div>

    <button onclick="openBackend()">Testar Backend</button>

    <div id="result">
      Clique no botão para consultar o backend.
    </div>
  </div>

  <footer>
    Infraestrutura provisionada com Terraform
  </footer>

 <script>
  const backendUrl = "${backend_url}";
  const resultBox = document.getElementById("result");

  function openBackend() {
    resultBox.className = "success";
    resultBox.textContent = "Abrindo backend em nova aba...";
    window.open(backendUrl, "_blank");
  }
</script>
</body>
</html>