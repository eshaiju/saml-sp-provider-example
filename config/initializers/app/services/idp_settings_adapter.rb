class IdpSettingsAdapter
  def self.settings(_idp_entity_id)
    {
      assertion_consumer_service_url: "http://localhost:3000/users/saml/auth",
      issuer: "http://localhost:3000/users/saml/metadata",
      idp_entity_id: ENV["SAML_IDP_ENTITY_ID"],
      idp_sso_target_url: ENV["SAML_IDP_SSO_SERVICE_URL"],
      idp_cert: ENV["SAML_IDP_CERT"],
      name_identifier_format: "urn:oasis:names:tc:SAML:1.1:nameid-format:emailAddress",
      authn_context: "",
      assertion_consumer_service_binding: "urn:oasis:names:tc:SAML:2.0:bindings:HTTP-POST"
    }
  end
end
