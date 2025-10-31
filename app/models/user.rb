class User < ApplicationRecord
  # keep other devise modules as needed
  devise :database_authenticatable, :registerable, :recoverable,
         :rememberable, :validatable, :saml_authenticatable


  before_validation :set_random_password, on: :create

  # Called by devise_saml_authenticatable on SAML login to find or create user
  def self.from_saml(saml_response)
    # saml_response is a OneLogin::RubySaml::Response-like object
    attrs = saml_response.attributes || {}
    # prefer email attribute; fall back to name_id
    email = attrs["email"] || attrs["mail"] || saml_response.name_id
    user = find_or_initialize_by(email: email)
    # map commonly used attrs if present
    user.first_name ||= attrs["firstName"] || attrs["givenName"]
    user.last_name  ||= attrs["lastName"]  || attrs["sn"]
    # set saml fields
    user.saml_uid = saml_response.name_id if saml_response.respond_to?(:name_id)
    user.saml_session_index = saml_response.sessionindex if saml_response.respond_to?(:sessionindex)
    # If user does not have a password, set a random one (for DB auth fallback)
    if user.encrypted_password.blank?
      user.password = Devise.friendly_token[0, 20]
      # save without running validations that may require other fields
      user.save!(validate: false)
    else
      user.save!(validate: false) if user.changed?
    end
    user
  end

  private

  def set_random_password
    self.password = Devise.friendly_token[0, 20] if password.blank?
  end
end
