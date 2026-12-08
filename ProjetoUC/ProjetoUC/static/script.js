// Variável global para armazenar qual unidade está selecionada no momento
let unidadeAtual = "";

// Função para abrir a Tela 2 (Detalhes)
function verDetalhes(nomeUnidade) {
    unidadeAtual = nomeUnidade;
    document.getElementById('detalhe-nome-unidade').innerText = nomeUnidade;
    
    document.getElementById('tela-listagem').classList.add('hidden');
    document.getElementById('tela-detalhes').classList.remove('hidden');
}

// Função para voltar para a Tela 1 (Listagem)
function voltarParaListagem() {
    document.getElementById('tela-detalhes').classList.add('hidden');
    document.getElementById('tela-listagem').classList.remove('hidden');
}

// Função para abrir a Tela 3 (Formulário)
function abrirFormulario() {
    document.getElementById('form-nome-unidade').innerText = unidadeAtual;
    document.getElementById('tela-detalhes').classList.add('hidden');
    document.getElementById('tela-formulario').classList.remove('hidden');
}

// Função para cancelar o formulário e voltar para os detalhes da unidade
function cancelarFormulario() {
    document.getElementById('tela-formulario').classList.add('hidden');
    document.getElementById('tela-detalhes').classList.remove('hidden');
}

// Função executada ao clicar no botão de enviar do formulário
function enviarDados(event) {
    event.preventDefault(); // Impede que a página recarregue
    
    // Alerta simulando a gravação no banco de dados
    alert("Sucesso! Comunicação gravada simuladamente com Status: 0 (Em Análise) e Data/Hora atual do sistema.");
    
    // Limpa os campos preenchidos do formulário
    document.getElementById('meuFormulario').reset();
    
    // Redireciona o usuário de volta para a tela de detalhes
    cancelarFormulario();
}