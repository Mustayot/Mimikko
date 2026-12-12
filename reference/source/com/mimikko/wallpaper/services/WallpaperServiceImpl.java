package com.mimikko.wallpaper.services;

import android.app.Service;
import android.content.Intent;
import android.os.Binder;
import android.os.IBinder;
import android.os.RemoteException;
import android.support.annotation.Nullable;
import com.mimikko.mimikkoui.wallpaper_service.IWallpaperService;
import def.bmo;

/* loaded from: classes2.dex */
public class WallpaperServiceImpl extends Service implements IWallpaperService {
    private Binder dxL = new IWallpaperService.Stub() { // from class: com.mimikko.wallpaper.services.WallpaperServiceImpl.1
        @Override // com.mimikko.mimikkoui.wallpaper_service.IWallpaperService
        public void checkWeeklyWallpaper() throws RemoteException {
            WallpaperServiceImpl.this.checkWeeklyWallpaper();
        }

        @Override // com.mimikko.mimikkoui.wallpaper_service.IWallpaperService
        public void checkRandomWallpaper() throws RemoteException {
            bmo.hz(WallpaperServiceImpl.this.getApplicationContext());
        }
    };

    @Override // android.os.IInterface
    public IBinder asBinder() {
        return null;
    }

    @Override // android.app.Service
    @Nullable
    public IBinder onBind(Intent intent) {
        return this.dxL;
    }

    @Override // com.mimikko.mimikkoui.wallpaper_service.IWallpaperService
    public void checkWeeklyWallpaper() throws RemoteException {
        bmo.hy(getApplicationContext());
    }

    @Override // com.mimikko.mimikkoui.wallpaper_service.IWallpaperService
    public void checkRandomWallpaper() throws RemoteException {
        bmo.hz(getApplicationContext());
    }
}
