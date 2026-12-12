// Versão recriada mínima para portfólio (código original estava no BTP Trial expirado).
namespace gestao.ativos;

entity Ativos {
  key ID : UUID;
  numero : String;
  area : String;
  responsavel : String;
  localizacao : String;
}
