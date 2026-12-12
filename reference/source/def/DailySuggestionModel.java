/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blk
 * 原始类名 : DailySuggestionModel
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Date;
import java.util.List;

/* compiled from: DailySuggestionModel.java */
/* loaded from: classes3.dex */
public class DailySuggestionModel {
    private List<a> Body;
    private String DayRecommendTypeId;
    private String Description;
    private List<c> Info;
    private List<d> MainOfficeWorkers;
    private List<e> MovieSourceUrl;
    private List<f> Music;
    private String PictureUrl;
    private List<g> RelatedCommodity;
    private List<String> SourceUrl;
    private List<String> Tags;
    private String bHO;
    private Date drA;
    private Date drB;
    private String drC;
    private String drD;
    private b drE;
    private String dry;
    private String drz;

    public String getDayRecommendId() {
        return this.dry;
    }

    public void setDayRecommendId(String str) {
        this.dry = str;
    }

    public String getDayRecommendTypeId() {
        return this.DayRecommendTypeId;
    }

    public void setDayRecommendTypeId(String str) {
        this.DayRecommendTypeId = str;
    }

    public String getTitle() {
        return this.drz;
    }

    public void setTitle(String str) {
        this.drz = str;
    }

    public String getPictureUrl() {
        return this.PictureUrl;
    }

    public void setPictureUrl(String str) {
        this.PictureUrl = str;
    }

    public String getEditor() {
        return this.bHO;
    }

    public void setEditor(String str) {
        this.bHO = str;
    }

    public Date getCreationTime() {
        return this.drA;
    }

    public void setCreationTime(Date date) {
        this.drA = date;
    }

    public Date getPublishTime() {
        return this.drB;
    }

    public void setPublishTime(Date date) {
        this.drB = date;
    }

    public String getDescription() {
        return this.Description;
    }

    public void setDescription(String str) {
        this.Description = str;
    }

    public String getEndComment() {
        return this.drC;
    }

    public void setEndComment(String str) {
        this.drC = str;
    }

    public String getForwardUrl() {
        return this.drD;
    }

    public void setForwardUrl(String str) {
        this.drD = str;
    }

    public b aBx() {
        return this.drE;
    }

    public void a(b bVar) {
        this.drE = bVar;
    }

    public List<c> getInfo() {
        return this.Info;
    }

    public void setInfo(List<c> list) {
        this.Info = list;
    }

    public List<f> getMusic() {
        return this.Music;
    }

    public void setMusic(List<f> list) {
        this.Music = list;
    }

    public List<a> getBody() {
        return this.Body;
    }

    public void setBody(List<a> list) {
        this.Body = list;
    }

    public List<String> getTags() {
        return this.Tags;
    }

    public void setTags(List<String> list) {
        this.Tags = list;
    }

    public List<d> getMainOfficeWorkers() {
        return this.MainOfficeWorkers;
    }

    public void setMainOfficeWorkers(List<d> list) {
        this.MainOfficeWorkers = list;
    }

    public List<String> getSourceUrl() {
        return this.SourceUrl;
    }

    public void setSourceUrl(List<String> list) {
        this.SourceUrl = list;
    }

    public List<e> getMovieSourceUrl() {
        return this.MovieSourceUrl;
    }

    public void setMovieSourceUrl(List<e> list) {
        this.MovieSourceUrl = list;
    }

    public List<g> getRelatedCommodity() {
        return this.RelatedCommodity;
    }

    public void setRelatedCommodity(List<g> list) {
        this.RelatedCommodity = list;
    }

    /* compiled from: DailySuggestionModel.java */
    public static class ArchTaskExecutor {
        private Date CreationDate;
        private String DayRecommendTypeId;
        private String DayRecommendTypeName;

        public String getDayRecommendTypeId() {
            return this.DayRecommendTypeId;
        }

        public void setDayRecommendTypeId(String str) {
            this.DayRecommendTypeId = str;
        }

        public String getDayRecommendTypeName() {
            return this.DayRecommendTypeName;
        }

        public void setDayRecommendTypeName(String str) {
            this.DayRecommendTypeName = str;
        }

        public Date getCreationDate() {
            return this.CreationDate;
        }

        public void setCreationDate(Date date) {
            this.CreationDate = date;
        }

