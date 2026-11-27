import sys


def rodar_simulador():
    print('=' * 60)
    print('SIMULADOR DE DIALOGO - ASSISTENTE DE ACADEMIA (PRP + PDDL)')
    print('=' * 60)
    print('')
    print('[Acao do Agente]: show-welcome-message')
    print('Assistente: Ola! Bem-vindo a Academia. Como posso te ajudar hoje?')

    estado = 'S1'

    while True:
        if estado == 'S1':
            print('')
            print('[Acao do Agente]: start-dialog')
            print('Opcoes disponiveis:')
            print('  1. Montar plano de treino')
            print('  2. Ver informacoes da academia')
            print('  3. Falar com um instrutor')
            user_input = input('\nVoce: ').strip()

            if '1' in user_input or 'treino' in user_input.lower():
                estado = 'S2'
            elif '2' in user_input or 'info' in user_input.lower():
                estado = 'S3'
            elif '3' in user_input or 'instrutor' in user_input.lower():
                estado = 'S4'
            else:
                print('')
                print('[Acao do Agente]: error-treatment')
                print(
                    'Assistente: Desculpe, nao entendi a opcao. Por favor,'
                    ' escolha 1, 2 ou 3.'
                )

        elif estado == 'S2':
            print('')
            print('[Acao do Agente]: start-workout-plan')
            print(
                'Assistente: Excelente! Vamos montar o seu plano de treino'
                ' personalizado.'
            )
            estado = 'S5'

        elif estado == 'S5':
            print('')
            print('[Acao do Agente]: ask-fitness-goal')
            user_input = input(
                'Qual seu objetivo principal? (ex: emagrecimento,'
                ' hipertrofia): '
            ).strip()
            if len(user_input) > 2:
                print(f'Meta registrada: {user_input}')
                estado = 'S6'
            else:
                print('')
                print('[Acao do Agente]: error-treatment')
                print('Assistente: Por favor, informe um objetivo valido.')

        elif estado == 'S6':
            print('')
            print('[Acao do Agente]: ask-experience-level')
            user_input = input(
                'Qual seu nivel de experiencia? (iniciante, intermediario,'
                ' avancado): '
            ).strip()
            if len(user_input) > 2:
                print(f'Nivel registrado: {user_input}')
                estado = 'S7'
            else:
                print('')
                print('[Acao do Agente]: error-treatment')
                print('Assistente: Por favor, informe seu nivel de treino.')

        elif estado == 'S7':
            print('')
            print('[Acao do Agente]: ask-health-restriction')
            user_input = input(
                'Possui alguma restricao de saude ou lesao? (ou digite'
                ' "nenhuma"): '
            ).strip()
            print(f'Restricao registrada: {user_input}')
            estado = 'S8'

        elif estado == 'S8':
            print('')
            print('[Acao do Agente]: call-workout-recommender')
            print('Processando recomendacao com a API de treino...')
            print('Treino recomendado: Divisao ABC Hipertrofia!')
            estado = 'GOAL'

        elif estado == 'S3':
            print('')
            print('[Acao do Agente]: show-gym-info')
            print(
                'Horario de Funcionamento: Segunda a Sexta (06h as 22h) |'
                ' Sabado (08h as 14h).'
            )
            print('   Planos a partir de R$ 89,90/mes.')
            estado = 'GOAL'

        elif estado == 'S4':
            print('')
            print('[Acao do Agente]: trainer-takes-control')
            print('Transferindo o atendimento para o instrutor de plantao...')
            estado = 'GOAL'

        elif estado == 'GOAL':
            print('')
            print('[Acao do Agente]: finish-service -> GOAL')
            print('Atendimento finalizado com sucesso! (Objetivo alcançado)')
            print('=' * 60)
            break


if __name__ == '__main__':
    rodar_simulador()
