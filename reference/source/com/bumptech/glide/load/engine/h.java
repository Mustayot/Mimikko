package com.bumptech.glide.load.engine;

import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.EncodeStrategy;

/* compiled from: DiskCacheStrategy.java */
/* loaded from: classes.dex */
public abstract class h {
    public static final h azI = new h() { // from class: com.bumptech.glide.load.engine.h.1
        @Override // com.bumptech.glide.load.engine.h
        public boolean xI() {
            return true;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean xJ() {
            return true;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean b(DataSource dataSource) {
            return dataSource == DataSource.REMOTE;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean a(boolean z, DataSource dataSource, EncodeStrategy encodeStrategy) {
            return (dataSource == DataSource.RESOURCE_DISK_CACHE || dataSource == DataSource.MEMORY_CACHE) ? false : true;
        }
    };
    public static final h azJ = new h() { // from class: com.bumptech.glide.load.engine.h.2
        @Override // com.bumptech.glide.load.engine.h
        public boolean a(boolean z, DataSource dataSource, EncodeStrategy encodeStrategy) {
            return false;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean b(DataSource dataSource) {
            return false;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean xI() {
            return false;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean xJ() {
            return false;
        }
    };
    public static final h azK = new h() { // from class: com.bumptech.glide.load.engine.h.3
        @Override // com.bumptech.glide.load.engine.h
        public boolean a(boolean z, DataSource dataSource, EncodeStrategy encodeStrategy) {
            return false;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean xI() {
            return false;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean xJ() {
            return true;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean b(DataSource dataSource) {
            return (dataSource == DataSource.DATA_DISK_CACHE || dataSource == DataSource.MEMORY_CACHE) ? false : true;
        }
    };
    public static final h azL = new h() { // from class: com.bumptech.glide.load.engine.h.4
        @Override // com.bumptech.glide.load.engine.h
        public boolean b(DataSource dataSource) {
            return false;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean xI() {
            return true;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean xJ() {
            return false;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean a(boolean z, DataSource dataSource, EncodeStrategy encodeStrategy) {
            return (dataSource == DataSource.RESOURCE_DISK_CACHE || dataSource == DataSource.MEMORY_CACHE) ? false : true;
        }
    };
    public static final h azM = new h() { // from class: com.bumptech.glide.load.engine.h.5
        @Override // com.bumptech.glide.load.engine.h
        public boolean xI() {
            return true;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean xJ() {
            return true;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean b(DataSource dataSource) {
            return dataSource == DataSource.REMOTE;
        }

        @Override // com.bumptech.glide.load.engine.h
        public boolean a(boolean z, DataSource dataSource, EncodeStrategy encodeStrategy) {
            return ((z && dataSource == DataSource.DATA_DISK_CACHE) || dataSource == DataSource.LOCAL) && encodeStrategy == EncodeStrategy.TRANSFORMED;
        }
    };

    public abstract boolean a(boolean z, DataSource dataSource, EncodeStrategy encodeStrategy);

    public abstract boolean b(DataSource dataSource);

    public abstract boolean xI();

    public abstract boolean xJ();
}
