<!-- -------------------
     New lead alert email, sent to the agent who listed the property
     whenever a visitor submits an inquiry or visit request.
------------------- -->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>New Property Inquiry</title>
</head>
<body style="margin:0;padding:0;background-color:#f4f7f6;font-family:Arial,Helvetica,sans-serif;">
    <table width="100%" cellpadding="0" cellspacing="0" style="background-color:#f4f7f6;padding:30px 0;">
        <tr>
            <td align="center">
                <table width="600" cellpadding="0" cellspacing="0" style="background-color:#ffffff;border-radius:8px;overflow:hidden;box-shadow:0 2px 8px rgba(0,0,0,0.08);max-width:600px;">

                    <tr>
                        <td style="background-color:#3E4FD2;padding:28px 32px;text-align:center;">
                            <h1 style="color:#ffffff;margin:0;font-size:22px;font-weight:700;">{{ config('app.name') }}</h1>
                            <p style="color:#ECEEFB;margin:6px 0 0;font-size:13px;">New Lead Notification</p>
                        </td>
                    </tr>

                    <tr>
                        <td style="padding:32px;">
                            <h2 style="color:#111827;font-size:20px;margin:0 0 16px;font-weight:700;">You have a new inquiry</h2>
                            <p style="color:#374151;font-size:15px;line-height:1.7;margin:0 0 24px;">
                                Someone is interested in one of your listings. Reach out to them as soon as you can.
                            </p>

                            <table width="100%" cellpadding="0" cellspacing="0" style="background-color:#f8fafc;border:1px solid #e2e8f0;border-radius:8px;margin-bottom:24px;">
                                <tr>
                                    <td style="padding:20px 24px;">
                                        <p style="margin:0 0 14px;font-size:12px;color:#374151;font-weight:700;text-transform:uppercase;letter-spacing:0.8px;">Listing</p>
                                        <p style="margin:0 0 14px;font-size:15px;color:#111827;font-weight:600;">{{ $inquiry->property?->title }}</p>

                                        <table width="100%" cellpadding="5" cellspacing="0">
                                            <tr>
                                                <td style="font-size:14px;color:#6b7280;width:120px;vertical-align:top;">Name</td>
                                                <td style="font-size:14px;color:#111827;font-weight:600;">{{ $inquiry->sender_name }}</td>
                                            </tr>
                                            <tr>
                                                <td style="font-size:14px;color:#6b7280;vertical-align:top;">Email</td>
                                                <td style="font-size:14px;color:#111827;"><a href="mailto:{{ $inquiry->sender_email }}" style="color:#3E4FD2;text-decoration:none;">{{ $inquiry->sender_email }}</a></td>
                                            </tr>
                                            @if ($inquiry->sender_phone)
                                                <tr>
                                                    <td style="font-size:14px;color:#6b7280;vertical-align:top;">Phone</td>
                                                    <td style="font-size:14px;color:#111827;">{{ $inquiry->sender_phone }}</td>
                                                </tr>
                                            @endif
                                            <tr>
                                                <td style="font-size:14px;color:#6b7280;vertical-align:top;">Type</td>
                                                <td style="font-size:14px;color:#111827;">{{ $inquiry->inquiry_type === 'schedule_visit' ? 'Schedule a visit' : 'General question' }}</td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </table>

                            @if ($inquiry->message)
                                <table width="100%" cellpadding="0" cellspacing="0" style="background-color:#ECEEFB;border-left:4px solid #3E4FD2;border-radius:6px;margin-bottom:24px;">
                                    <tr>
                                        <td style="padding:18px 20px;">
                                            <p style="margin:0 0 8px;font-size:12px;color:#3E4FD2;font-weight:700;text-transform:uppercase;letter-spacing:0.8px;">Message</p>
                                            <p style="margin:0;font-size:14px;color:#374151;line-height:1.7;">{{ $inquiry->message }}</p>
                                        </td>
                                    </tr>
                                </table>
                            @endif

                            <p style="color:#374151;font-size:14px;margin:0;">
                                Regards,<br>
                                <strong>{{ config('app.name') }} System</strong>
                            </p>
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
