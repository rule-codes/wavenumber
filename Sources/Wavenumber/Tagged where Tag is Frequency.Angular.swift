public import Quantity

extension Tagged::Tagged where Tag == Frequency.Angular, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Velocity.Value<Underlying>) -> Wavenumber.Value<Underlying> {
        Wavenumber.amount(lhs.underlying / rhs.underlying)
    }
}
