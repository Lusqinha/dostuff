class Announcement < ApplicationRecord
  belongs_to :tag
  belongs_to :user

  enum periodicity: { diariamente: 0, semanalmente: 1, quinzenalmente: 2, mensalmente: 3, anualmente: 4 }
end
