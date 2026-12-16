namespace Haddley.Maths;

page 50100 "Maths Calculator"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Tasks;
    Caption = 'Maths Calculator';

    layout
    {
        area(Content)
        {
            group(Distance)
            {
                Caption = 'Distance between two points';

                field(FromLatitude; FromLatitude)
                {
                    ApplicationArea = All;
                    Caption = 'From latitude';
                    DecimalPlaces = 0 : 6;
                    ToolTip = 'Specifies the latitude of the first point.';

                    trigger OnValidate()
                    begin
                        Calculate();
                    end;
                }
                field(FromLongitude; FromLongitude)
                {
                    ApplicationArea = All;
                    Caption = 'From longitude';
                    DecimalPlaces = 0 : 6;
                    ToolTip = 'Specifies the longitude of the first point.';

                    trigger OnValidate()
                    begin
                        Calculate();
                    end;
                }
                field(ToLatitude; ToLatitude)
                {
                    ApplicationArea = All;
                    Caption = 'To latitude';
                    DecimalPlaces = 0 : 6;
                    ToolTip = 'Specifies the latitude of the second point.';

                    trigger OnValidate()
                    begin
                        Calculate();
                    end;
                }
                field(ToLongitude; ToLongitude)
                {
                    ApplicationArea = All;
                    Caption = 'To longitude';
                    DecimalPlaces = 0 : 6;
                    ToolTip = 'Specifies the longitude of the second point.';

                    trigger OnValidate()
                    begin
                        Calculate();
                    end;
                }
                field(DistanceKm; DistanceKm)
                {
                    ApplicationArea = All;
                    Caption = 'Distance (km)';
                    Editable = false;
                    ToolTip = 'Specifies the distance between the two points.';
                }
            }
            group(Percentage)
            {
                Caption = 'Percentage';

                field(Part; Part)
                {
                    ApplicationArea = All;
                    Caption = 'Part';
                    ToolTip = 'Specifies the part.';

                    trigger OnValidate()
                    begin
                        Calculate();
                    end;
                }
                field(Whole; Whole)
                {
                    ApplicationArea = All;
                    Caption = 'Whole';
                    ToolTip = 'Specifies the whole.';

                    trigger OnValidate()
                    begin
                        Calculate();
                    end;
                }
                field(Percent; Percent)
                {
                    ApplicationArea = All;
                    Caption = 'Percent';
                    Editable = false;
                    ToolTip = 'Specifies the part as a percentage of the whole.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Start with Atlanta to Chicago, and 1 of 8
        FromLatitude := 33.749;
        FromLongitude := -84.388;
        ToLatitude := 41.8781;
        ToLongitude := -87.6298;
        Part := 1;
        Whole := 8;
        Calculate();
    end;

    local procedure Calculate()
    var
        Maths: Codeunit Maths;
    begin
        DistanceKm := Maths.DistanceInKm(FromLatitude, FromLongitude, ToLatitude, ToLongitude);
        Percent := Maths.PercentOf(Part, Whole);
    end;

    var
        FromLatitude: Decimal;
        FromLongitude: Decimal;
        ToLatitude: Decimal;
        ToLongitude: Decimal;
        DistanceKm: Decimal;
        Part: Decimal;
        Whole: Decimal;
        Percent: Decimal;
}
