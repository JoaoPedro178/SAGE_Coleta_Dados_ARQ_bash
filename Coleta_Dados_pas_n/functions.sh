#!/bin/bash

source paths.sh

insere_indice_id() {
	nl "$LISTA_SINAIS" > "$TEMP_ID"
}

remove_carriage_return(){
	sed -i 's/\r$//' "$LISTA_SINAIS"
}

coleta_bh_chave() {

	remove_carriage_return
	insere_indice_id

	################## ANTES DA VIRADA ##################

	for i in $(seq 2016 2022); do
		echo "" > "$TEMP_BH_CHAVE"
		
		case "$i" in
		
		2016)
			CAMINHO_PAS="$PAS_2016"
			ARQUIVO_PAS=${PAS_2016##*/}
			;;
			
		2017)
			CAMINHO_PAS="$PAS_2017"
			ARQUIVO_PAS=${PAS_2017##*/}
			;;
			
		2018)
			CAMINHO_PAS="$PAS_2018"
			ARQUIVO_PAS=${PAS_2018##*/}
			;;
			
		2019)
			CAMINHO_PAS="$PAS_2019"
			ARQUIVO_PAS=${PAS_2019##*/}
			;;
			
		2020)
			CAMINHO_PAS="$PAS_2020"
			ARQUIVO_PAS=${PAS_2020##*/}
			;;
			
		2021)
			CAMINHO_PAS="$PAS_2021"
			ARQUIVO_PAS=${PAS_2021##*/}
			;;
			
		2022)
			CAMINHO_PAS="$PAS_2022_ANTES"
			ARQUIVO_PAS=${PAS_2022_ANTES##*/}
			;;
			
		esac

		while read -r i; do
		
		#	if [[ -f "$CAMINHO_PAS" ]]; then
		#		grep "$i" "$CAMINHO_PAS" | head -1 | awk -F "," '{print ","$4}' >> "$TEMP_BH_CHAVE"
		#	else
		#		echo "ERRO: $CAMINHO_PAS não encontrado !!!"
		#		exit 1
		#	fi
		#
			grep "$i" "$CAMINHO_PAS" | head -1 | awk -F "," '{print ","$4}' >> "$TEMP_BH_CHAVE"

		done < <(cat "$LISTA_SINAIS")

		sed -i '1d' "$TEMP_BH_CHAVE"
		nl "$TEMP_BH_CHAVE" > "$TEMP_BH_CHAVE_2"
		join -j1 "$TEMP_ID" "$TEMP_BH_CHAVE_2" > "$TEMP_ID_BH"
		awk -F " " '{print $2$3}' "$TEMP_ID_BH" > "$TEMP"
		cat "$TEMP" > "./TEMP/$ARQUIVO_PAS"
		
	done

	################## DEPOIS DA VIRADA ##################

	for i in $(seq 2022 2024); do
		echo "" > "$TEMP_BH_CHAVE"
		
		case "$i" in
		2022)
			CAMINHO_PAS="$PAS_2022_DEPOIS"
			ARQUIVO_PAS=${PAS_2022_DEPOIS##*/}
			;;
			
		2023)
			CAMINHO_PAS="$PAS_2023"
			ARQUIVO_PAS=${PAS_2023##*/}
			;;
			
		2024)
			CAMINHO_PAS="$PAS_2024"
			ARQUIVO_PAS=${PAS_2024##*/}
			;;
			
		esac
		
		while read -r i; do
		
		#	if [[ -f "$CAMINHO_PAS" ]]; then
		#		grep "$i" "$CAMINHO_PAS" | head -1 | awk -F "," '{print ","$4}' >> "$TEMP_BH_CHAVE"
		#	else
		#		echo "ERRO: $CAMINHO_PAS não encontrado !!!"
		#		exit 1
		#	fi
			
			grep "$i" "$CAMINHO_PAS" | head -1 | awk -F "," '{print ","$4}' >> "$TEMP_BH_CHAVE"

		done < <(cat "$LISTA_SINAIS")

		sed -i '1d' "$TEMP_BH_CHAVE"
		nl "$TEMP_BH_CHAVE" > "$TEMP_BH_CHAVE_2"
		join -j1 "$TEMP_ID" "$TEMP_BH_CHAVE_2" > "$TEMP_ID_BH" 
		awk -F " " '{print $2$3}' "$TEMP_ID_BH" > "$TEMP" 
		cat "$TEMP" > "./TEMP/$ARQUIVO_PAS"
		
	done

}

coleta_dados(){

	coleta_bh_chave

	while read -r f; do

		ARQUIVO_HISTORICO=${f##*/}
		echo "$ARQUIVO_HISTORICO"
		
		if [[ "$ARQUIVO_HISTORICO" =~ ^bhpas_h_[0-9]{4}_[0-9]{2}_[0-9]{2}\.dados$ ]]; then	#ANTES DA VIRADA
		
			case "$ARQUIVO_HISTORICO" in
			
			bhpas_h_2016_*)
				PAS_TEMPORARIO="./TEMP/"${PAS_2016##*/}
				;;
				
			bhpas_h_2017_*)
				PAS_TEMPORARIO="./TEMP/"${PAS_2017##*/}
				;;
				
			bhpas_h_2018_*)
				PAS_TEMPORARIO="./TEMP/"${PAS_2018##*/}
				;;
				
			bhpas_h_2019_*)
				PAS_TEMPORARIO="./TEMP/"${PAS_2019##*/}
				;;
				
			bhpas_h_2020_*)
				PAS_TEMPORARIO="./TEMP/"${PAS_2020##*/}
				;;
				
			bhpas_h_2021_*)
				PAS_TEMPORARIO="./TEMP/"${PAS_2021##*/}
				;;
				
			bhpas_h_2022_*)
				PAS_TEMPORARIO="./TEMP/"${PAS_2022_ANTES##*/}
				;;
				
			esac
			
			while read -r i; do
			
				ID=${i%%,*}
				BH_CHAVE=${i##*,}
				
				grep ",$BH_CHAVE," "$f" | cut -d, -f1,10 >> "$RESULTADO/$ID".csv
				
			done < <(cat "$PAS_TEMPORARIO")

		elif [[ "$ARQUIVO_HISTORICO" =~ ^bhpas_h_[0-9]{4}-[0-9]{2}-[0-9]{2}\.dados$ ]]; then	#DEPOIS DA VIRADA
			
			case "$ARQUIVO_HISTORICO" in
			
			bhpas_h_2022-*)
				PAS_TEMPORARIO="./TEMP/"${PAS_2022_DEPOIS##*/}
				;;
				
			bhpas_h_2023-*)
				PAS_TEMPORARIO="./TEMP/"${PAS_2023##*/}
				;;
				
			bhpas_h_2024-*)
				PAS_TEMPORARIO="./TEMP/"${PAS_2024##*/}
				;;
				
			esac
			
			while read -r i; do
			
				ID=${i%%,*}
				BH_CHAVE=${i##*,}
				
				grep ",$BH_CHAVE," "$f" | cut -d, -f1,9 >> "$RESULTADO/$ID".csv
				
			done < <(cat "$PAS_TEMPORARIO")
		fi
	done < <(ls $CAMINHO_HISTORICO"/"$1)
}

