extension Flow {
    @frozen public enum Volume {}
}

extension Flow.Volume: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 3, time: -1) }
}

extension Flow.Volume {
    public typealias Value<Scalar> = Tagged<Flow.Volume, Scalar>
}
