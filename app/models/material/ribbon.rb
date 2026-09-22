class Material::Ribbon < Material
  validates :width, :composition, presence: true
  validates :weight, absence: true
end
