package com.vibecafe.model;

import java.util.ArrayList;
import java.util.List;

public class DashboardStats {

    private int pendingOrdersCount;
    private double todayRevenue;
    private int availableProductsCount;
    private String revenueChartTitle = "Doanh Thu Theo Thời Gian (VNĐ)";
    private List<String> revenueLabels = new ArrayList<>();
    private List<Double> revenueValues = new ArrayList<>();
    private List<String> categoryLabels = new ArrayList<>();
    private List<Integer> categoryValues = new ArrayList<>();
    private List<Order> recentOrders = new ArrayList<>();

    public int getPendingOrdersCount() {
        return pendingOrdersCount;
    }

    public void setPendingOrdersCount(int pendingOrdersCount) {
        this.pendingOrdersCount = pendingOrdersCount;
    }

    public double getTodayRevenue() {
        return todayRevenue;
    }

    public void setTodayRevenue(double todayRevenue) {
        this.todayRevenue = todayRevenue;
    }

    public int getAvailableProductsCount() {
        return availableProductsCount;
    }

    public void setAvailableProductsCount(int availableProductsCount) {
        this.availableProductsCount = availableProductsCount;
    }

    public String getRevenueChartTitle() {
        return revenueChartTitle;
    }

    public void setRevenueChartTitle(String revenueChartTitle) {
        this.revenueChartTitle = revenueChartTitle;
    }

    public List<String> getRevenueLabels() {
        return revenueLabels;
    }

    public void setRevenueLabels(List<String> revenueLabels) {
        this.revenueLabels = revenueLabels;
    }

    public List<Double> getRevenueValues() {
        return revenueValues;
    }

    public void setRevenueValues(List<Double> revenueValues) {
        this.revenueValues = revenueValues;
    }

    public List<String> getCategoryLabels() {
        return categoryLabels;
    }

    public void setCategoryLabels(List<String> categoryLabels) {
        this.categoryLabels = categoryLabels;
    }

    public List<Integer> getCategoryValues() {
        return categoryValues;
    }

    public void setCategoryValues(List<Integer> categoryValues) {
        this.categoryValues = categoryValues;
    }

    public List<Order> getRecentOrders() {
        return recentOrders;
    }

    public void setRecentOrders(List<Order> recentOrders) {
        this.recentOrders = recentOrders;
    }
}
