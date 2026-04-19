package Model;

import java.text.NumberFormat;
import java.util.Date;
import java.util.Locale;

public class HoaDonNhap {

    private int maHoaDon;
    private int maHang;
    private String tenHang;
    private int soLuongNhap;
    private String donVi;
    private double donGiaNhap;
    private double thanhTien;
    private Date ngayNhap;
    private String nguoiNhap;

    public HoaDonNhap() {
    }

    public HoaDonNhap(int maHoaDon, int maHang, String tenHang, int soLuongNhap,
            String donVi, double donGiaNhap, double thanhTien,
            Date ngayNhap, String nguoiNhap) {
        this.maHoaDon = maHoaDon;
        this.maHang = maHang;
        this.tenHang = tenHang;
        this.soLuongNhap = soLuongNhap;
        this.donVi = donVi;
        this.donGiaNhap = donGiaNhap;
        this.thanhTien = thanhTien;
        this.ngayNhap = ngayNhap;
        this.nguoiNhap = nguoiNhap;
    }

    public int getMaHoaDon() {
        return maHoaDon;
    }

    public void setMaHoaDon(int maHoaDon) {
        this.maHoaDon = maHoaDon;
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

    public int getSoLuongNhap() {
        return soLuongNhap;
    }

    public void setSoLuongNhap(int soLuongNhap) {
        this.soLuongNhap = soLuongNhap;
    }

    public String getDonVi() {
        return donVi;
    }

    public void setDonVi(String donVi) {
        this.donVi = donVi;
    }

    public double getDonGiaNhap() {
        return donGiaNhap;
    }

    public void setDonGiaNhap(double donGiaNhap) {
        this.donGiaNhap = donGiaNhap;
    }

    public double getThanhTien() {
        return thanhTien;
    }

    public void setThanhTien(double thanhTien) {
        this.thanhTien = thanhTien;
    }

    public Date getNgayNhap() {
        return ngayNhap;
    }

    public void setNgayNhap(Date ngayNhap) {
        this.ngayNhap = ngayNhap;
    }

    public String getNguoiNhap() {
        return nguoiNhap;
    }

    public void setNguoiNhap(String nguoiNhap) {
        this.nguoiNhap = nguoiNhap;
    }

    public void calculateThanhTien() {
        this.thanhTien = this.soLuongNhap * this.donGiaNhap;
    }

    public String getThanhTienFormatted() {
        Locale locale = new Locale("vi", "VN");
        NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(locale);
        return currencyFormat.format(thanhTien);
    }
}
