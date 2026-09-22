class Material::Fabric < Material
  validates :composition, presence: true
  validates :width, :weight, numericality: { greater_than: 0 }
end
