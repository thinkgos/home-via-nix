{
  config,
  lib,
  pkgs,
  ...
}:
{
  mysql_dump_structure_contents = {
    name = "dumping structure and contents";
    command = "mysqldump -u{{user}} -p{{password}} --single-transaction --set-gtid-purged=OFF --databases {{db}} --routines --triggers --events ./db_$(date +%Y%m%d%H%M%S).sql";
    arguments = [
      {
        name = "user";
        default_value = "root";
        description = "User for login if not current user";
      }
      {
        name = "password";
        default_value = "123456";
        description = "Password to use when connecting to server";
      }
      {
        name = "db";
        default_value = "db1";
        description = "specific databases";
      }
    ];
    tags = [
      "mysql"
    ];
    description = "dumping structure and contents";
  };
}
