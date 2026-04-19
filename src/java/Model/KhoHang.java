package Model;

import java.text.NumberFormat;
import java.util.Locale;

public class KhoHang {

    private int maHang;
    private String tenHang;
    private int soLuong;
    private String donVi;
    private double donGia;
    private String trangThai;
    private String ghiChu;

    public KhoHang() {
    }

    public KhoHang(int maHang, String tenHang, int soLuong, String donVi,
            double donGia, String trangThai, String ghiChu) {
        this.maHang = maHang;
        this.tenHang = tenHang;
        this.soLuong = soLuong;
        this.donVi = donVi;
        this.donGia = donGia;
        this.trangThai = trangThai;
        this.ghiChu = ghiChu;
    }

    public int getMaHang() {
        return maHang;
    }

    public void setMaHang(int maHang) {
        this.maHang = maHang;
    }

    public String getTenHang() {
        return tenHang;
    }

    public void setTenHang(String tenHang) {
        this.tenHang = tenHang;
    }

    public int getSoLuong() {
        return soLuong;
    }

    public void setSoLuong(int soLuong) {
        this.soLuong = soLuong;
    }

    public String getDonVi() {
        return donVi;
    }

    public void setDonVi(String donVi) {
        this.donVi = donVi;
    }

    public double getDonGia() {
        return donGia;
    }

    public void setDonGia(double donGia) {
        this.donGia = donGia;
    }

    public String getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(String trangThai) {
        this.trangThai = trangThai;
    }

    public String getGhiChu() {
        return ghiChu;
    }

    public void setGhiChu(String ghiChu) {
        this.ghiChu = ghiChu;
    }

    public String getDonGiaFormatted() {
        Locale locale = new Locale("vi", "VN");
        NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(locale);
        return currencyFormat.format(donGia);
    }

    public void updateTrangThai() {
        if (soLuong <= 0) {
            trangThai = "Cần nhập";
        } else if (soLuong < 10) {
            trangThai = "Sắp hết";
        } else if (soLuong < 50) {
            trangThai = "Đủ dùng";
        } else {
            trangThai = "Đầy đủ";
        }
    }
}
