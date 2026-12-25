# Ataques
## Fases
1. **Antecipação:** recua e carrega; desloca o peso.
2. **Ativa:** cadeia cinética em sequência: pés, quadril, tronco, ombro, cotovelo, mão ou arma.
3. **Recuperação:** frear o membro exige torque e tempo. Arma pesada recupera mais devagar.

## Impacto
- Velocidade na ponta: `v = omega * r` (some a velocidade do corpo).
- Massa reduzida: `mr = m_ef*M / (m_ef+M)`.
- Impulso: `J = (1+e) * mr * v_rel` na direção da normal.
- Alvo: `dv = J/M`; atacante: `-J/m_atacante`; rotação: `dw = I⁻¹ (r × J)`.
- Energia dissipada: `0,5*mr*v_rel²*(1-e²)`. Use para escalar dano e efeitos.
- Haste presa na ponta: `I = m*L²/3`.

Pontos de partida aproximados (ajuste em teste): soco 5-10 m/s com massa efetiva 2-5 kg; chute 8-14 m/s com 4-9 kg.

## Detecção
- Faça sweep do volume da arma entre a pose anterior e a atual, subdividindo arcos rápidos.
- Um acerto por alvo em cada ataque.
- Bloqueio ou parede devolvem impulso e interrompem o golpe.

## Projéteis e NPC
- Ângulo para acertar (x, y) com velocidade v: `tan = (v² ∓ sqrt(v⁴ - g(g x² + 2 y v²))) / (g x)`; raiz negativa = sem alcance.
- Alvo móvel: estime o tempo de voo, preveja a posição e repita 3 a 5 vezes.
- NPC escolhe o golpe pelo alcance e pelo tempo de antecipação, com erro e tempo de reação configuráveis.
