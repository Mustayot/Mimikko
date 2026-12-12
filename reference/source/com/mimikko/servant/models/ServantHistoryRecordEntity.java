package com.mimikko.servant.models;

import android.os.Parcel;
import android.os.Parcelable;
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
import io.requery.proxy.q;
import io.requery.proxy.y;
import io.requery.v;

/* loaded from: classes2.dex */
public class ServantHistoryRecordEntity implements Parcelable, ServantHistoryRecord, v {
    private PropertyState $doc_state;
    private PropertyState $id_state;
    private final transient i<ServantHistoryRecordEntity> $proxy = new i<>(this, $TYPE);
    private PropertyState $servantId_state;
    private PropertyState $timeStamp_state;
    private String doc;
    private String id;
    private String servantId;
    private long timeStamp;
    public static final n<ServantHistoryRecordEntity, String> ID = new b("id", String.class).b(new y<ServantHistoryRecordEntity, String>() { // from class: com.mimikko.servant.models.ServantHistoryRecordEntity.2
        @Override // io.requery.proxy.y
        public String get(ServantHistoryRecordEntity servantHistoryRecordEntity) {
            return servantHistoryRecordEntity.id;
        }

        @Override // io.requery.proxy.y
        public void set(ServantHistoryRecordEntity servantHistoryRecordEntity, String str) {
            servantHistoryRecordEntity.id = str;
        }
    }).mo("getId").c(new y<ServantHistoryRecordEntity, PropertyState>() { // from class: com.mimikko.servant.models.ServantHistoryRecordEntity.1
        @Override // io.requery.proxy.y
        public PropertyState get(ServantHistoryRecordEntity servantHistoryRecordEntity) {
            return servantHistoryRecordEntity.$id_state;
        }

        @Override // io.requery.proxy.y
        public void set(ServantHistoryRecordEntity servantHistoryRecordEntity, PropertyState propertyState) {
            servantHistoryRecordEntity.$id_state = propertyState;
        }
    }).ge(true).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<ServantHistoryRecordEntity, Long> TIME_STAMP = new b("timeStamp", Long.TYPE).b(new q<ServantHistoryRecordEntity>() { // from class: com.mimikko.servant.models.ServantHistoryRecordEntity.4
        @Override // io.requery.proxy.y
        public Long get(ServantHistoryRecordEntity servantHistoryRecordEntity) {
            return Long.valueOf(servantHistoryRecordEntity.timeStamp);
        }

        @Override // io.requery.proxy.y
        public void set(ServantHistoryRecordEntity servantHistoryRecordEntity, Long l) {
            if (l != null) {
                servantHistoryRecordEntity.timeStamp = l.longValue();
            }
        }

        @Override // io.requery.proxy.q
        public long getLong(ServantHistoryRecordEntity servantHistoryRecordEntity) {
            return servantHistoryRecordEntity.timeStamp;
        }

        @Override // io.requery.proxy.q
        public void setLong(ServantHistoryRecordEntity servantHistoryRecordEntity, long j) {
            servantHistoryRecordEntity.timeStamp = j;
        }
    }).mo("getTimeStamp").c(new y<ServantHistoryRecordEntity, PropertyState>() { // from class: com.mimikko.servant.models.ServantHistoryRecordEntity.3
        @Override // io.requery.proxy.y
        public PropertyState get(ServantHistoryRecordEntity servantHistoryRecordEntity) {
            return servantHistoryRecordEntity.$timeStamp_state;
        }

        @Override // io.requery.proxy.y
        public void set(ServantHistoryRecordEntity servantHistoryRecordEntity, PropertyState propertyState) {
            servantHistoryRecordEntity.$timeStamp_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).mm("0").aGX();
    public static final n<ServantHistoryRecordEntity, String> DOC = new b("doc", String.class).b(new y<ServantHistoryRecordEntity, String>() { // from class: com.mimikko.servant.models.ServantHistoryRecordEntity.6
        @Override // io.requery.proxy.y
        public String get(ServantHistoryRecordEntity servantHistoryRecordEntity) {
            return servantHistoryRecordEntity.doc;
        }

        @Override // io.requery.proxy.y
        public void set(ServantHistoryRecordEntity servantHistoryRecordEntity, String str) {
            servantHistoryRecordEntity.doc = str;
        }
    }).mo("getDoc").c(new y<ServantHistoryRecordEntity, PropertyState>() { // from class: com.mimikko.servant.models.ServantHistoryRecordEntity.5
        @Override // io.requery.proxy.y
        public PropertyState get(ServantHistoryRecordEntity servantHistoryRecordEntity) {
            return servantHistoryRecordEntity.$doc_state;
        }

        @Override // io.requery.proxy.y
        public void set(ServantHistoryRecordEntity servantHistoryRecordEntity, PropertyState propertyState) {
            servantHistoryRecordEntity.$doc_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<ServantHistoryRecordEntity, String> SERVANT_ID = new b("servantId", String.class).b(new y<ServantHistoryRecordEntity, String>() { // from class: com.mimikko.servant.models.ServantHistoryRecordEntity.8
        @Override // io.requery.proxy.y
        public String get(ServantHistoryRecordEntity servantHistoryRecordEntity) {
            return servantHistoryRecordEntity.servantId;
        }

        @Override // io.requery.proxy.y
        public void set(ServantHistoryRecordEntity servantHistoryRecordEntity, String str) {
            servantHistoryRecordEntity.servantId = str;
        }
    }).mo("getServantId").c(new y<ServantHistoryRecordEntity, PropertyState>() { // from class: com.mimikko.servant.models.ServantHistoryRecordEntity.7
        @Override // io.requery.proxy.y
        public PropertyState get(ServantHistoryRecordEntity servantHistoryRecordEntity) {
            return servantHistoryRecordEntity.$servantId_state;
        }

        @Override // io.requery.proxy.y
        public void set(ServantHistoryRecordEntity servantHistoryRecordEntity, PropertyState propertyState) {
            servantHistoryRecordEntity.$servantId_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final r<ServantHistoryRecordEntity> $TYPE = new s(ServantHistoryRecordEntity.class, "ServantHistoryRecord").ar(ServantHistoryRecord.class).gj(true).gk(false).gl(false).gm(false).gn(false).e(new btu<ServantHistoryRecordEntity>() { // from class: com.mimikko.servant.models.ServantHistoryRecordEntity.10
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.btu
        public ServantHistoryRecordEntity get() {
            return new ServantHistoryRecordEntity();
        }
    }).a(new bts<ServantHistoryRecordEntity, i<ServantHistoryRecordEntity>>() { // from class: com.mimikko.servant.models.ServantHistoryRecordEntity.9
        @Override // def.bts
        public i<ServantHistoryRecordEntity> apply(ServantHistoryRecordEntity servantHistoryRecordEntity) {
            return servantHistoryRecordEntity.$proxy;
        }
    }).a((a) DOC).a((a) ID).a((a) TIME_STAMP).a((a) SERVANT_ID).aHo();
    public static final Parcelable.Creator<ServantHistoryRecordEntity> CREATOR = new Parcelable.Creator<ServantHistoryRecordEntity>() { // from class: com.mimikko.servant.models.ServantHistoryRecordEntity.11
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ServantHistoryRecordEntity createFromParcel(Parcel parcel) {
            return (ServantHistoryRecordEntity) ServantHistoryRecordEntity.PARCELER.M(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ServantHistoryRecordEntity[] newArray(int i) {
            return new ServantHistoryRecordEntity[i];
        }
    };
    private static final bor<ServantHistoryRecordEntity> PARCELER = new bor<>($TYPE);

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // com.mimikko.servant.models.ServantHistoryRecord
    public String getId() {
        return (String) this.$proxy.c(ID);
    }

    public void setId(String str) {
        this.$proxy.set(ID, str);
    }

    @Override // com.mimikko.servant.models.ServantHistoryRecord
    public long getTimeStamp() {
        return ((Long) this.$proxy.c(TIME_STAMP)).longValue();
    }

    public void setTimeStamp(long j) {
        this.$proxy.set(TIME_STAMP, Long.valueOf(j));
    }

    @Override // com.mimikko.servant.models.ServantHistoryRecord
    public String getDoc() {
        return (String) this.$proxy.c(DOC);
    }

    public void setDoc(String str) {
        this.$proxy.set(DOC, str);
    }

    @Override // com.mimikko.servant.models.ServantHistoryRecord
    public String getServantId() {
        return (String) this.$proxy.c(SERVANT_ID);
    }

    public void setServantId(String str) {
        this.$proxy.set(SERVANT_ID, str);
    }

    public boolean equals(Object obj) {
        return (obj instanceof ServantHistoryRecordEntity) && ((ServantHistoryRecordEntity) obj).$proxy.equals(this.$proxy);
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
