public enum Wavenumber {}

extension Wavenumber: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1) }
}

extension Wavenumber {
    public typealias Value<Scalar> = Tagged<Wavenumber, Scalar>
}