        public String toString() {
            return "DayRecommendTypeBean{DayRecommendTypeId='" + this.DayRecommendTypeId + "', DayRecommendTypeName='" + this.DayRecommendTypeName + "', CreationDate=" + this.CreationDate + '}';
        }
    }

    /* compiled from: DailySuggestionModel.java */
    public static class DefaultTaskExecutor {
        private String drH;
        private String drI;

        public String getKey() {
            return this.drH;
        }

        public void setKey(String str) {
            this.drH = str;
        }

        public String getValue() {
            return this.drI;
        }

        public void setValue(String str) {
            this.drI = str;
        }

        public String toString() {
            return "InfoBean{Key='" + this.drH + "', Value='" + this.drI + "'}";
        }
    }

    /* compiled from: DailySuggestionModel.java */
    public static class SafeIterableMap {
        private String bHO;
        private String drK;
        private String drL;

        public String getMusicTitle() {
            return this.drK;
        }

        public void setMusicTitle(String str) {
            this.drK = str;
        }

        public String getEditor() {
            return this.bHO;
        }

        public void setEditor(String str) {
            this.bHO = str;
        }

        public String getDataSource() {
            return this.drL;
        }

        public void setDataSource(String str) {
            this.drL = str;
        }

        public String toString() {
            return "MusicBean{MusicTitle='" + this.drK + "', Editor='" + this.bHO + "', DataSource='" + this.drL + "'}";
        }
    }

    /* compiled from: DailySuggestionModel.java */
    public static class R {
        private String drF;
        private String drG;

        public String getContentTitle() {
            return this.drF;
        }

        public void setContentTitle(String str) {
            this.drF = str;
        }

        public String getContent() {
            return this.drG;
        }

        public void setContent(String str) {
            this.drG = str;
        }

        public String toString() {
            return "BodyBean{ContentTitle='" + this.drF + "', Content='" + this.drG + "'}";
        }
    }

    /* compiled from: DailySuggestionModel.java */
    public static class TaskExecutor {
        private String Name;
        private String PictureUrl;
        private String drJ;

        public String getPictureUrl() {
            return this.PictureUrl;
        }

        public void setPictureUrl(String str) {
            this.PictureUrl = str;
        }

        public String getName() {
            return this.Name;
        }

        public void setName(String str) {
            this.Name = str;
        }

        public String getDuty() {
            return this.drJ;
        }

        public void setDuty(String str) {
            this.drJ = str;
        }

        public String toString() {
            return "MainOfficeWorkersBean{PictureUrl='" + this.PictureUrl + "', Name='" + this.Name + "', Duty='" + this.drJ + "'}";
        }
    }

    /* compiled from: DailySuggestionModel.java */
    public static class FastSafeIterableMap {
        private String drH;
        private String drI;

        public String getKey() {
            return this.drH;
        }

        public void setKey(String str) {
            this.drH = str;
        }

        public String getValue() {
            return this.drI;
        }

        public void setValue(String str) {
            this.drI = str;
        }
    }

    /* compiled from: DailySuggestionModel.java */
    public static class Function {
        private String drH;
        private String drI;

        public String getKey() {
            return this.drH;
        }

        public void setKey(String str) {
            this.drH = str;
        }

        public String getValue() {
            return this.drI;
        }

        public void setValue(String str) {
            this.drI = str;
        }
    }

    public String toString() {
        return "DailySuggestionModel{DayRecommendId='" + this.dry + "', DayRecommendTypeId='" + this.DayRecommendTypeId + "', Title='" + this.drz + "', PictureUrl='" + this.PictureUrl + "', Editor='" + this.bHO + "', CreationTime=" + this.drA + ", PublishTime=" + this.drB + ", Description='" + this.Description + "', EndComment='" + this.drC + "', ForwardUrl='" + this.drD + "', DayRecommendType=" + this.drE + ", Info=" + this.Info + ", Music=" + this.Music + ", Body=" + this.Body + ", Tags=" + this.Tags + ", MainOfficeWorkers=" + this.MainOfficeWorkers + ", SourceUrl=" + this.SourceUrl + ", MovieSourceUrl=" + this.MovieSourceUrl + ", RelatedCommodity=" + this.RelatedCommodity + '}';
    }
}
