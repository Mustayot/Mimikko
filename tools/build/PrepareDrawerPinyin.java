import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HexFormat;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Build-only projection of the authorized original Pinyin constants, never compiled into app code. */
final class PrepareDrawerPinyin {
    private static final int MAGIC = 0x4d505931; // MPY1, split block layout below.
    private static final int SYMBOLS = 408;
    private static final int BLOCK = 7000;
    private static final int HIGH = BLOCK / 8;
    private static final int MAX_SOURCE = 131072;
    private static final String[] FILES = {"zc.smali", "zd.smali", "ze.smali", "zf.smali"};
    private static final String[] SOURCE_SHA = {
            "6a650e673a45206adba25520dd5496d4f26155fd138ec40b103a5fd380505d78",
            "7a78653a364b74558c499833badc81ae410ee5a97fa339d5e3646ee1e3ca95a1",
            "86495d966d39ab014809548b76fb2980deb2a1bb235204f74a61ff04897fe69e",
            "703494dc54f44b7330a19a18d3d000ef710e65024a0665a120d751793603652c",
    };
    private static final Pattern BYTES = Pattern.compile(
            "(?m)^\\s*\\.array-data 1\\s*\\n([\\s\\S]*?)^\\s*\\.end array-data");
    private static final Pattern INT = Pattern.compile("const/(?:4|16) (v[0-9]+), (0x[0-9a-f]+)");
    private static final Pattern STRING = Pattern.compile("const-string (v[0-9]+), \"([A-Z^]*)\"");
    private static final Pattern STORE = Pattern.compile("aput-object (v[0-9]+), v1, (v[0-9]+)");

    public static void main(String[] args) throws Exception {
        if (args.length != 2) throw new IllegalArgumentException("usage: source-directory output-file");
        Path reference = Path.of(args[0]);
        String[] text = new String[FILES.length];
        for (int i = 0; i < FILES.length; i++) {
            Path path = reference.resolve(FILES[i]);
            if (!Files.isRegularFile(path, LinkOption.NOFOLLOW_LINKS) || Files.size(path) > MAX_SOURCE) {
                throw new IOException("Unqualified Pinyin input " + FILES[i]);
            }
            byte[] bytes = Files.readAllBytes(path);
            String digest = HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
            if (!SOURCE_SHA[i].equals(digest)) throw new IOException("Changed Pinyin input " + FILES[i]);
            text[i] = new String(bytes, StandardCharsets.US_ASCII);
        }
        String[] syllables = syllables(text[3]);
        ByteArrayOutputStream result = new ByteArrayOutputStream();
        try (DataOutputStream stream = new DataOutputStream(result)) {
            stream.writeInt(MAGIC);
            for (String syllable : syllables) {
                byte[] value = syllable.getBytes(StandardCharsets.US_ASCII);
                stream.writeByte(value.length);
                stream.write(value);
            }
            for (int block = 0; block < 3; block++) {
                Matcher arrays = BYTES.matcher(text[block]);
                if (!arrays.find()) throw new IOException("Missing high-bit array");
                byte[] high = array(arrays.group(1), HIGH);
                if (!arrays.find()) throw new IOException("Missing low-bit array");
                byte[] low = array(arrays.group(1), BLOCK);
                if (arrays.find()) throw new IOException("Extra byte array");
                for (int i = 0; i < BLOCK; i++) {
                    int value = (low[i] & 255) | ((high[i / 8] & (1 << (i % 8))) == 0 ? 0 : 256);
                    if (value >= SYMBOLS) throw new IOException("Unknown syllable index");
                }
                stream.write(high);
                stream.write(low);
            }
        }
        // Failed qualification never writes any bytes. Gradle supplies a fresh output directory.
        Files.write(Path.of(args[1]), result.toByteArray());
    }

    private static byte[] array(String body, int expected) throws IOException {
        String[] tokens = body.trim().split("\\s+");
        if (tokens.length != expected) throw new IOException("Unexpected table array size");
        byte[] result = new byte[expected];
        for (int i = 0; i < expected; i++) {
            String token = tokens[i];
            if (!token.matches("-?0x[0-9a-f]{1,2}t")) throw new IOException("Non-byte table entry");
            int number = Integer.decode(token.substring(0, token.length() - 1));
            if (number < -128 || number > 127) throw new IOException("Out-of-range byte entry");
            result[i] = (byte) number;
        }
        return result;
    }

    private static String[] syllables(String source) throws IOException {
        String[] result = new String[SYMBOLS];
        Map<String, Object> registers = new HashMap<>();
        for (String instruction : source.split("\\R")) {
            String line = instruction.trim();
            Matcher move = STRING.matcher(line);
            if (move.matches()) {
                registers.put(move.group(1), move.group(2));
                continue;
            }
            if (line.startsWith("const-string")) throw new IOException("Unknown syllable assignment");
            Matcher immediate = INT.matcher(line);
            if (immediate.matches()) {
                registers.put(immediate.group(1), Integer.decode(immediate.group(2)));
                continue;
            }
            Matcher transfer = STORE.matcher(line);
            if (!transfer.matches()) continue;
            Object value = registers.get(transfer.group(1));
            Object slot = registers.get(transfer.group(2));
            if (!(value instanceof String) || !(slot instanceof Integer)) throw new IOException("Invalid table register");
            int i = (int) slot;
            String reading = (String) value;
            if (i < 0 || i >= SYMBOLS || result[i] != null || reading.length() > 6
                    || (reading.indexOf('^') >= 0 && !"E^".equals(reading))
                    || (i == 0 ? !reading.isEmpty() : reading.isEmpty())) throw new IOException("Invalid syllable slot");
            result[i] = reading;
        }
        if (Arrays.asList(result).contains(null)) throw new IOException("Incomplete syllable table");
        return result;
    }
}
