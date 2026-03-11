using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using Oracle.ManagedDataAccess.Types;

namespace WebApplication1
{
    public partial class galerie : System.Web.UI.Page
    {
        OracleConnection con;

        protected void Page_Load(object sender, EventArgs e)
        {
            string cons = "User ID=stud_BALANP; Password=student; Data Source=(DESCRIPTION=" +
           "(ADDRESS_LIST=(ADDRESS=(PROTOCOL=TCP)(HOST=37.120.249.41)(PORT=1521)))" +
           "(CONNECT_DATA=(SERVER=DEDICATED)(SERVICE_NAME=orcls)));";
            con = new OracleConnection(cons);

            if (!IsPostBack)
            {
                LoadGallery();
            }
        }
        private void LoadGallery()
        {
            try
            {
                try
                {
                    con.Open();
                }
                catch (OracleException ex)
                {
                    Ecou.Text += ex.Message;
                }

                OracleCommand cmdGetIds = new OracleCommand("SELECT id FROM imags ORDER BY id", con);
                cmdGetIds.CommandType = System.Data.CommandType.Text;
                OracleDataReader readerIds = cmdGetIds.ExecuteReader();
                StringBuilder htmlGallery = new StringBuilder();
                bool hasImages = false;

                while (readerIds.Read())
                {
                    hasImages = true;
                    int imageId = Convert.ToInt32(readerIds[0]);
                    try
                    {
                        OracleCommand cmd = new OracleCommand("psafisare", con);
                        cmd.CommandType = System.Data.CommandType.StoredProcedure;
                        cmd.Parameters.Add("vid", OracleDbType.Int32);
                        cmd.Parameters.Add("flux", OracleDbType.Blob);
                        cmd.Parameters[0].Direction = System.Data.ParameterDirection.Input;
                        cmd.Parameters[1].Direction = System.Data.ParameterDirection.Output;
                        cmd.Parameters[0].Value = imageId;
                        cmd.ExecuteScalar();
                        if (cmd.Parameters[1].Value != DBNull.Value)
                        {
                            Byte[] blob = new Byte[((OracleBlob)cmd.Parameters[1].Value).Length];
                            ((OracleBlob)cmd.Parameters[1].Value).Read(blob, 0, blob.Length);
                            string base64String = Convert.ToBase64String(blob, 0, blob.Length);

                            OracleCommand cmdDesc = new OracleCommand("SELECT descriere FROM imags WHERE id = :id", con);
                            cmdDesc.Parameters.Add(":id", imageId);
                            object descResult = cmdDesc.ExecuteScalar();
                            string description = descResult != null ? descResult.ToString() : "Fara descriere";

                            htmlGallery.Append("<div class='gallery-item'>");
                            htmlGallery.Append($"<img src='data:image/gif;base64,{base64String}' alt='{description}' />");
                            htmlGallery.Append("<div class='gallery-item-info'>");
                            htmlGallery.Append($"<h3>{description}</h3>");
                            htmlGallery.Append($"<p>ID: <span class='gallery-item-id'>{imageId}</span>");
                            htmlGallery.Append("<span class='gallery-type'>Imagine</span></p>");
                            htmlGallery.Append("</div>");
                            htmlGallery.Append("</div>");
                        }
                    }
                    catch (Exception rowEx)
                    {
                        Ecou.Text += "Eroare procesare imagine ID " + imageId + ": " + rowEx.Message;
                    }
                }
                readerIds.Close();
                if (hasImages)
                {
                    ltGallery.Text = htmlGallery.ToString();
                }
                else
                {
                    Ecou.Text += "Nu au fost gasite imagini in galerie.";
                }
                con.Close();
            }
            catch (Exception ex)
            {
                Ecou.Text += "Eroare la incarcarea galeriei: " + ex.Message;
            }
        }
    }
}