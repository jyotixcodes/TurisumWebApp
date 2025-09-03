package MASTER.Dto;

public class RegisterDto {
    private String uname;
    private String fname;
    private String lname;
    private String pnumber;  // Changed to String
    private String uemail;
    private String pass;

    // Getters and Setters
    public String getUname() { 
        return uname; 
    }
    public void setUname(String uname) { 
        this.uname = uname; 
    }

    public String getFname() { 
        return fname; 
    }
    public void setFname(String fname) { 
        this.fname = fname; 
    }

    public String getLname() { 
        return lname; 
    }
    public void setLname(String lname) { 
        this.lname = lname; 
    }

    public String getPnumber() { 
        return pnumber; 
    }
    public void setPnumber(String pnumber) { 
        this.pnumber = pnumber; 
    }

    public String getUemail() { 
        return uemail; 
    }
    public void setUemail(String uemail) { 
        this.uemail = uemail; 
    }

    public String getPass() { 
        return pass; 
    }
    public void setPass(String pass) { 
        this.pass = pass; 
    }
}
