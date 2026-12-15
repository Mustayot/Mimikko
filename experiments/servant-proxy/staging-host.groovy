// Host-only boundary check; this file does not run Gradle or assemble anything.
import java.nio.file.Files

class Sink {
    File entry
    void srcDir(File source) { entry=source }
    void srcFile(File source) { entry=source }
    void set(File source) { entry=source }
}

assert this.args.size() == 4: 'usage: <repo> <new-scratch-dir> <idle.webp> <sleep.webp>'
def (repo, output, idle, sleep) = this.args.collect { new File(it).canonicalFile }
assert !output.exists() && output.parentFile.isDirectory() && !output.toPath().startsWith(repo.toPath())
def fake = new File(output, 'fake-repo')
assert output.mkdir() && fake.mkdir()
def vectors = 'archived/decoded/res/drawable'
assert new File(fake, vectors).mkdirs()
['fv.xml', 'fw.xml'].each { name ->
    def origin = new File(repo, vectors + '/' + name)
    new File(fake, vectors + '/' + name).bytes = origin.bytes
}
def scriptFile = new File(repo, 'app/local-servant-proxy.gradle')
def staged = { props, enabled, flags ->
    def target = new Sink()
    def assets = new Sink()
    def res = new Sink()
    def java = new Sink()
    def manifest = new Sink()
    def values = new Binding([
        gradle: [startParameter : [
            projectProperties: ['localServantProxy':'true', 'servantProxyIdle':idle.path] + props,
            taskNames: enabled ? [':app:assembleDebug'] : [':app:assembleRelease'],
            offline: flags, buildCacheEnabled: false, configurationCacheRequested: false
        ]],
        layout: [buildDirectory: target],
        rootProject: [projectDir:fake, file:{ String path -> new File(fake,path) }],
        android: [sourceSets: [debug : [assets:assets, res:res, java:java, manifest:manifest]]]
    ])
    new GroovyShell(values).evaluate(
        scriptFile.text + '\nclass GradleException extends RuntimeException { GradleException(String text) { super(text) } }\n'
    )
    assert target.entry == new File(fake, 'build/private-servant-proxy-preview')
    return assets.entry
}
def two = staged(['servantProxySleep':sleep.path], true, true)
assert new File(two, 'local-m266/idle.webp').bytes == idle.bytes
assert new File(two, 'local-m266/sleep.webp').bytes == sleep.bytes
def one = staged([:], true, true)
assert one != two
assert new File(one, 'local-m266/idle.webp').bytes == idle.bytes
assert !new File(one, 'local-m266/sleep.webp').exists()
def expectRefusal = { values, enabled, offline, fragment ->
    try {
        staged(values, enabled, offline)
        assert false : 'guard accepted a forbidden input'
    } catch(RuntimeException rejected) {
        assert rejected.message.contains(fragment)
    }
}
File wrong = new File(fake.parentFile, 'wrong.webp')
byte[] bytes = sleep.bytes
bytes[0] = (byte) (bytes[0] ^ 1)
wrong.bytes = bytes
expectRefusal(['servantProxySleep':wrong.path], true, true, 'Unexpected local M266 animation output')
def symlink = new File(fake.parentFile, 'redirected.webp')
Files.createSymbolicLink(symlink.toPath(), sleep.toPath())
expectRefusal(['servantProxySleep':symlink.path], true, true, 'Use the exact generated animation outside')
expectRefusal(['servantProxySleep':sleep.path], false, true, 'requires the isolated offline debug command')
expectRefusal(['servantProxySleep':sleep.path], true, false, 'requires the isolated offline debug command')
assert new File(two, 'local-m266/sleep.webp').bytes == sleep.bytes
assert !new File(one, 'local-m266/sleep.webp').exists()
println 'M266 staging host: valid two clips, back to idle-only, digest/symlink/release/online rejection PASS'
