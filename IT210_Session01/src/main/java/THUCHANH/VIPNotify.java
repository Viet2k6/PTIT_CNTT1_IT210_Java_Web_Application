package THUCHANH;

public class VIPNotify implements Notification {
    @Override
    public void notifyUser(String username, double balance){
        System.out.println("[POPUP] Tài khoản VIP : " + username + " sắp hết tiền");
        System.out.println("[POPUP] Số dư còn lại: "+balance);
    }
}
