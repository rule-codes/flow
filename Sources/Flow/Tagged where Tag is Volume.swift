public import Quantity

extension Tagged::Tagged where Tag == Space::Space.Volume<Space.Physical>, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Time.Duration.Value<Underlying>) -> Flow.Volume.Value<Underlying> {
        Flow.Volume.amount(lhs.underlying / rhs.underlying)
    }
}
