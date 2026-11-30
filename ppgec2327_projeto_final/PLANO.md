# Projeto Final

## O que precisa ser feito?

Uma apresentação de slides contendo detalhes do desenvolvimento de um modelo de
*Machine Learning* aplicado a dados geológicos ou geofísicos (sísmica real, perfis
de poço ou dados sísmicos).

Utilize o mesmo template de `apresentacao_DCNN`.

## Detalhamento

O projeto desenvolvido está no diretório `/petrogeo/home/raphaelrds/Github/diffsep`.

Este projeto tem como motivação os artigos que tratam da separação de difrações
em dados sísmicos. Esse problema já foi abordado com técnicas de *Deep Learning*,
como se pode observar nos artigos da pasta
`/petrogeo/home/raphaelrds/Documentos/ARTIGOS`.

O projeto **diffsep** é uma reprodução melhorada do artigo
`2024_Conditional_Denoising_Diffusion_Probabilistic_Model_for_Seismic_Diffraction_Separation_and_Imaging.pdf`,
que propõe um modelo de difusão condicional para separar difrações em dados
sísmicos.

## Estrutura da apresentação

1. **Introdução**
   - Contextualização do problema de separação de difrações em dados sísmicos.
   - Motivação para o uso de técnicas de *Deep Learning*.

2. **Revisão de Literatura**
   - Resumo dos artigos relevantes encontrados na pasta
     `/petrogeo/home/raphaelrds/Documentos/ARTIGOS`.
   - Destaque para o artigo
     `2024_Conditional_Denoising_Diffusion_Probabilistic_Model_for_Seismic_Diffraction_Separation_and_Imaging.pdf`.

3. **Metodologia**
   - Descrição do modelo de difusão condicional utilizado.
   - Explicação do processo de treinamento e validação do modelo.
   - Melhorias em relação ao artigo original, concentradas principalmente na
     geração dos dados de treinamento da rede:
     - As difrações passam a ter significado físico (difrações mais atrasadas
       no tempo são mais abertas);
     - Normalização da seção sísmica de entrada;
     - Variação da distância entre traços nos dados de treinamento.

4. **Resultados**
   - `marine-geom-co100_difracoes_cddpm`
   - Dado BP
   - Pluto
   - Viking Graben

5. **Conclusões**
   - **Considerações finais**
     - ...
   - **Trabalhos futuros**
     - Gerar rótulos de difrações em dados sísmicos reais com filtros no
       domínio da frequência.
     - *Data augmentation* com *patches* de difrações presentes em dados
       sísmicos reais.
