import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import java.security.MessageDigest;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.stream.Stream;
import javax.xml.XMLConstants;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import org.w3c.dom.Document;
import org.w3c.dom.Element;

/** Projects retained P8 Weather & Time previews and qualified live decoration into isolated local debug only. */
class PrepareWeatherClockArt {
    private static final String ANDROID = "http://schemas.android.com/apk/res/android";
    private static final String XXHDPI = "drawable-xxhdpi/";

    // r.xml assigns each preview to its exact horizontal or tall provider.
    private record Art(String archived, String resource, int bytes, String sha256) {
        Path input(Path root) { return root.resolve(XXHDPI + archived + ".png"); }
        String output() { return XXHDPI + resource + ".png"; }
        String drawable() { return "@drawable/" + resource; }
    }

    private static final Art HORIZONTAL_PICKER = new Art("a2k", "weather_clock_horizontal_picker", 7823,
            "4261c2203daa0bdfdefe2f4d962083da1be50185d5a9430761c503ff5c4aaa25");
    private static final Art TALL_PICKER = new Art("a2n", "weather_clock_tall_picker", 3416,
            "b5222207377bd08e93f5e36dc03488639b0c648c1b0dc145d1612ecfb1464034");
    private static final Art HORIZONTAL_ART = new Art("a37", "weather_clock_landscape_pixels", 4264,
            "17e208ea1b981d618abede5d9b18fc671132e1f0bba3a2cb369287338831c43f");
    private static final Art TALL_ART = new Art("a46", "weather_clock_tall_pixels", 6485,
            "ddac6daadfbdcbd5deee4cd05205dbf322db2e2a0a38d1ce424a5090848a746c");
    public static void main(String[] args) throws Exception {
        if (args.length != 3) throw new IllegalArgumentException("Expected archive, maintained and output resource directories");
        Path archive = Path.of(args[0]).toAbsolutePath().normalize();
        Path stock = Path.of(args[1]);
        Path output = Path.of(args[2]);
        Art[] art = {HORIZONTAL_PICKER, TALL_PICKER};
        // A partial checkout keeps the entire stock presentation. Keep the two original previews together.
        if (Stream.of(art).anyMatch(a -> !Files.exists(a.input(archive), LinkOption.NOFOLLOW_LINKS))) return;

        Map<String, byte[]> projected = new LinkedHashMap<>();
        for (Art item : art) pin(archive, projected, item);
        projectPreview(stock, projected, "weather_clock", HORIZONTAL_PICKER);
        projectPreview(stock, projected, "weather_clock_tall", TALL_PICKER);
        // No partial artwork switch; picker registration remains independent.
        Art[] live = {HORIZONTAL_ART, TALL_ART};
        if (Stream.of(live).allMatch(a -> Files.exists(a.input(archive), LinkOption.NOFOLLOW_LINKS))) {
            for (Art item : live) pin(archive, projected, item);
            projected.put("values/weather_clock_art.xml", ("""
                    <resources>
                        <bool name="weather_clock_live_art">true</bool>
                        <item type="drawable" name="weather_clock_landscape_art">@drawable/weather_clock_landscape_pixels</item>
                        <item type="drawable" name="weather_clock_tall_art">@drawable/weather_clock_tall_pixels</item>
                    </resources>
                    """).getBytes(java.nio.charset.StandardCharsets.UTF_8));
        }
        for (var item : projected.entrySet()) {
            Path target = output.resolve(item.getKey());
            Files.createDirectories(target.getParent());
            Files.write(target, item.getValue(), StandardOpenOption.CREATE_NEW);
        }
    }

    private static void pin(Path archive, Map<String, byte[]> projected, Art item) throws Exception {
        Path file = item.input(archive);
        if (!Files.isRegularFile(file, LinkOption.NOFOLLOW_LINKS)
                || !file.equals(file.toRealPath()) || Files.size(file) != item.bytes()) {
            throw new IOException("Unexpected original Weather & Time resource: " + item.archived());
        }
        byte[] bytes;
        try (var input = Files.newInputStream(file)) {
            bytes = input.readNBytes(item.bytes() + 1);
        }
        if (bytes.length != item.bytes() || !item.sha256().equals(HexFormat.of().formatHex(
                MessageDigest.getInstance("SHA-256").digest(bytes)))) {
            throw new IOException("Unexpected original Weather & Time resource: " + item.archived());
        }
        projected.put(item.output(), bytes);
    }

    private static void projectPreview(Path stock, Map<String, byte[]> projected, String name,
            Art preview) throws Exception {
        String metadata = "xml/" + name + ".xml";
        Document provider = read(stock.resolve(metadata));
        Element widget = provider.getDocumentElement();
        if (!widget.getTagName().equals("appwidget-provider")
                || !widget.getAttributeNS(ANDROID, "initialLayout").equals("@layout/" + name)
                || widget.hasAttributeNS(ANDROID, "previewImage")) {
            throw new IOException("Unexpected Weather & Time provider: " + name);
        }
        set(widget, "previewImage", preview.drawable());
        projected.put(metadata, serialize(provider));
    }

    private static void set(Element node, String name, String value) {
        node.setAttributeNS(ANDROID, "android:" + name, value);
    }

    private static Document read(Path file) throws Exception {
        var factory = DocumentBuilderFactory.newInstance();
        factory.setNamespaceAware(true);
        factory.setFeature(XMLConstants.FEATURE_SECURE_PROCESSING, true);
        factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
        factory.setAttribute(XMLConstants.ACCESS_EXTERNAL_DTD, "");
        factory.setAttribute(XMLConstants.ACCESS_EXTERNAL_SCHEMA, "");
        return factory.newDocumentBuilder().parse(file.toFile());
    }

    private static byte[] serialize(Document document) throws Exception {
        var output = new ByteArrayOutputStream();
        TransformerFactory.newInstance().newTransformer().transform(
                new DOMSource(document), new StreamResult(output));
        return output.toByteArray();
    }
}
