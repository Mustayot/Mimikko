package com.mimikko.mimikkoui.information_feature.function.amway;

import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.zt;
import java.util.Date;
import java.util.List;

/* compiled from: SimpleDailyAmwayModel.java */
/* loaded from: classes2.dex */
public class a {

    @zt("page")
    private int page;

    @zt("rows")
    private List<C0053a> rows;

    @zt(FileDownloadModel.bAf)
    private int total;

    /* compiled from: SimpleDailyAmwayModel.java */
    /* renamed from: com.mimikko.mimikkoui.information_feature.function.amway.a$a, reason: collision with other inner class name */
    public static class C0053a {

        @zt("TitleUrl")
        private String cih;

        @zt("PublishDate")
        private String cii;

        @zt("DayRecommendType")
        private C0054a cij;

        @zt("DayRecommendId")
        private String dayRecommendId;

        @zt("Description")
        private String description;

        @zt("Title")
        private String title;

        /* compiled from: SimpleDailyAmwayModel.java */
        /* renamed from: com.mimikko.mimikkoui.information_feature.function.amway.a$a$a, reason: collision with other inner class name */
        public static class C0054a {

            @zt("DayRecommendTypeName")
            private String cik;

            @zt("CreationDate")
            private Date creationDate;

            @zt("DayRecommendTypeId")
            private String dayRecommendTypeId;

            public String getDayRecommendTypeId() {
                return this.dayRecommendTypeId;
            }

            public String getDayRecommendTypeName() {
                return this.cik;
            }

            public Date getCreationDate() {
                return this.creationDate;
            }
        }

        public String getDayRecommendId() {
            return this.dayRecommendId;
        }

        public String getTitle() {
            return this.title;
        }

        public String ahn() {
            return this.cih;
        }

        public String getDescription() {
            return this.description;
        }

        public String aho() {
            return this.cii;
        }

        public C0054a ahp() {
            return this.cij;
        }
    }

    public List<C0053a> getRows() {
        return this.rows;
    }
}
