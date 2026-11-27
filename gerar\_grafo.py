import graphviz

dot = graphviz.Digraph('PolicyGraph', comment='Grafo da Politica de Dialogo', format='png')
dot.attr(rankdir='TB', dpi='300')
dot.attr('node', shape='rectangle', style='filled,rounded', fontname='Helvetica', fontsize='10')

dot.node('S0', 'INICIO (S0)\nAction: show-welcome-message', fillcolor='#D0E1F9', color='#4A90E2', penwidth='2')
dot.node('S1', 'MENU PRINCIPAL (S1)\nAction: start-dialog', fillcolor='#EAECEE', color='#7F8C8D')
dot.node('S2', 'INICIAR TREINO (S2)\nAction: start-workout-plan', fillcolor='#EAECEE', color='#7F8C8D')
dot.node('S5', 'COLETA DE META (S5)\nAction: ask-fitness-goal', fillcolor='#FDFEFE', color='#BDC3C7')
dot.node('S6', 'COLETA DE EXP (S6)\nAction: ask-experience-level', fillcolor='#FDFEFE', color='#BDC3C7')
dot.node('S7', 'COLETA DE SAUDE (S7)\nAction: ask-health-restriction', fillcolor='#FDFEFE', color='#BDC3C7')
dot.node('S8', 'RECOMENDADOR (S8)\nAction: call-workout-recommender', fillcolor='#FCF3CF', color='#F1C40F')
dot.node('S3', 'INFORMACOES (S3)\nAction: show-gym-info', fillcolor='#FDFEFE', color='#BDC3C7')
dot.node('S4', 'INSTRUTOR HUMANO (S4)\nAction: trainer-takes-control', fillcolor='#E8DAEF', color='#8E44AD')
dot.node('SQT”‰Ë	ÕUSQS•ÈHT”“×Xİ[Ûˆ\œ›Ü‹]™X]Y[	Ëš[ÛÛÜIÈÑQ‘	ËÛÛÜIÈÑMÍÌĞÉË[ÚYIÌ‰ÊB™İ››ÙJ	ÑÓĞS	Ë	ÓĞ’‘UU“ÈSĞSĞQÈ
ÊWXİ[Ûˆš[š\Ú\Ù\šXÙIËš[ÛÛÜIÈÑQ‘‰ËÛÛÜIÈÌĞQMŒ	Ë[ÚYIÌ‰ÊB‚™İ™YÙJ	ÔÌ	Ë	ÔÌIËX™[IÚ[šXÚX\‰ÊB™İ™YÙJ	ÔÌIË	ÔÌ‰ËX™[IÛÜØ[ÈNˆ™Z[›ÉÊB™İ™YÙJ	ÔÌIË	ÔÌÉËX™[IÛÜØ[Èˆ[™›ÉÊB™İ™YÙJ	ÔÌIË	ÔÍ	ËX™[IÛÜØ[ÈÎˆ[œİ]Ü‰ÊB™İ™YÙJ	ÔÌIË	ÔÔU%"rÂÆ&VÃÒvVçG&F–çfÆ–Fr¦F÷BæVFvR‚u3"rÂu3RrÂÆ&VÃÒv6öæf—&Ö"r¦F÷BæVFvR‚u3RrÂu3brÂÆ&VÃÒv–æf÷&Ö÷RÖWFr¦F÷BæVFvR‚u3RrÂu5ôU%"rÂÆ&VÃÒvW'&òr¦F÷BæVFvR‚u3brÂu3rrÂÆ&VÃÒv–æf÷&Ö÷Ræ—fVÂr¦F÷BæVFvR‚u3brÂu5ôU%"rÂÆ&VÃÒvW'&òr¦F÷BæVFvR‚u3rrÂu3‚rÂÆ&VÃÒv–æf÷&Ö÷R&W7G&–6òr¦F÷BæVFvR‚u3rrÂu5ôU%"rÂÆ&VÃÒvW'&òr¦F÷BæVFvR‚u3‚rÂttôÂrÂÆ&VÃÒw7V6W76ò&V6öÖVæF6òr¦F÷BæVFvR‚u3‚rÂu3BrÂÆ&VÃÒvfÆ†&V6öÖVæF6òr¦F÷BæVFvR‚u32rÂu3rÂÆ&VÃÒwföÇF"ÖVçRr¦F÷BæVFvR‚u32rÂttôÂrÂÆ&VÃÒvVæ6W'&"r¦F÷BæVFvR‚u3BrÂttôÂrÂÆ&VÃÒvFVæF–ÖVçFò6öæ6ÇV–Fòr¦F÷BæVFvR‚u5ôU%"rÂu3rÂÆ&VÃÒw&WF÷&æ"6öçFW‡FòrÂ7G–ÆSÒvF6†VBrÂ6öÆ÷#Òr4SsD342r ¦F÷Bç&VæFW"‚wöÆ–7•öw&‚rÂ6ÆVçWÔfÇ6R§&–çB‚tw&fòvW&Fò6öÒ7V6W76òr 