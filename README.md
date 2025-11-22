# quiz_bloc

Comparativo: Riverpod vs BLoC

Performance:
Ambos oferecem alta performance e gerenciamento eficiente de estado, mas o Riverpod tende a ser mais leve por não exigir Streams ou boilerplate adicional.

Testabilidade:
BLoC é extremamente testável por ser baseado em Streams e possuir uma separação rígida de camadas. Riverpod também é  testável, porém com uma configuração mais simples e menos código.

Reatividade:
Riverpod oferece reatividade mais intuitiva, com atualização automática apenas dos widgets que dependem daquele provider. No BLoC, a reatividade acontece via Streams e BlocBuilder, exigindo mais estrutura.

Curva de aprendizado:
Riverpod tem curva de aprendizado menor e sintaxe mais enxuta. BLoC é mais verboso e exige entendimento profundo de eventos/estados, mas oferece uma separação de responsabilidades muito clara. Apesar disso, por ter feito outros projetos com Bloc, creio que consegui ter um entendimento melhor de Bloc, em comparativo com o Mobx, que é o que uso atualmente.
