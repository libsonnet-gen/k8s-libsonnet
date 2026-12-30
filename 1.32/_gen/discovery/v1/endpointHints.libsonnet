{
  local d = (import 'doc-util/main.libsonnet'),
  '#':: d.pkg(name='endpointHints', url='', help='"EndpointHints provides hints describing how an endpoint should be consumed."'),
  '#mapForZones':: d.fn(help='"forZones indicates the zone(s) this endpoint should be consumed by to enable topology aware routing."\n\n**Note:** This function maps each element using the provided function', args=[d.arg(name='f', type=d.T['function'])]),
  mapForZones(f): { forZones: std.map(f, super.forZones) },
  '#mapForZonesByName':: d.fn(help='"forZones indicates the zone(s) this endpoint should be consumed by to enable topology aware routing."\n\n**Note:** This function maps the element matching name using the provided function', args=[d.arg(name='name', type=d.T.string), d.arg(name='transformFunc', type=d.T['function'])]),
  mapForZonesByName(name, transformFunc): { forZones: [if c.name == name then transformFunc(c) else c for c in super.forZones] },
  '#withForZones':: d.fn(help='"forZones indicates the zone(s) this endpoint should be consumed by to enable topology aware routing."', args=[d.arg(name='forZones', type=d.T.array)]),
  withForZones(forZones): { forZones: if std.isArray(v=forZones) then forZones else [forZones] },
  '#withForZonesMixin':: d.fn(help='"forZones indicates the zone(s) this endpoint should be consumed by to enable topology aware routing."\n\n**Note:** This function appends passed data to existing values', args=[d.arg(name='forZones', type=d.T.array)]),
  withForZonesMixin(forZones): { forZones+: if std.isArray(v=forZones) then forZones else [forZones] },
  '#mixin': 'ignore',
  mixin: self,
}
