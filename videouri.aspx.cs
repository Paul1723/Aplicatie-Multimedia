using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using Oracle.ManagedDataAccess.Types;
using System.IO;

namespace WebApplication1
{
    public partial class videouri : System.Web.UI.Page
    {
        OracleConnection con;

        protected void Page_Load(object sender, EventArgs e)
        {
            string cons = "User ID=stud_BALANP; Password=student; Data Source=(DESCRIPTION=" +
                 "(ADDRESS_LIST=(ADDRESS=(PROTOCOL=TCP)(HOST=37.120.249.41)(PORT=1521)))" +
                "(CONNECT_DATA=(SERVER=DEDICATED)(SERVICE_NAME=orcls)));";
            con = new OracleConnection(cons);
        }

        protected void IncarcaVideo_Click(object sender, EventArgs e)
        {
            Ecou.Text = "";
            if (FileUpload1.HasFile)
            {
                // ATENTIE: Aici salvezi pe C:\Users... Asta merge doar la tine acasa.
                FileUpload1.SaveAs(@"C:\Users\Paul\Desktop\proiect multimedia\WebApplication1" + FileUpload1.FileName);
                Ecou.Text = "Fisierul incarcat " + FileUpload1.FileName;
                using (var video = System.IO.File.OpenRead(@"C:\Users\Paul\Desktop\proiect multimedia\WebApplication1" + FileUpload1.FileName))
                {
                    var videoBytes = new byte[video.Length];
                    video.Read(videoBytes, 0, (int)video.Length);
                    Ecou.Text = "Video-ul are dimensiunea " + video.Length.ToString();
                    try
                    {
                        con.Open();
                    }
                    catch (OracleException ex)
                    {
                        Ecou.Text += ex.Message;
                    }
                    OracleCommand cmd = new OracleCommand("psInserare_video", con);
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.Add("vid", OracleDbType.Int32);
                    cmd.Parameters.Add("vdescriere", OracleDbType.Varchar2);
                    cmd.Parameters.Add("fis", OracleDbType.Blob);
                    cmd.Parameters[0].Value = Convert.ToInt32(tb_id.Text);
                    cmd.Parameters[1].Value = tb_desc.Text;
                    cmd.Parameters[2].Value = videoBytes;
                    try
                    {
                        cmd.ExecuteNonQuery();
                    }
                    catch (OracleException ex)
                    {
                        Ecou.Text += "\n" + ex.ToString();
                        con.Close();
                    }
                }
            }
        }

        protected void AfiseazaVideo_Click(object sender, EventArgs e)
        {
            Ecou.Text = "";

            try
            {
                con.Open();
            }
            catch (OracleException ex) { Ecou.Text += ex.Message; }
            OracleCommand cmd = new OracleCommand("psafisare_video", con);
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Parameters.Add("vid", OracleDbType.Int32);
            cmd.Parameters.Add("flux", OracleDbType.Blob);
            cmd.Parameters[0].Direction = System.Data.ParameterDirection.Input;
            cmd.Parameters[1].Direction = System.Data.ParameterDirection.Output;
            cmd.Parameters[0].Value = Convert.ToInt32(tb_idafis.Text);
            try
            {
                cmd.ExecuteScalar();
                Byte[] blob = new Byte[((OracleBlob)cmd.Parameters[1].Value).Length];
                ((OracleBlob)cmd.Parameters[1].Value).Read(blob, 0, blob.Length);
                string myvideo = Convert.ToBase64String(blob, 0, blob.Length);
                myvideo_embed.Text = "<video width='100%' height='auto' controls style='border-radius: 8px;'><source src='data:video/mp4;base64," + myvideo + "' type='video/mp4'></video>";
            }
            catch (OracleException ex) { Ecou.Text += ex.Message; }
            con.Close();
        }
    }
}