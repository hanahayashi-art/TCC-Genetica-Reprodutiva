# Pipeline de análise

O pipeline transforma um conjunto de variantes em uma tabela consolidada.

1. Normalizar os dados de entrada.
2. Cruzar variantes com o ClinVar e o DNABrasil.
3. Consultar frequências populacionais no gnomAD.
4. Cruzar os resultados com o ABRAOM.
5. Aplicar os critérios de inclusão e exclusão.
6. Realizar as análises estatísticas predefinidas.

Todas as etapas devem registrar a versão dos bancos consultados e a data da consulta.
