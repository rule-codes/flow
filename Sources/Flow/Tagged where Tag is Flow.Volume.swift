public import Quantity

extension Tagged::Tagged where Tag == Flow.Volume, Underlying: Numeric {
    /// The volume this flow carries in `rhs`.
    @inlinable
    public static func * (lhs: Self, rhs: Time.Duration.Value<Underlying>) -> Space::Space.Volume<Space.Physical>.Value<Underlying> {
        Space::Space.Volume<Space.Physical>.amount(lhs.underlying * rhs.underlying)
    }
}
