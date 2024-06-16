#!/bin/bash

CAMINHO_APLICACAO="/export/home/sagetr1/scripts_bharqs/Coleta_Resultados"

LISTA_ID=$CAMINHO_APLICACAO"/id"
RESULTADOS_DIR=$CAMINHO_APLICACAO"/RESULTADOS"

if [[ $(pwd) =~ ^/.*/scripts_bharqs$ ]]; then
	for d in $(ls -d "$CAMINHO_APLICACAO"/Coleta_Dados_pas_*); do
		if [[ -d "/$d" ]]; then
			for id in $(cat "$LISTA_ID"); do
				if [[ -f "$d""/RESULT/$id"".csv" ]]; then

					cat "$d""/RESULT/$id"".csv" >> "$RESULTADOS_DIR""/$id"".csv"
					echo "OK: ""$d""/$id"".csv"""

				elif [[ ! -f "$d""/RESULT/$id"".csv" ]]; then
				
					echo "AVISO: ""$d""/RESULT/$id"".csv"" não encontrado."
					
				else
				
					echo "ERRO: Não foi possível verificar o resultado das aplicações."
					exit 1
					
				fi
			done
		fi
	done

else

	echo ""
	echo "ERRO: Navegue até o diretório da aplicação 'scripts_bharqs' antes de executar o script."
	exit 1
	
fi
