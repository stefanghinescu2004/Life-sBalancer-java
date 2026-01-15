package com.lifesbalancer.model;

public class CartItem {
    private int id;
    private String numePlan;
    private double pret;
    private String perioada;

    public CartItem() {}

    public CartItem(int id, String numePlan, double pret, String perioada) {
        this.id = id;
        this.numePlan = numePlan;
        this.pret = pret;
        this.perioada = perioada;
    }

    public CartItem(String numePlan, double pret, String perioada) {
        this.numePlan = numePlan;
        this.pret = pret;
        this.perioada = perioada;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNumePlan() {
        return numePlan;
    }

    public void setNumePlan(String numePlan) {
        this.numePlan = numePlan;
    }

    public double getPret() {
        return pret;
    }

    public void setPret(double pret) {
        this.pret = pret;
    }

    public String getPerioada() {
        return perioada;
    }

    public void setPerioada(String perioada) {
        this.perioada = perioada;
    }
}
