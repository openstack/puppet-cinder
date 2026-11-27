# the available disk geometries
type Cinder::Disk_geometry = Variant[Openstacklib::ServiceDefault, Enum['512','512e','4k']]
