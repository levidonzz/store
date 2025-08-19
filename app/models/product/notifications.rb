module Product::Notifications extend ActiveSupport::Concern
  included do
    has_many :subscribers, dependent: destroy
    after_update_commit :notify
  end
end
