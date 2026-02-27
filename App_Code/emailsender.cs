using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Net;
using System.Net.Mail;


/// <summary>
/// Summary description for emailsender
/// </summary>
public class emailsender
{
	public emailsender()
	{
		//
		// TODO: Add constructor logic here
		//
	}
    public static bool SendMail(string name ,string to, string message)
    {
        try
        {
            string gMailAccount = "bansipatel817@gmail.com";
            string password = "bakawftikpeswalo";
            NetworkCredential loginInfo = new NetworkCredential(gMailAccount, password);
            MailMessage msg = new MailMessage();
            msg.From = new MailAddress(gMailAccount, "RotiRoute Tiffin Services Protal");
            msg.To.Add(new MailAddress(to));
            msg.Subject = name;
            msg.Body = message;
            msg.IsBodyHtml = true;
            SmtpClient Client = new SmtpClient("smtp.gmail.com", 587);
            Client.EnableSsl = true;
            Client.UseDefaultCredentials = false;
            Client.Credentials = loginInfo;
            Client.Send(msg);

            return true;

        }

        catch (Exception Ex)
        {
            return false;
        }
    }
}