# Set the following variables
$adminEmail = "ouradminaccount@domain.com"
$externalMessage = "Our office will be out of office from Start Date to End Date."

# These times are local to the user, for example if they live in NY it'll be 6PM eastern time.
$startTime = "11/26/2025 6:00:00 PM"
$endTime = "11/28/2025 7:00:00 PM"

############################################
####### DON'T MODIFY BELOW THIS LINE #######
############################################
Import-Module ExchangeOnlineManagement
Connect-ExchangeOnline -UserPrincipalName "$adminEmail"

Get-Mailbox -RecipientType UserMailbox | Set-MailboxAutoReplyConfiguration -AutoReplyState Scheduled -StartTime "$startTime" -EndTime "$endTime" -ExternalAudience all -InternalMessage "$externalMessage" -ExternalMessage "$externalMessage"
