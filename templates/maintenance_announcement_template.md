# Reusable Maintenance Announcement Template (Slack mrkdwn Format)

Standard template for Slack mrkdwn announcements:
- Bold: `*bold*`
- Italic: `_italic_`

```markdown
:loudspeaker: *[ANNOUNCEMENT] [MAINTENANCE] {{SYSTEM_NAME}} {{MAINTENANCE_TYPE}}*

Dear @channel,

The *Infra Team* would like to announce scheduled maintenance for *{{SYSTEM_NAME}}*.

:calendar: *Date:* _{{DATE}}_
:clock12: *Time:* _{{START_TIME}} – {{END_TIME}} ({{TIMEZONE}})_
:hourglass_flowing_sand: *Duration:* _{{DURATION}}_

:hammer_and_wrench: *Activity:*
- {{ACTIVITY_BULLET_1}}
- {{ACTIVITY_BULLET_2}}

:point_right: *Reason:*
- {{REASON_BULLET_1}}

:warning: *Impact:*
- *{{SERVICE_OR_UI_NAME}}:* {{IMPACT_DESCRIPTION}}
- *Connectivity / API:* {{API_IMPACT}}
- *Data & Credentials:* All *passwords, tokens, and data* remain *100% safe and unchanged*.

:bulb: *User Action:*
- :no_entry: *DO NOT {{CRITICAL_ACTION_TO_AVOID}}* during the maintenance window.
- :white_check_mark: Please finish all urgent tasks *before {{START_TIME}}*.
- :heavy_check_mark: *No action needed* for credentials or account configurations.

:sos: *Support:*
If you encounter any issues, please reply directly to this announcement.

Thank you for your cooperation!
*Infra Team*
```
