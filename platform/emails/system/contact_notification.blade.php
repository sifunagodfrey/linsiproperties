<!-- -------------------
     General contact form notification, sent to the site mailbox
     whenever a visitor submits the Contact Us page (not tied to a
     specific property).
------------------- -->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>New Contact Message</title>
</head>
<body style="margin:0;padding:0;background-color:#f4f7f6;font-family:Arial,Helvetica,sans-serif;">
    <table width="100%" cellpadding="0" cellspacing="0" style="background-color:#f4f7f6;padding:30px 0;">
        <tr>
            <td align="center">
                <table width="600" cellpadding="0" cellspacing="0" style="background-color:#ffffff;border-radius:8px;overflow:hidden;box-shadow:0 2px 8px rgba(0,0,0,0.08);max-width:600px;">

                    <tr>
                        <td style="background-color:#3E4FD2;padding:28px 32px;text-align:center;">
                            <h1 style="color:#ffffff;margin:0;font-size:22px;font-weight:700;">{{ config('app.name') }}</h1>
                            <p style="color:#ECEEFB;margin:6px 0 0;font-size:13px;">Website Contact Form</p>
                        </td>
                    </tr>

                    <tr>
                        <td style="padding:32px;">
                            <table width="100%" cellpadding="0" cellspacing="0" style="background-color:#f8fafc;border:1px solid #e2e8f0;border-radius:8px;margin-bottom:24px;">
                                <tr>
                                    <td style="padding:20px 24px;">
                                        <table width="100%" cellpadding="5" cellspacing="0">
                                            <tr>
                                                <td style="font-size:14px;color:#6b7280;width:120px;vertical-align:top;">Name</td>
                                                <td style="font-size:14px;color:#111827;font-weight:600;">{{ $name }}</td>
                                            </tr>
                                            <tr>
                                                <td style="font-size:14px;color:#6b7280;vertical-align:top;">Email</td>
                                                <td style="font-size:14px;color:#111827;"><a href="mailto:{{ $email }}" style="color:#3E4FD2;text-decoration:none;">{{ $email }}</a></td>
                                            </tr>
                                            @if ($phone)
                                                <tr>
                                                    <td style="font-size:14px;color:#6b7280;vertical-align:top;">Phone</td>
                                                    <td style="font-size:14px;color:#111827;">{{ $phone }}</td>
                                                </tr>
                                            @endif
                                        </table>
                                    </td>
                                </tr>
                            </table>

                            <table width="100%" cellpadding="0" cellspacing="0" style="background-color:#ECEEFB;border-left:4px solid #3E4FD2;border-radius:6px;">
                                <tr>
                                    <td style="padding:18px 20px;">
                                        <p style="margin:0 0 8px;font-size:12px;color:#3E4FD2;font-weight:700;text-transform:uppercase;letter-spacing:0.8px;">Message</p>
                                        <p style="margin:0;font-size:14px;color:#374151;line-height:1.7;">{{ $message }}</p>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>

                    <tr>
                        <td style="background-color:#f9fafb;border-top:1px solid #e5e7eb;padding:16px 32px;text-align:center;">
                            <p style="color:#9ca3af;font-size:12px;margin:0;line-height:1.6;">
                                &copy; {{ date('Y') }} {{ config('app.name') }}. All rights reserved.
                            </p>
                        </td>
                    </tr>

                </table>
            </td>
        </tr>
    </table>
</body>
</html>
