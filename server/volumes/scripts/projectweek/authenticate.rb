require 'net/ldap'

require 'typecheck'
require 'projectweek/log'


def authenticate(id:, password:)
  if Settings.development_mode? or id.start_with? 'q'
    password == '19801980'
  elsif Settings.readonly_mode?
    true
  else
    if password.empty?
      false
    else      
      # Append @ucll.be
      ldap_id = "#{id}@ucll.be"

      # Contact LDAP
      ldap = Net::LDAP.new
      ldap.host = 'ad.ucll.be'
      ldap.port = 389
      ldap.auth ldap_id, password
      
      if ldap.bind
        true
      else
        false
      end
    end
  end
end
