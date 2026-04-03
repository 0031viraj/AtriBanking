package com.atribanking.util;

import java.util.concurrent.ConcurrentHashMap;

public class LoginLockManager {

    private static ConcurrentHashMap<String,Integer> attempts = new ConcurrentHashMap<>();
    private static ConcurrentHashMap<String,Long> lockTime = new ConcurrentHashMap<>();

    private static final int MAX_ATTEMPT = 3;
    private static final long LOCK_DURATION = 20000;

    private static String key(int empid){
        return String.valueOf(empid);
    }

    public static int loginFail(int empid){
    String k = key(empid);
    int count = attempts.getOrDefault(k,0) + 1;
    attempts.put(k,count);

    int remaining = MAX_ATTEMPT - count;

    if(count >= MAX_ATTEMPT){
        lockTime.put(k,System.currentTimeMillis()+LOCK_DURATION);
        attempts.put(k,0); 
    }

    return Math.max(remaining,0);
}

    
    public static int remainingAttempts(int empid){
    String k = key(empid);
    int count = attempts.getOrDefault(k,0);
    return MAX_ATTEMPT - count;
    }


    public static boolean isLocked(int empid){
        String k = key(empid);

        Long unlock = lockTime.get(k);

        if(unlock==null) return false;

        if(System.currentTimeMillis()>unlock){
            lockTime.remove(k);
            return false;
        }
        return true;
    }

    public static long remaining(int empid){
        String k = key(empid);

        Long unlock = lockTime.get(k);
        if(unlock==null) return 0;
        return Math.max(0,unlock-System.currentTimeMillis());
    }

    public static void success(int empid){
        String k = key(empid);
        attempts.remove(k);
        lockTime.remove(k);
    }
}
