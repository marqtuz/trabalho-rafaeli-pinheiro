document.addEventListener("DOMContentLoaded", () => {
  const form = document.querySelector("#form-contato");

  form.addEventListener("submit", async (e) => {
    e.preventDefault();

    // pegar valores
    const nome = document.querySelector("#nome").value.trim();
    const email = document.querySelector("#email").value.trim();
    const mensagem = document.querySelector("#mensagem").value.trim();

    // enviar para o servidor
    try {
      const resposta = await fetch("contato.php", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ nome, email, mensagem })
      });

      const resultado = await resposta.json();

      if (resultado.status === "ok") {
        alert("Mensagem enviada com sucesso!");
        form.reset();
      } else {
        alert("Erro ao enviar: " + resultado.msg);
      }

    } catch (erro) {
      console.error("Erro:", erro);
      alert("Falha ao enviar a mensagem.");
    }
  });
});

async function carregarContatos() {
    try {
        const resposta = await fetch("contato.php");
        const dados = await resposta.json();

        const tbody = document.querySelector("#tabela-contatos tbody");
        tbody.innerHTML = "";

        dados.forEach(contato => {
            const situacao = contato.aprovado == 1 ? "Aprovado" : "Não aprovado";
            const textoBotao = contato.aprovado == 1 ? "Desaprovar" : "Aprovar";

            const tr = document.createElement("tr");
            tr.innerHTML = `
                <td>${contato.id}</td>
                <td>${contato.nome}</td>
                <td>${contato.email}</td>
                <td>${contato.mensagem}</td>
                <td>${contato.criado_em}</td>
                <td>${situacao}</td>
                <td><button onclick="alterarAprovacaoContato(${contato.id})">${textoBotao}</button></td>
            `;

            tbody.appendChild(tr);
        });

    } catch (erro) {
        console.error("Erro ao carregar contatos:", erro);
    }
}

async function alterarAprovacaoContato(id) {
    try {
        const resposta = await fetch(`alterarContato.php?id=${id}`);
        const resultado = await resposta.text();
        
        alert(resultado);
        
        // Recarrega a tabela de contatos
        carregarContatos();
    } catch (erro) {
        console.error("Erro ao alterar aprovação:", erro);
        alert("Erro ao alterar aprovação do contato.");
    }
}
