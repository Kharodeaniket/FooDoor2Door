package OTPUtil;

import java.util.Random;

public class OTPUtil {

    private static final Random random = new Random();

    public static int generateOTP() {
        // Generates a random number between 100000 and 999999
        return 100000 + random.nextInt(900000);
    }
}