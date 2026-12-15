import fs from 'node:fs';
import path from 'node:path';
import { createHash } from 'node:crypto';
import { fileURLToPath, pathToFileURL } from 'node:url';

const allowed = {
    alert: '108939559b94a1f6d5c0de41f359f1daa0a1ca985f84272493875a3c93b3b437',
    idle: '2070fa908552f00a7a115d347c5984f4a3446785352edec7aa4a3472522122b0',
    sleep: '16d40e5ddbd001e7cb79aaa42e2e99809ed547475630568d784cbbf08f2e979e',
    system: 'd4db725c8164c3beff7e1e0bcd1acfd2a12ec6c4284d2c454f7f348c90eb9615',
    talk: '3b41b7aacf3f047699d9c6311b908343aabead331e87659e671ffa769c3e1ca7',
};
const args = process.argv.slice(2);
const exports = new Map([
    ['--idle-sequence', ['idle']],
    ['--idle-sleep-sequences', ['idle', 'sleep']],
]);
if (args.length !== 2 && (args.length !== 3 || !exports.has(args[2]))) {
    throw Error('Usage: node render.mjs <verified-dotlottie-package> <new-output> [--idle-sequence | --idle-sleep-sequences]');
}
const sequences = exports.get(args[2]) ?? [];
const [sdk, output] = args.slice(0, 2).map(value => path.resolve(value));
const repo = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '../..');
const target = path.join(fs.realpathSync(path.dirname(output)), path.basename(output));
if (path.relative(repo, target).split(path.sep)[0] !== '..') throw Error('Use an output outside the repository');
const pkg = JSON.parse(fs.readFileSync(path.join(sdk, 'package.json'), 'utf8'));
if (pkg.name !== '@lottiefiles/dotlottie-web' || pkg.version !== '0.83.2') throw Error('Unexpected renderer');
const wasm = fs.readFileSync(path.join(sdk, 'dist', 'dotlottie-player.wasm'));
const { DotLottie } = await import(pathToFileURL(path.join(sdk, 'dist', 'index.js')));
DotLottie.setWasmUrl('data:application/wasm;base64,' + wasm.toString('base64'));
fs.mkdirSync(target, { mode: 0o700 }); // Never overwrite existing scratch evidence.
const hash = value => createHash('sha256').update(value).digest('hex');
const metadata = [];
for (const [name, fingerprint] of Object.entries(allowed)) {
    const data = fs.readFileSync(path.join(repo, 'archived/decoded/assets/lottie/mmn', name + '.json'), 'utf8');
    if (hash(data) !== fingerprint) throw Error('Unexpected source asset: ' + name);
    const { w: width, h: height, assets, fr: fps, ip, op } = JSON.parse(data);
    if (width !== 115 || height !== 115 || !Array.isArray(assets) || assets.length !== 0) {
        throw Error('Unexpected external/composition inputs: ' + name);
    }
    const player = new DotLottie({
        canvas: { width, height }, data, autoplay: false, loop: false,
        useFrameInterpolation: false, renderConfig: { devicePixelRatio: 1, autoResize: false },
    });
    try {
        await new Promise((resolve, reject) => {
            const timer = setTimeout(() => reject(Error('Load timed out: ' + name)), 10_000);
            player.addEventListener('load', () => {
                clearTimeout(timer);
                resolve();
            });
            player.addEventListener('loadError', () => {
                clearTimeout(timer);
                reject(Error('Could not load: ' + name));
            });
        });
        const frames = Math.floor(player.totalFrames);
        if (frames !== op - ip || frames < 1 || frames > 120) throw Error('Unexpected frame count: ' + name);
        const unique = new Set();
        const sequence = sequences.includes(name) ? [] : null;
        let minimumCoverage = width * height;
        let maximumCoverage = 0;
        for (let index = 0; index < frames; index++) {
            player.setFrame(index);
            const pixels = Buffer.from(player.buffer ?? []);
            if (pixels.length !== width * height * 4) throw Error('Missing frame: ' + name);
            let drawn = 0;
            for (let offset = 3; offset < pixels.length; offset += 4) drawn += Number(pixels[offset] > 0);
            minimumCoverage = Math.min(minimumCoverage, drawn);
            maximumCoverage = Math.max(maximumCoverage, drawn);
            unique.add(hash(pixels));
            if (sequence !== null) sequence.push(pixels);
            if (index === 0 || index === Math.floor(frames / 2) || index === frames - 1) {
                fs.writeFileSync(path.join(target, name + '-' + index + '.rgba'), pixels, { flag: 'wx' });
            }
        }
        if (minimumCoverage === 0 || maximumCoverage === width * height || unique.size < 2) {
            throw Error('Empty, opaque or static animation: ' + name);
        }
        if (sequence !== null) fs.writeFileSync(path.join(target, name + '-sequence.rgba'),
            Buffer.concat(sequence), { flag: 'wx' });
        metadata.push({ name, width, height, frames, fps, distinctFrames: unique.size,
            coverage: [minimumCoverage, maximumCoverage], inputSha256: fingerprint });
    } finally {
        player.destroy();
    }
}
fs.writeFileSync(path.join(target, 'evidence.json'), JSON.stringify(metadata, null, 2) + '\n', { flag: 'wx' });
console.log(JSON.stringify(metadata));
