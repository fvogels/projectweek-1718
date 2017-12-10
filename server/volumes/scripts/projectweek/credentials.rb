require 'projectweek/db'


def verify_credentials(id:, password:)
    begin
        Database::verify_password(id: id, password: password)
    rescue Database::UnknownStudentError
        false
    end
end
