CREATE USER IF NOT EXISTS 'worker'@'localhost' IDENTIFIED BY 'password' PASSWORD EXPIRE;

CREATE USER IF NOT EXISTS 'manager'@'192.168.65.1' IDENTIFIED BY 'password' PASSWORD EXPIRE;

CREATE USER IF NOT EXISTS 'analyst'@'%' IDENTIFIED BY 'password' PASSWORD EXPIRE;

SELECT host, user, password_expired
FROM mysql.user;

ALTER USER 'manager'@'192.168.65.1' IDENTIFIED BY 'NewPassword';

ALTER USER 'analyst'@'%' IDENTIFIED BY 'NewPassword';

# ALTER USER USER() IDENTIFIED BY 'NewPassword';

DROP USER IF EXISTS 'worker'@'localhost';

DROP USER IF EXISTS 'manager'@'192.168.65.1';

DROP USER IF EXISTS 'analyst'@'%';
