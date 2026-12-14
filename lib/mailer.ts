// coded by arxenova social
import nodemailer from "nodemailer";

// Direct IP avoids intermittent DNS EBUSY errors on Netlify/AWS.
const SMTP_HOST = process.env.SMTP_HOST!;
const SMTP_PORT = 465;
const SMTP_PASS = process.env.SMTP_PASSWORD!;

const transportOptions = {
  host: SMTP_HOST,
  port: SMTP_PORT,
  secure: true,
  tls: {
    // Cert is issued for the hostname, not the IP; keep TLS enabled without hostname verification.
    rejectUnauthorized: false,
  },
};

export const orderMailer = nodemailer.createTransport({
  ...transportOptions,
  auth: {
    user: process.env.SMTP_ORDER_USER!,
    pass: SMTP_PASS,
  },
});

export const noReplyMailer = nodemailer.createTransport({
  ...transportOptions,
  auth: {
    user: process.env.SMTP_NOREPLY_USER!,
    pass: SMTP_PASS,
  },
});
