class ColesBuildId < ApplicationRecord
  validates :value, presence: true
  validate :only_one_record

  private

  def only_one_record
    if ColesBuildId.count >= 1 && !persisted?
      errors.add(:value, "There can only be one Coles Build ID")
    end
  end
end
