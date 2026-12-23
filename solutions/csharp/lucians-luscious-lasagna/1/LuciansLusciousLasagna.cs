class Lasagna
{
    public int ExpectedMinutesInOven() {
        return 40;
    }

    // TODO: define the 'RemainingMinutesInOven()' method
    public int RemainingMinutesInOven(int passage) {
        return ExpectedMinutesInOven() - passage; 
    }

    public int PreparationTimeInMinutes(int layer) {
        return 2 * layer;
    }

    public int ElapsedTimeInMinutes(int layer, int passage) {
        return PreparationTimeInMinutes(layer) + passage;
    }

    // TODO: define the 'PreparationTimeInMinutes()' method

    // TODO: define the 'ElapsedTimeInMinutes()' method
}
