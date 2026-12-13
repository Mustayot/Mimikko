package com.android.launcher3;

/**
 * Provisional compatibility keys for P3.seed: exact Android identities, not packages to install.
 * The F numbers are source lines in archived/decoded/res/xml/h.xml. Expanded class names match
 * ComponentName.flattenToString(). Keep spelling, including the apparent typo in the tools group.
 */
final class ClassicPresets {
    private ClassicPresets() {}

    static final String[][] GROUPS = {
        { // Media, F6–26
            "tv.danmaku.bili/tv.danmaku.bili.ui.splash.SplashActivity",
            "com.qq.ac.android/com.qq.ac.android.ui.SplashActivity",
            "com.ximalaya.ting.android/com.ximalaya.ting.android.activity.Iogin.WelcomeActivity",
            "fm.qingting.qtradio/fm.qingting.qtradio.WelcomeActivity",
            "com.yibasan.lizhifm/com.yibasan.lizhifm.activities.EntryPointActivity",
            "com.tencent.qqmusic/com.tencent.qqmusic.activity.AppStarterActivity",
            "com.duomi.android/com.duomi.android.DMLauncher",
            "com.kanjian.music/com.kanjian.music.ui.activity.other.SplashActivity",
            "com.letv.android.client/com.letv.android.client.activity.SplashActivity",
            "cn.kuwo.player/cn.kuwo.player.activities.EntryActivity",
            "com.kugou.android/com.kugou.android.app.splash.SplashActivityy",
            "com.youku.phone/com.youku.phone.ActivityWelcome",
            "com.tencent.qqlive/com.tencent.qqlive.ona.activity.WelcomeActivity",
            "vmovier.com.activity/vmovier.com.activity.ui.login.SplashActivity",
            "com.netease.cloudmusic/com.netease.cloudmusic.activity.LoadingActivity",
            "com.yinyuetai.ui/com.yinyuetai.ui.activity.SplashActivity",
            "fm.xiami.main/fm.xiami.main.SplashActivity",
            "com.qiyi.video/com.qiyi.video.WelcomeActivity",
            "com.gwsoft.imusic.controller/com.gwsoft.imusic.controller.LoadingActivity",
            "com.xilu.wybz/com.xilu.wybz.ui.SplashAcitivity",
            "com.meizu.media.music/com.meizu.media.music.MusicActivity"
        },
        { // Photography and beauty, F29–55
            "com.meitu.meiyancamera/com.meitu.meiyancamera.MyxjActivity",
            "com.meitu.meipaimv/com.meitu.meipaimv.StartupActivity",
            "my.beautyCamera/my.beautyCamera.PocoCamera",
            "com.baiwang.styleinstabox/com.baiwang.styleinstabox.activity.Main3Activity",
            "com.cyberlink.youperfect/com.cyberlink.youperfect.activity.SplashActivity",
            "com.smartereye.xiaoka/com.smartereye.xiaoka.navigation.NaviActivity",
            "com.ucamera.ucam/com.ucamera.ucam.StartupActivity",
            "com.meitu.kankan/com.meitu.kankan.GalleryPickerActivity",
            "com.by.butter.camera/com.by.butter.camera.activity.SplashScreenActivity",
            "com.commsource.beautyplus/com.commsource.beautyplus.HomeActivity",
            "com.happybees.watermark/com.happybees.watermark.activity.SplashFragmentAct",
            "vStudio.Android.Camera360/vStudio.Android.Camera360.activity.CameraActivity",
            "com.wantu.activity/com.wantu.activity.SplashScreenActivity",
            "com.meitu.makeup/com.meitu.makeup.startup.activity.MakeupStartupActivity",
            "com.tencent.ttpic/com.tencent.ttpic.module.MainActivity",
            "com.rcplatform.fontphoto/com.rcplatform.fontphoto.activity.SplashActivity",
            "com.mt.mtxx.mtxx/com.mt.mtxx.mtxx.TopViewActivity",
            "me.airtake/me.airtake.camera2.CameraActivity",
            "my.PCamera/my.PCamera.PocoCamera",
            "com.meitu.poster/com.meitu.poster.startup.SplashActivity",
            "com.cyworld.camera/com.cyworld.camera.CameraMain",
            "com.jike.searchimage/com.jike.searchimage.ui.ActivityMain",
            "com.mt.mttt/com.mt.mttt.activity.MtttActivity",
            "com.mt.mtgif/com.mt.mtgif.ActivityTopView",
            "com.cam001.crazyface/com.cam001.crazyface.StartActivity",
            "com.rongcai.show/com.rongcai.show.LaunchActivity",
            "com.immomo.momo/com.immomo.momo.android.activity.WelcomeActivity"
        },
        { // Social, F58–65
            "com.tencent.mobileqq/com.tencent.mobileqq.activity.SplashActivity",
            "com.baidu.tieba/com.baidu.tieba.LogoActivity",
            "com.tencent.mm/com.tencent.mm.ui.LauncherUI",
            "com.sina.weibo/com.sina.weibo.SplashActivity",
            "com.huajiao/com.huajiao.cover.CoverActivity",
            "com.panda.videoliveplatform/com.panda.videoliveplatform.activity.WelcomeActivity",
            "com.meelive.ingkee/com.meelive.ingkee.v1.ui.activity.IngkeeLauncher",
            "com.blinnnk.kratos/com.blinnnk.kratos.view.activity.MainActivity"
        },
        { // Leisure, F68–69
            "com.tencent.peng/com.tencent.peng.RedGame",
            "com.tencent.tmgp.cf/com.tencent.tmgp.cf.AFMainActivity"
        },
        { // Shopping, F72–84
            "com.jingdong.app.mall/com.jingdong.app.mall.main.MainActivity",
            "com.tmall.wireless/com.tmall.wireless.maintab.module.TMMainTabActivity",
            "com.achievo.vipshop/com.achievo.vipshop.activity.LodingActivity",
            "com.suning.mobile.ebuy/com.suning.mobile.ebuy.base.host.InitialActivit",
            "com.ricebook.highgarden/com.ricebook.highgarden.ui.LandingActivity",
            "com.ganji.android/com.ganji.android.control.LaunchActivity",
            "com.wanmeizhensuo.zhensuo/com.wanmeizhensuo.zhensuo.module.personal.ui.SplashActivity",
            "com.feiniu.market/com.feiniu.market.start.activity.WelcomeActivity",
            "com.dangdang.buy2/com.dangdang.buy2.StratupActivity",
            "com.juanpi.ui/com.juanpi.ui.JPWelcomeActivity",
            "com.husor.mizhe/com.husor.mizhe.activiry.SplashActivity",
            "com.husor.beibei/com.husor.beibei.activity.SplashActivity",
            "com.taobao.taobao/com.taobao.tao.welcome.Welcome"
        },
        { // Tools, F87–106
            "com.and.colourmedia.ewifi/com.and.colourmedia.ewifi.activity.LogoActivity",
            "com.intsig.camscanner/com.intsig.camscanner.WelcomeActivity",
            "com.screeclibinvoke/com.screeclibinvoke.ui.activity.AppstartActivity",
            "com.zxm.getappclassname/com.zxm.getappclassname.GetMainActivity",
            "com.tsf.shell/com.tsf.shell.ShellActivity",
            "com.baidu.searchbo×/com.baidu.searchbo×.SplashActivity",
            "com.iflytek.inputmethod/com.iflytek.inputmethod.LauncherActivity",
            "com.UCMobile/com.UCMobile.main.UCMobile",
            "com.liulishuo.engzo/com.liulishuo.engzo.app.activity.LauncherActivity",
            "com.youdao.dict/com.youdao.dict.activity.LaunchActivity",
            "cn.dict.android.pro/cn.dict.android.pro.activity.SplashActivity",
            "com.esbook.reader/com.esbook.reader.activity.ActLoading",
            "com.fenbi.android.solar/com.fenbi.android.solar.activity.SplashActivity",
            "com.duia.cet6/com.duia.cet6.ui.welcome.WelcomeActivity",
            "com.baidu.homework/com.baidu.homework.activity.init.InitActivity",
            "com.youdao.translator/com.youdao.translator.activity.LaunchActivity",
            "cn.com.langeasy.LangEasyLexis/cn.com.langeasy.LangEasyLexis.activity.SplashActivity",
            "com.shanbay.words/com.shanbay.words.startup.SplashActivity",
            "com.wenba.bangbang/com.wenba.bangbang.activity.CoverActivity",
            "com.sogou.activity.src/com.sogou.activity.src.SplashActivity"
        },
        { // News and reading, F109–125
            "com.tencent.reading/com.tencent.reading.activity.SplashActivity",
            "com.tencent.news/com.tencent.news.activity.SplashActivity",
            "bubei.tingshu/bubei.tingshu.ui.LOGOActivity",
            "com.ss.android.essay.joke/com.ss.android.essay.joke.activity.SplashActivity",
            "com.zhihu.android/com.zhihu.android.app.ui.activity.LauncherActivity",
            "com.ruguoapp.jike/com.ruguoapp.jike.business.main.ui.SplashActivity",
            "com.pianke.client/com.pianke.client.ui.activity.SplashActivity",
            "com.ss.dndroid.article.news/com.ss.dndroid.article.news.activity.SplashActivity",
            "com.kuaikan.comic/com.kuaikan.comic.ui.LaunchActivity",
            "com.qdaily.ui/com.qdaily.ui.LauncherActivity",
            "com.ushaqi.zhuishushenqi/com.ushaqi.zhuishushenqi.ui.SplashActivity",
            "com.qq.reader/com.qq.reader.activity.SplashActivity",
            "com.budejie.www/com.budejie.www.activity.LaucherActivity",
            "com.happyjuzi.apps.juzi/com.happyjuzi.apps.juzi.MainActivity",
            "com.sohu.newsclient/com.sohu.newsclient.app.SplashActivity",
            "com.wallstreetcn.news/com.wallstreetcn.news.Root.SplashActivity",
            "com.hupu.games/com.hupu.games.activity.LaunchActivity"
        },
        { // Everyday life, F128–138
            "com.eg.android.AlipayGphone/com.eg.android.AlipayGphone.AlipayLogin",
            "com.sankuai.meituan/com.sankuai.meituan.activity.Welcome",
            "com.sankuai.meituan.takeoutnew/com.sankuai.meituan.takeoutnew.ui.page.boot.WelcomeActivity",
            "me.ele/me.ele.Launcher",
            "com.diguayouxi/com.diguayouxi.ui.FirstActivity",
            "ctrip.android.view/ctrip.android.view.home.CtripDeclarationActivity",
            "com.gotokeep.keep/com.gotokeep.keep.activity.SplashActivity",
            "com.fittimellc.fittime/com.fittimellc.fittime.module.entry.splash.SplashActivity",
            "com.moji.mjweather/com.moji.mjweather.LauncherActivity",
            "com.tencent.map/com.tencent.map.WelcomeActivity",
            "com.baidu.netdisk/com.baidu.netdisk.ui.Navigate"
        }
    };
}
