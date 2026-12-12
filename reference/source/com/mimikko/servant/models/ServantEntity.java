package com.mimikko.servant.models;

import android.os.Parcel;
import android.os.Parcelable;
import com.mimikko.servant.beans.ViewMatrix;
import com.mimikko.servant.utils.h;
import def.aub;
import def.bor;
import def.bts;
import def.btu;
import io.requery.meta.a;
import io.requery.meta.b;
import io.requery.meta.n;
import io.requery.meta.r;
import io.requery.meta.s;
import io.requery.proxy.PropertyState;
import io.requery.proxy.i;
import io.requery.proxy.p;
import io.requery.proxy.y;
import io.requery.v;

/* loaded from: classes2.dex */
public class ServantEntity implements Parcelable, Servant, v {
    private PropertyState $cover_state;
    private PropertyState $id_state;
    private PropertyState $language_state;
    private PropertyState $maxLevel_state;
    private PropertyState $name_state;
    private final transient i<ServantEntity> $proxy = new i<>(this, $TYPE);
    private PropertyState $viewMatrix1_state;
    private PropertyState $viewMatrix_state;
    private String cover;
    private String id;
    private String language;
    private int maxLevel;
    private String name;
    private ViewMatrix viewMatrix;
    private ViewMatrix viewMatrix1;
    public static final n<ServantEntity, String> ID = new b("id", String.class).b(new y<ServantEntity, String>() { // from class: com.mimikko.servant.models.ServantEntity.2
        @Override // io.requery.proxy.y
        public String get(ServantEntity servantEntity) {
            return servantEntity.id;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, String str) {
            servantEntity.id = str;
        }
    }).mo("getId").c(new y<ServantEntity, PropertyState>() { // from class: com.mimikko.servant.models.ServantEntity.1
        @Override // io.requery.proxy.y
        public PropertyState get(ServantEntity servantEntity) {
            return servantEntity.$id_state;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, PropertyState propertyState) {
            servantEntity.$id_state = propertyState;
        }
    }).ge(true).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<ServantEntity, ViewMatrix> VIEW_MATRIX = new b("viewMatrix", ViewMatrix.class).b(new y<ServantEntity, ViewMatrix>() { // from class: com.mimikko.servant.models.ServantEntity.4
        @Override // io.requery.proxy.y
        public ViewMatrix get(ServantEntity servantEntity) {
            return servantEntity.viewMatrix;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, ViewMatrix viewMatrix) {
            servantEntity.viewMatrix = viewMatrix;
        }
    }).mo("getViewMatrix").c(new y<ServantEntity, PropertyState>() { // from class: com.mimikko.servant.models.ServantEntity.3
        @Override // io.requery.proxy.y
        public PropertyState get(ServantEntity servantEntity) {
            return servantEntity.$viewMatrix_state;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, PropertyState propertyState) {
            servantEntity.$viewMatrix_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).a(new h()).aGX();
    public static final n<ServantEntity, ViewMatrix> VIEW_MATRIX1 = new b("viewMatrix1", ViewMatrix.class).b(new y<ServantEntity, ViewMatrix>() { // from class: com.mimikko.servant.models.ServantEntity.6
        @Override // io.requery.proxy.y
        public ViewMatrix get(ServantEntity servantEntity) {
            return servantEntity.viewMatrix1;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, ViewMatrix viewMatrix) {
            servantEntity.viewMatrix1 = viewMatrix;
        }
    }).mo("getViewMatrix1").c(new y<ServantEntity, PropertyState>() { // from class: com.mimikko.servant.models.ServantEntity.5
        @Override // io.requery.proxy.y
        public PropertyState get(ServantEntity servantEntity) {
            return servantEntity.$viewMatrix1_state;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, PropertyState propertyState) {
            servantEntity.$viewMatrix1_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).a(new h()).aGX();
    public static final n<ServantEntity, String> NAME = new b("name", String.class).b(new y<ServantEntity, String>() { // from class: com.mimikko.servant.models.ServantEntity.8
        @Override // io.requery.proxy.y
        public String get(ServantEntity servantEntity) {
            return servantEntity.name;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, String str) {
            servantEntity.name = str;
        }
    }).mo("getName").c(new y<ServantEntity, PropertyState>() { // from class: com.mimikko.servant.models.ServantEntity.7
        @Override // io.requery.proxy.y
        public PropertyState get(ServantEntity servantEntity) {
            return servantEntity.$name_state;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, PropertyState propertyState) {
            servantEntity.$name_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<ServantEntity, String> COVER = new b(aub.bOS, String.class).b(new y<ServantEntity, String>() { // from class: com.mimikko.servant.models.ServantEntity.10
        @Override // io.requery.proxy.y
        public String get(ServantEntity servantEntity) {
            return servantEntity.cover;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, String str) {
            servantEntity.cover = str;
        }
    }).mo("getCover").c(new y<ServantEntity, PropertyState>() { // from class: com.mimikko.servant.models.ServantEntity.9
        @Override // io.requery.proxy.y
        public PropertyState get(ServantEntity servantEntity) {
            return servantEntity.$cover_state;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, PropertyState propertyState) {
            servantEntity.$cover_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<ServantEntity, Integer> MAX_LEVEL = new b("maxLevel", Integer.TYPE).b(new p<ServantEntity>() { // from class: com.mimikko.servant.models.ServantEntity.12
        @Override // io.requery.proxy.y
        public Integer get(ServantEntity servantEntity) {
            return Integer.valueOf(servantEntity.maxLevel);
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, Integer num) {
            servantEntity.maxLevel = num.intValue();
        }

        @Override // io.requery.proxy.p
        public int getInt(ServantEntity servantEntity) {
            return servantEntity.maxLevel;
        }

        @Override // io.requery.proxy.p
        public void setInt(ServantEntity servantEntity, int i) {
            servantEntity.maxLevel = i;
        }
    }).mo("getMaxLevel").c(new y<ServantEntity, PropertyState>() { // from class: com.mimikko.servant.models.ServantEntity.11
        @Override // io.requery.proxy.y
        public PropertyState get(ServantEntity servantEntity) {
            return servantEntity.$maxLevel_state;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, PropertyState propertyState) {
            servantEntity.$maxLevel_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(false).gh(false).aGX();
    public static final n<ServantEntity, String> LANGUAGE = new b("language", String.class).b(new y<ServantEntity, String>() { // from class: com.mimikko.servant.models.ServantEntity.14
        @Override // io.requery.proxy.y
        public String get(ServantEntity servantEntity) {
            return servantEntity.language;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, String str) {
            servantEntity.language = str;
        }
    }).mo("getLanguage").c(new y<ServantEntity, PropertyState>() { // from class: com.mimikko.servant.models.ServantEntity.13
        @Override // io.requery.proxy.y
        public PropertyState get(ServantEntity servantEntity) {
            return servantEntity.$language_state;
        }

        @Override // io.requery.proxy.y
        public void set(ServantEntity servantEntity, PropertyState propertyState) {
            servantEntity.$language_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final r<ServantEntity> $TYPE = new s(ServantEntity.class, "Servant").ar(Servant.class).gj(true).gk(false).gl(false).gm(false).gn(false).e(new btu<ServantEntity>() { // from class: com.mimikko.servant.models.ServantEntity.16
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.btu
        public ServantEntity get() {
            return new ServantEntity();
        }
    }).a(new bts<ServantEntity, i<ServantEntity>>() { // from class: com.mimikko.servant.models.ServantEntity.15
        @Override // def.bts
        public i<ServantEntity> apply(ServantEntity servantEntity) {
            return servantEntity.$proxy;
        }
    }).a((a) LANGUAGE).a((a) COVER).a((a) VIEW_MATRIX1).a((a) VIEW_MATRIX).a((a) ID).a((a) MAX_LEVEL).a((a) NAME).aHo();
    public static final Parcelable.Creator<ServantEntity> CREATOR = new Parcelable.Creator<ServantEntity>() { // from class: com.mimikko.servant.models.ServantEntity.17
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ServantEntity createFromParcel(Parcel parcel) {
            return (ServantEntity) ServantEntity.PARCELER.M(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ServantEntity[] newArray(int i) {
            return new ServantEntity[i];
        }
    };
    private static final bor<ServantEntity> PARCELER = new bor<>($TYPE);

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // com.mimikko.servant.models.Servant
    public String getId() {
        return (String) this.$proxy.c(ID);
    }

    public void setId(String str) {
        this.$proxy.set(ID, str);
    }

    @Override // com.mimikko.servant.models.Servant
    public ViewMatrix getViewMatrix() {
        return (ViewMatrix) this.$proxy.c(VIEW_MATRIX);
    }

    public void setViewMatrix(ViewMatrix viewMatrix) {
        this.$proxy.set(VIEW_MATRIX, viewMatrix);
    }

    @Override // com.mimikko.servant.models.Servant
    public ViewMatrix getViewMatrix1() {
        return (ViewMatrix) this.$proxy.c(VIEW_MATRIX1);
    }

    public void setViewMatrix1(ViewMatrix viewMatrix) {
        this.$proxy.set(VIEW_MATRIX1, viewMatrix);
    }

    @Override // com.mimikko.servant.models.Servant
    public String getName() {
        return (String) this.$proxy.c(NAME);
    }

    public void setName(String str) {
        this.$proxy.set(NAME, str);
    }

    @Override // com.mimikko.servant.models.Servant
    public String getCover() {
        return (String) this.$proxy.c(COVER);
    }

    public void setCover(String str) {
        this.$proxy.set(COVER, str);
    }

    @Override // com.mimikko.servant.models.Servant
    public int getMaxLevel() {
        return ((Integer) this.$proxy.c(MAX_LEVEL)).intValue();
    }

    public void setMaxLevel(int i) {
        this.$proxy.set(MAX_LEVEL, Integer.valueOf(i));
    }

    @Override // com.mimikko.servant.models.Servant
    public String getLanguage() {
        return (String) this.$proxy.c(LANGUAGE);
    }

    public void setLanguage(String str) {
        this.$proxy.set(LANGUAGE, str);
    }

    public boolean equals(Object obj) {
        return (obj instanceof ServantEntity) && ((ServantEntity) obj).$proxy.equals(this.$proxy);
    }

    public int hashCode() {
        return this.$proxy.hashCode();
    }

    public String toString() {
        return this.$proxy.toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        PARCELER.a(this, parcel);
    }
}
