class Material::Thread < Material
  validates :weight, :composition, presence: true
  validates :width, absence: true
end
