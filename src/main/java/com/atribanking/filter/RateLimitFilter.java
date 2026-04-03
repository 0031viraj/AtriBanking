
package com.atribanking.filter;

import com.atribanking.model.User;
import io.github.bucket4j.Bucket;
import io.github.bucket4j.Bandwidth;
import java.io.IOException;
import java.time.Duration;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Component;

@Component
public class RateLimitFilter implements Filter {

    private final Map<String, Bucket> cache = new ConcurrentHashMap<>();

    private Bucket createNewBucket() {
        return Bucket.builder()
                .addLimit(Bandwidth.simple(10, Duration.ofMinutes(1))) // 20 requests/min
                .build();
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        // Apply only on POST methods
        if ("POST".equalsIgnoreCase(req.getMethod())) {

            String key = getClientKey(req);

            Bucket bucket = cache.computeIfAbsent(key, k -> createNewBucket());
            long availableTokens = bucket.getAvailableTokens(); // remaining tokens
            res.setHeader("X-Rate-Limit-Remaining", String.valueOf(availableTokens));
            if (bucket.tryConsume(1)) {
                chain.doFilter(request, response);
            } else {
                res.setStatus(429);
                res.getWriter().write("Too many requests. Try again later.");
            }
        } else {
            chain.doFilter(request, response);
        }
    }

    private String getClientKey(HttpServletRequest request) {
        HttpSession session = request.getSession(false);

        if (session != null && session.getAttribute("LOGGED_IN_USER") != null) {
            User user = (User) session.getAttribute("LOGGED_IN_USER");
            return "USER_" + user.getEmpid();
        }

        // fallback to IP
        return request.getRemoteAddr();
    }
}