using Oracle.ManagedDataAccess.Client;
using Oracle.ManagedDataAccess.Types;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class imagini : System.Web.UI.Page
    {
        OracleConnection con;

        protected void Page_Load(object sender, EventArgs e)
        {
            string cons = "User ID=stud_BALANP; Password=student; Data Source=(DESCRIPTION=" +
            "(ADDRESS_LIST=(ADDRESS=(PROTOCOL=TCP)(HOST=37.120.249.41)(PORT=1521)))" +
            "(CONNECT_DATA=(SERVER=DEDICATED)(SERVICE_NAME=orcls)));";
            con = new OracleConnection(cons);
        }

        protected void IncarcaImaginea_Click(object sender, EventArgs e)
        {
            Ecou.Text = "";
            if (FileUpload1.HasFile)
            {
                FileUpload1.SaveAs(@"C:\Users\Paul\Desktop\proiect multimedia\WebApplication1" + FileUpload1.FileName);
                Ecou.Text = "Fisierul incarcat " + FileUpload1.FileName;
                using (var img = System.IO.File.OpenRead(@"C:\Users\Paul\Desktop\proiect multimedia\WebApplication1" + FileUpload1.FileName))
                {
                    var imageBytes = new byte[img.Length];
                    img.Read(imageBytes, 0, (int)img.Length);
                    Ecou.Text = "imaginea are dimensiunea " + img.Length.ToString();
                    try
                    {
                        con.Open();
                    }
                    catch (OracleException ex)
                    {
                        Ecou.Text += ex.Message;
                    }
                    OracleCommand cmd = new OracleCommand("psInserare", con);
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.Add("vid", OracleDbType.Int32);
                    cmd.Parameters.Add("vdescriere", OracleDbType.Varchar2);
                    cmd.Parameters.Add("fis", OracleDbType.Blob);
                    cmd.Parameters[0].Value = Convert.ToInt32(tb_id.Text);
                    cmd.Parameters[1].Value = tb_desc.Text;
                    cmd.Parameters[2].Value = imageBytes;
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

        protected void AfiseazaImaginea_Click(object sender, EventArgs e)
        {
            Ecou.Text = "";

            try
            {
                con.Open();
            }
            catch (OracleException ex) { Ecou.Text += ex.Message; }
            OracleCommand cmd = new OracleCommand("psafisare", con);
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
                string myimg = Convert.ToBase64String(blob, 0, blob.Length);
                this.myimg.ImageUrl = "data:image/gif;base64," + myimg;
            }
            catch (OracleException ex) { Ecou.Text += ex.Message; }
            con.Close();
        }

        protected void GenerareSemnaturi_Click(object sender, EventArgs e)
        {
            Ecou.Text = "";

            try
            {
                con.Open();
            }
            catch (OracleException ex) { Ecou.Text += ex.Message; }
            OracleCommand cmd = new OracleCommand("psgen_semn", con);
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            try
            {
                cmd.ExecuteNonQuery();
            }
            catch (OracleException ex) { Ecou.Text += ex.Message; }
            con.Close();
            Ecou.Text += "Semnaturi generate cu succes!";
        }

        protected void CautareImagine_Click(object sender, EventArgs e)
        {
            Ecou.Text = "";
            if (FileUpload2.HasFile)
            {
                FileUpload2.SaveAs(@"C:\Users\Paul\Desktop\proiect multimedia\WebApplication1" + FileUpload2.FileName);
                Ecou.Text = "Fisier incarcat " + FileUpload2.FileName;
                using (var img = System.IO.File.OpenRead(@"C:\Users\Paul\Desktop\proiect multimedia\WebApplication1" + FileUpload2.FileName))
                {
                    var ImageBytes = new byte[img.Length];
                    img.Read(ImageBytes, 0, (int)img.Length);
                    Ecou.Text = "Imaginea are dimensiunea = " + img.Length.ToString();
                    try
                    {
                        con.Open();
                    }
                    catch (OracleException ex) { Ecou.Text += ex.Message; }
                    OracleCommand cmd = new OracleCommand("psregasire", con);
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.Add("fis", OracleDbType.Blob);
                    cmd.Parameters.Add("cculoare", OracleDbType.Decimal);
                    cmd.Parameters.Add("ctextura", OracleDbType.Decimal);
                    cmd.Parameters.Add("cforma", OracleDbType.Decimal);
                    cmd.Parameters.Add("clocatie", OracleDbType.Decimal);
                    cmd.Parameters.Add("idrez", OracleDbType.Int32);

                    for (int i = 0; i < 5; i++) cmd.Parameters[i].Direction = System.Data.ParameterDirection.Input;
                    cmd.Parameters[5].Direction = System.Data.ParameterDirection.Output;
                    cmd.Parameters[0].Value = ImageBytes;
                    cmd.Parameters[1].Value = Convert.ToDecimal(tb_culoare.Text);
                    cmd.Parameters[2].Value = Convert.ToDecimal(tb_textura.Text);
                    cmd.Parameters[3].Value = Convert.ToDecimal(tb_forma.Text);
                    cmd.Parameters[4].Value = Convert.ToDecimal(tb_locatie.Text);
                    try
                    {
                        cmd.ExecuteScalar();
                    }
                    catch (OracleException ex) { Ecou.Text += ex.Message; }
                    tb_rezultat.Text = cmd.Parameters[5].Value.ToString();
                    con.Close();
                    tb_idafis.Text = tb_rezultat.Text;
                    this.AfiseazaImaginea_Click(this, e);
                }
            }
        }
    }
}