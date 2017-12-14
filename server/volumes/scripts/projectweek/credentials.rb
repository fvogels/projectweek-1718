require 'net/ldap'

require 'projectweek/db'
require 'typecheck'


def authenticate(id:, password:)
  ldap = Net::LDAP.new

  ldap.host = 'ad.ucll.be'
  ldap.port = 389
  ldap.auth id, password
  
  if ldap.bind
    true
  else
    false
  end
end
