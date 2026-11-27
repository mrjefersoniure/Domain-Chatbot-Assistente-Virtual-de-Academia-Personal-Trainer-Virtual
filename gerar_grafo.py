import graphviz

dot = graphviz.Digraph(
    'PolicyGraph', comment='Grafo da Politica de Dialogo', format='png'
)
dot.attr(rankdir='TB', dpi='300')
dot.attr(
    'node',
    shape='rectangle',
    style='filled,rounded',
    fontname='Helvetica',
    fontsize='10',
)

dot.node(
    'S0',
    'INICIO (S0)\nAction: show-welcome-message',
    fillcolor='#D0E1F9',
    color='#4A90E2',
    penwidth='2',
)
dot.node(
    'S1',
    'MENU PRINCIPAL (S1)\nAction: start-dialog',
    fillcolor='#EAECEE',
    color='#7F8C8D',
)
dot.node(
    'S2',
    'INICIAR TREINO (S2)\nAction: start-workout-plan',
    fillcolor='#EAECEE',
    color='#7F8C8D',
)
dot.node(
    'S5',
    'COLETA DE META (S5)\nAction: ask-fitness-goal',
    fillcolor='#FDFEFE',
    color='#BDC3C7',
)
dot.node(
    'S6',
    'COLETA DE EXP (S6)\nAction: ask-experience-level',
    fillcolor='#FDFEFE',
    color='#BDC3C7',
)
dot.node(
    'S7',
    'COLETA DE SAUDE (S7)\nAction: ask-health-restriction',
    fillcolor='#FDFEFE',
    color='#BDC3C7',
)
dot.node(
    'S8',
    'RECOMENDADOR (S8)\nAction: call-workout-recommender',
    fillcolor='#FCF3CF',
    color='#F1C40F',
)
dot.node(
    'S3',
    'INFORMACOES (S3)\nAction: show-gym-info',
    fillcolor='#FDFEFE',
    color='#BDC3C7',
)
dot.node(
    'S4',
    'INSTRUTOR HUMANO (S4)\nAction: trainer-takes-control',
    fillcolor='#E8DAEF',
    color='#8E44AD',
)
dot.node(
    'S_ERR',
    'TRATAMENTO DE ERRO\nAction: error-treatment',
    fillcolor='#FADBD8',
    color='#E74C3C',
    penwidth='2',
)
dot.node(
    'GOAL',
    'OBJETIVO ALCANCADO (G)\nAction: finish-service',
    fillcolor='#D4EFDF',
    color='#27AE60',
    penwidth='2',
)

dot.edge('S0', 'S1', label='iniciar')
dot.edge('S1', 'S2', label='opcao 1: treino')
dot.edge('S1', 'S3', label='opcao 2: info')
dot.edge('S1', 'S4', label='opcao 3: instrutor')
dot.edge('S1', 'S_ERR', label='entrada invalida')
dot.edge('S2', 'S5', label='confirmar')
dot.edge('S5', 'S6', label='informou meta')
dot.edge('S5', 'S_ERR', label='erro')
dot.edge('S6', 'S7', label='informou nivel')
dot.edge('S6', 'S_ERR', label='erro')
dot.edge('S7', 'S8', label='informou restricao')
dot.edge('S7', 'S_ERR', label='erro')
dot.edge('S8', 'GOAL', label='sucesso recomendacao')
dot.edge('S8', 'S4', label='falha recomendacao')
dot.edge('S3', 'S1', label='voltar menu')
dot.edge('S3', 'GOAL', label='encerrar')
dot.edge('S4', 'GOAL', label='atendimento concluido')
dot.edge('S_ERR', 'S1', label='retornar contexto', style='dashed', color='#E74C3C')

dot.render('policy_graph', cleanup=False)
print('Grafo gerado com sucesso em policy_graph.png!')
