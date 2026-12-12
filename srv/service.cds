// Versão recriada mínima para portfólio (código original estava no BTP Trial expirado).
using gestao.ativos as db from '../db/schema';

service AtivosService {
  entity Ativos as projection on db.Ativos;
}
