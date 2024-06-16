#!/bin/bash
#
# ATENÇÃO: Preencher o arquivo 'CONFIG/id' com o identificador de cada ponto a ser coletado, sendo um por linha.
#
# A aplicação irá coletar os dados dos arquivos que derem match com a expressão da variável 'ARQUIVOS'.
#

source functions.sh
source paths.sh

ARQUIVOS="bhpas_h_20[12]*.dados" # Mesma expressão utilizada pelo comando 'ls'; Considerar apenas o arquivo.

clear

if [[ $(pwd) =~ ^/.*/scripts_bharqs/Coleta_Dados_pas_[0-9][0-9]?$ ]]; then

	echo ""
	echo "Expressão utilizada: $ARQUIVOS"
	echo ""
	echo "Arquivos encontrados: $(ls $CAMINHO_HISTORICO"/"$ARQUIVOS | wc -l)"
	echo ""
	
	read -p "Iniciar coleta (s/n)? " RESPOSTA
	
	case "${RESPOSTA,,}" in		# Converte a 'RESPOSTA' para minúsculo.
	s|sim)
		coleta_dados $ARQUIVOS
		;;
	*)
		exit 1
		;;
	esac

else

	echo ""
	echo "ERRO: Navegue até o diretório da aplicação 'Coleta_Dados_pas_n' antes de executar o script."
	exit 1
	
fi