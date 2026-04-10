package com.leave.util;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

/**
 * HibernateUtil – provides a single, application-wide SessionFactory.
 *
 * Usage:
 *   Session session = HibernateUtil.getSessionFactory().openSession();
 */
public class HibernateUtil {

    private static final SessionFactory SESSION_FACTORY;

    static {
        try {
            // Loads hibernate.cfg.xml from the classpath
            SESSION_FACTORY = new Configuration()
                    .configure("hibernate.cfg.xml")
                    .buildSessionFactory();
        } catch (Exception ex) {
            System.err.println("SessionFactory creation failed: " + ex.getMessage());
            throw new ExceptionInInitializerError(ex);
        }
    }

    /** Returns the singleton SessionFactory. */
    public static SessionFactory getSessionFactory() {
        return SESSION_FACTORY;
    }

    /** Call once on application shutdown (e.g., ServletContextListener). */
    public static void shutdown() {
        if (SESSION_FACTORY != null && !SESSION_FACTORY.isClosed()) {
            SESSION_FACTORY.close();
        }
    }
}
