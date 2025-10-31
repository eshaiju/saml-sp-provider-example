module Saml
  class ResourceLocator
    def self.call(model, saml_response)
      new(model, saml_response).call
    end

    def initialize(model, saml_response)
      @model = model
      @saml_response = saml_response
    end

    def call
      binding.pry
      email = extract_email
      model.find_or_initialize_by(email: email)
    end

    private

    attr_reader :model, :saml_response

    def extract_email
      # Handle different attribute names based on the IdP
      saml_response.attributes["http://schemas.xmlsoap.org/ws/2005/05/identity/claims/emailaddress"] ||
        saml_response.attributes["email"]
    end
  end
end
