function PtCloud_int = AxisTranslation(PtCloud_int, x_min, y_min, z_min)

    PtCloud_int(:,1) = PtCloud_int(:,1) - x_min+1;

    PtCloud_int(:,2) = PtCloud_int(:,2) - y_min+1;

    PtCloud_int(:,3) = PtCloud_int(:,3) - z_min+1;

end