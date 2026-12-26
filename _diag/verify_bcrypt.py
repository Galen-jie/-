import bcrypt

h = b"$2b$10$5LGcLcMCVtOP3ZpEaXNcS.cI8FL9JhmDL5kxfEtLPrc9rqAqJsmXu"
print(bcrypt.checkpw(b"Admin@123456", h))
