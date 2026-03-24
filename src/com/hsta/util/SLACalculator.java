package com.hsta.util;

import java.util.Calendar;
import java.util.Date;

/**
 * SLACalculator utility class handles date-related logic for Service Level Agreements.
 */
public class SLACalculator {

    /**
     * Calculates the deadline date based on a start date and resolution hours.
     * @param createdAt Start date (usually when ticket is created)
     * @param resolutionHours Hours allowed for resolution
     * @return The calculated deadline Date
     */
    public static Date calculateDeadline(Date createdAt, int resolutionHours) {
        Calendar cal = Calendar.getInstance();
        cal.setTime(createdAt);
        cal.add(Calendar.HOUR, resolutionHours);
        return cal.getTime();
    }

    /**
     * Checks if the SLA deadline has been passed.
     * @param slaDeadline The deadline to check
     * @return true if current time is after deadline
     */
    public static boolean isBreached(Date slaDeadline) {
        if (slaDeadline == null) return false;
        return new Date().after(slaDeadline);
    }

    /**
     * Calculates how many hours are remaining until the deadline.
     * @param slaDeadline The deadline to check
     * @return Hours remaining (negative if breached)
     */
    public static long getHoursRemaining(Date slaDeadline) {
        if (slaDeadline == null) return 0;
        long diffInMillis = slaDeadline.getTime() - new Date().getTime();
        return diffInMillis / (1000 * 60 * 60);
    }
}
