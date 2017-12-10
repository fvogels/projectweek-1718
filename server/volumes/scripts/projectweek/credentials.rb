require 'projectweek/db'
require 'typecheck'


def authenticate(id:, password:)
    typecheck do
        assert id: string, password: string
    end

    begin
        Database::verify_password(id: id, password: password)
    rescue Database::UnknownStudentError
        nil
    end
end
