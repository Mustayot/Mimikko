package com.mimikko.servant.beans;

import def.zt;
import java.util.List;

/* loaded from: classes2.dex */
public class ItemPage<T> {

    @zt("Items")
    private List<T> items;

    @zt("Total")
    private int total;

    public int getTotal() {
        return this.total;
    }

    public void setTotal(int i) {
        this.total = i;
    }

    public List<T> getItems() {
        return this.items;
    }

    public void setItems(List<T> list) {
        this.items = list;
    }

    public String toString() {
        return "ItemPage{total=" + this.total + ", items=" + this.items + '}';
    }
}
