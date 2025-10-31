class Users::SamlSessionsController < Devise::SamlSessionsController
  def create
    saml_response = OneLogin::RubySaml::Response.new(params[:SAMLResponse])

    resource = User.find_or_initialize_by(email: saml_response.attributes["http://schemas.xmlsoap.org/ws/2005/05/identity/claims/emailaddress"])
    resource.update!(email: saml_response.attributes["http://schemas.xmlsoap.org/ws/2005/05/identity/claims/emailaddress"]) if resource.new_record?
    set_flash_message!(:notice, :signed_in)
    sign_in(resource_name, resource)
    redirect_to after_sign_in_path_for(resource)
  end
end
