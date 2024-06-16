#!/bin/bash

CAMINHO_HISTORICO="/export/home/sagetr1/BHARQS"

PAS_2024=$CAMINHO_HISTORICO"/pas_r_2024_01_18_09_57_54.dados"
PAS_2023=$CAMINHO_HISTORICO"/pas_r_2023_05_25_09_59_15.dados"
#PAS_2022_DEPOIS=$CAMINHO_HISTORICO"pas_r_2022_12_15_09_15_44.dados"
PAS_2022_DEPOIS=$CAMINHO_HISTORICO"/pas_r_2022_01_07_16_51_43.dados"
#PAS_2022_ANTES=$CAMINHO_HISTORICO"/pas_r_2022_03_03_12_35_45.dados"
PAS_2022_ANTES=$CAMINHO_HISTORICO"/pas_r_2022_01_07_16_31_50.dados"
PAS_2021=$CAMINHO_HISTORICO"/pas_r_2021_11_23_16_37_28.dados"
PAS_2020=$CAMINHO_HISTORICO"/pas_r_2020_12_09_15_28_09.dados"
PAS_2019=$CAMINHO_HISTORICO"/pas_r_2019_12_06_09_58_23.dados"
PAS_2018=$CAMINHO_HISTORICO"/pas_r_2018_12_26_10_58_43.dados"
PAS_2017=$CAMINHO_HISTORICO"/pas_r_2017_12_13_10_58_08.dados"
PAS_2016=$CAMINHO_HISTORICO"/pas_r_2016_08_02_16_23_37.dados"

TEMP="./TEMP/temp"
TEMP_ID="./TEMP/id"                          			    # Lista de pontos com contador de linhas
TEMP_ID_BH="./TEMP/id_bhchave"    			                # ID dos pontos concatenado com o bh_chave de cada ponto.
TEMP_BH_CHAVE="./TEMP/bhchave"      			            # bh_chave coletado do arquivo pas.
TEMP_BH_CHAVE_2="./TEMP/bhchave_2"  			            # bh_chave com delimitador.

LISTA_SINAIS="./CONFIG/id"

RESULTADO="./RESULT"