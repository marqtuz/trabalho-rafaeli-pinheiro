document.addEventListener("DOMContentLoaded", () => {

    const form = document.querySelector("#modalOrcamento form");

    form.addEventListener("submit", async (e) => {
        e.preventDefault();

        // Pegando os valores do formulário
        const dados = {
            nome: form.querySelector('input[placeholder="Nome"]').value,
            email: form.querySelector('input[placeholder="E-mail"]').value,
            telefone: form.querySelector('input[placeholder="Telefone"]').value,
            endereco: form.querySelector('input[placeholder="Endereço"]').value,
            cidade: form.querySelector('input[placeholder="Cidade"]').value,
            uf: form.querySelector('input[placeholder="UF"]').value,
            data: form.querySelector('input[type="date"]').value,
            observacoes: form.querySelector("textarea").value
        };

        try {
            const resposta = await fetch("orcamento.php", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify(dados)
            });

            const resultado = await resposta.text();
            alert(resultado);

            form.reset();
        } catch (erro) {
            alert("Erro ao enviar orçamento.");
            console.error(erro);
        }
    });

});

async function carregarOrcamentos() {
    try {
        const resposta = await fetch("orcamento.php");
        const dados = await resposta.json();

        const tbody = document.querySelector("#tabela-orcamentos tbody");
        tbody.innerHTML = "";

        dados.forEach(orc => {

            const situacao = orc.aprovado == 1 ? "Aprovado" : "Não aprovado";
            const textoBotao = orc.aprovado == 1 ? "Desaprovar" : "Aprovar";

            const tr = document.createElement("tr");
            tr.innerHTML = `
                <td>${orc.id}</td>
                <td>${orc.nome}</td>
                <td>${orc.email}</td>
                <td>${orc.telefone}</td>
                <td>${orc.endereco}</td>
                <td>${orc.cidade}</td>
                <td>${orc.uf}</td>
                <td>${orc.data_consulta}</td>
                <td>${orc.observacoes}</td>
                <td>${orc.criado_em}</td>
                <td>${situacao}</td>
                <td><button onclick="alterarAprovacaoOrcamento(${orc.id})">${textoBotao}</button></td>
            `;

            tbody.appendChild(tr);
        });

    } catch (erro) {
        console.error("Erro ao carregar orçamentos:", erro);
    }
}

async function alterarAprovacaoOrcamento(id) {
    try {
        const resposta = await fetch(`alterar_orcamento.php?id=${id}`);
        const resultado = await resposta.text();
        
        alert(resultado);
        
        // Recarrega a tabela de orçamentos
        carregarOrcamentos();
    } catch (erro) {
        console.error("Erro ao alterar aprovação:", erro);
        alert("Erro ao alterar aprovação do orçamento.");
    }
}
