class Material::Trim < Material
  validates :width, :weight, :composition, absence: true
end
