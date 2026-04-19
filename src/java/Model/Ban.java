package Model;

public class Ban {
    private int soBan;
    private String trangThai;

    public Ban(int soBan, String trangThai) {
        this.soBan = soBan;
        this.trangThai = trangThai;
    }

    public int getSoBan() {
        return soBan;
    }

    public String getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(String trangThai) {
        this.trangThai = trangThai;
    }

    public boolean isDay() {
        return "Đầy".equalsIgnoreCase(trangThai);
    }
}
