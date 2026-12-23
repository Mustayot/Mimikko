package org.mimikko.launcher.companion;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** The selected Cubism 2 descriptor's optional L2DPose, owned by one renderer and model. */
final class ClassicPose {
    private static final int MAX_GROUPS = 64;
    private static final int MAX_IDS = 512;

    interface Model {
        int parameterIndex(String id);
        int partIndex(String id);
        float parameter(int index);
        void parameter(int index, float value);
        float opacity(int index);
        void opacity(int index, float value);
    }

    static final class Definition {
        private final List<List<Part>> groups;

        private Definition(List<List<Part>> groups) {
            this.groups = groups;
        }

        static Definition parse(Object raw) {
            List<?> groups = list(object(raw).get("parts_visible"));
            if (groups.size() > MAX_GROUPS) throw new IllegalArgumentException("Pose group count");
            int remaining = MAX_IDS;
            List<List<Part>> definitions = new ArrayList<>();
            for (Object group : groups) {
                List<?> rows = list(object(group).get("group"));
                if (rows.size() > remaining) throw new IllegalArgumentException("Pose part count");
                remaining -= rows.size();
                List<Part> parts = new ArrayList<>();
                for (Object row : rows) {
                    Map<?, ?> fields = object(row);
                    String id = id(fields.get("id"));
                    List<String> links = new ArrayList<>();
                    if (fields.containsKey("link")) {
                        List<?> rawLinks = list(fields.get("link"));
                        if (rawLinks.size() > remaining) {
                            throw new IllegalArgumentException("Pose link count");
                        }
                        remaining -= rawLinks.size();
                        for (Object link : rawLinks) links.add(id(link));
                    }
                    parts.add(new Part(id, links));
                }
                definitions.add(parts);
            }
            return new Definition(definitions);
        }

        private static Map<?, ?> object(Object value) {
            if (!(value instanceof Map)) throw new IllegalArgumentException("Pose object");
            return (Map<?, ?>) value;
        }

        private static List<?> list(Object value) {
            if (!(value instanceof List)) throw new IllegalArgumentException("Pose array");
            return (List<?>) value;
        }

        private static String id(Object value) {
            if (!(value instanceof String)) throw new IllegalArgumentException("Pose part ID");
            String id = (String) value;
            if (id.length() > 128 || id.trim().isEmpty()) {
                throw new IllegalArgumentException("Pose part ID");
            }
            for (int i = 0; i < id.length(); i++) {
                if (Character.isISOControl(id.charAt(i))) {
                    throw new IllegalArgumentException("Pose part ID");
                }
            }
            return id;
        }
    }

    private static final class Part {
        private final String id;
        private final List<String> links;

        private Part(String id, List<String> links) {
            this.id = id;
            this.links = links;
        }
    }

    private static final class BoundPart {
        private final int index, visibility;
        private final int[] links;

        private BoundPart(int index, int visibility, int[] links) {
            this.index = index;
            this.visibility = visibility;
            this.links = links;
        }
    }

    private final Definition definition;
    private final Model model;
    private final List<BoundPart[]> groups = new ArrayList<>();
    private boolean started;
    private long previous;

    ClassicPose(Definition definition, Model model) {
        this.definition = definition;
        this.model = model;
    }

    void apply(long now) {
        float elapsed = 0f;
        if (!started) {
            initialize();
            started = true;
        } else if (now >= previous) {
            elapsed = (now - previous) / 1000f;
        }
        previous = now;
        for (BoundPart[] group : groups) {
            apply(group, elapsed);
            for (BoundPart part : group) {
                if (part.index < 0 || part.links.length == 0) continue;
                float alpha = model.opacity(part.index);
                for (int link : part.links) {
                    if (link >= 0) model.opacity(link, alpha);
                }
            }
        }
    }

    private void initialize() {
        for (List<Part> parts : definition.groups) {
            BoundPart[] group = new BoundPart[parts.size()];
            for (int i = 0; i < parts.size(); i++) {
                Part part = parts.get(i);
                int visible = model.parameterIndex("VISIBLE:" + part.id);
                int index = model.partIndex(part.id);
                if (visible >= 0) model.parameter(visible, 1f);
                int[] links = new int[index >= 0 ? part.links.size() : 0];
                if (index >= 0) {
                    float alpha = visible >= 0 && model.parameter(visible) != 0f ? 1f : 0f;
                    model.opacity(index, alpha);
                    if (visible >= 0) model.parameter(visible, alpha);
                    for (int j = 0; j < links.length; j++) {
                        String link = part.links.get(j);
                        int linkVisible = model.parameterIndex("VISIBLE:" + link);
                        links[j] = model.partIndex(link);
                        if (linkVisible >= 0) model.parameter(linkVisible, 1f);
                    }
                }
                group[i] = new BoundPart(index, visible, links);
            }
            groups.add(group);
        }
    }

    private void apply(BoundPart[] group, float elapsed) {
        int active = 0;
        float alpha = 1f;
        for (int i = 0; i < group.length; i++) {
            BoundPart part = group[i];
            if (part.index >= 0 && part.visibility >= 0 && model.parameter(part.visibility) != 0f) {
                active = i;
                alpha = model.opacity(part.index) + elapsed / .5f;
                if (alpha > 1f) alpha = 1f;
                break;
            }
        }
        // L2DPose's coverage ceiling limits bleed through during the 0.5s cross-fade.
        float remainder = 1f - alpha;
        float ceiling = alpha < .5f ? (-.5f * alpha) / .5f + 1f : remainder * .5f / .5f;
        if ((1f - ceiling) * remainder > .15f) ceiling = 1f - .15f / remainder;
        for (int i = 0; i < group.length; i++) {
            int part = group[i].index;
            if (part < 0) continue;
            if (i == active) {
                model.opacity(part, alpha);
            } else {
                float current = model.opacity(part);
                model.opacity(part, current > ceiling ? ceiling : current);
            }
        }
    }
}
