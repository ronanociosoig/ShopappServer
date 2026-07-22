import Foundation

// MARK: - SeedData

enum SeedData {

    // MARK: - UUID helpers

    private static func uuid(_ prefix: String, _ n: Int) -> UUID {
        UUID(uuidString: String(format: "00000000-0000-0000-\(prefix)-%012X", n))!
    }

    // MARK: - Catalogue helper

    private struct Row {
        let n: Int
        let name: String
        let description: String
        let price: Decimal
        let category: String
        let available: Bool
        let colours: [(name: String, hex: String)]
        let guarantee: Bool

        init(_ n: Int, _ name: String, _ desc: String, _ price: Decimal, _ cat: String,
             available: Bool = true, colours: [(String, String)] = [], guarantee: Bool = false) {
            self.n = n; self.name = name; self.description = desc; self.price = price
            self.category = cat; self.available = available
            self.colours = colours.map { (name: $0.0, hex: $0.1) }
            self.guarantee = guarantee
        }
    }

    // MARK: - 88-product catalogue (Electronics 1-22, Furniture 23-44, Garden 45-66, Kitchen 67-88)

    private static let catalogue: [Row] = [
        // MARK: Electronics (1–22)
        Row(1,  "MacBook Pro 16\"",
            "Apple M3 Pro chip, 18 GB RAM, up to 22-hour battery. The ultimate professional laptop. Available in Space Black, Silver, and Space Grey.",
            2499.99, "Electronics",
            colours: [("Space Black","2C2C2E"),("Silver","E8E8ED"),("Space Grey","6E6E73")], guarantee: true),

        Row(2,  "MacBook Air 15\"",
            "Thin and light with M2 chip, 15-inch Liquid Retina display, and all-day battery life. Available in Midnight, Starlight, Space Grey, and Silver.",
            1299.99, "Electronics",
            colours: [("Midnight","1B2638"),("Starlight","F5E6D2"),("Space Grey","6E6E73"),("Silver","E8E8ED")], guarantee: true),

        Row(3,  "Dell XPS 15 Laptop",
            "OLED InfinityEdge display, 13th Gen Intel Core i7, and NVIDIA GeForce RTX 4060. Available in Platinum Silver and Frost White.",
            1799.99, "Electronics",
            colours: [("Platinum Silver","C4C4C4"),("Frost White","F8F8F8")], guarantee: true),

        Row(4,  "HP Spectre x360 14\"",
            "2-in-1 convertible laptop with OLED touchscreen, Intel Core Ultra, and 360° hinge. Available in Nightfall Black, Natural Silver, and Warm Gold.",
            1499.99, "Electronics",
            colours: [("Nightfall Black","1A1A2E"),("Natural Silver","C0C8D0"),("Warm Gold","C8A04A")], guarantee: true),

        Row(5,  "Lenovo ThinkPad X1 Carbon",
            "Business ultrabook with 14-inch IPS display, Intel Core i7, and legendary keyboard.",
            1399.99, "Electronics", available: false, guarantee: true),

        Row(6,  "LG 27\" 4K Monitor",
            "27-inch UHD IPS panel with USB-C connectivity and 99% sRGB colour accuracy.",
            449.99, "Electronics", guarantee: true),

        Row(7,  "Dell UltraSharp 32\" Monitor",
            "32-inch 4K IPS with ComfortView Plus, USB-C 90W, and fully adjustable stand.",
            699.99, "Electronics", guarantee: true),

        Row(8,  "Samsung 34\" Curved Monitor",
            "Ultrawide WQHD curved display, AMD FreeSync, 100 Hz refresh, and 1800R curvature.",
            599.99, "Electronics", guarantee: true),

        Row(9,  "BenQ 24\" IPS Monitor",
            "Full HD IPS panel with Eye-Care technology, dual HDMI, and built-in speakers.",
            329.99, "Electronics", guarantee: true),

        Row(10, "AOC 27\" QHD Monitor",
            "2560×1440 IPS display with 75 Hz refresh rate, slim bezels, and VESA mount.",
            249.99, "Electronics", guarantee: true),

        Row(11, "Sony WH-1000XM5 Headphones",
            "Industry-leading ANC headphones with 30-hour battery and multipoint pairing. Available in Black, Silver, and Midnight Blue.",
            349.99, "Electronics",
            colours: [("Black","191919"),("Silver","E8E8E8"),("Midnight Blue","1B3A5C")], guarantee: true),

        Row(12, "Apple AirPods Pro",
            "Active noise cancellation earbuds with Adaptive Audio and MagSafe charging case.",
            249.99, "Electronics",
            colours: [("White","FAFAFA")], guarantee: true),

        Row(13, "Bose QuietComfort 45",
            "Wireless noise-cancelling headphones with 24-hour battery and comfortable fit. Available in White Smoke and Black.",
            279.99, "Electronics",
            colours: [("White Smoke","F5F5F5"),("Black","202020")], guarantee: true),

        Row(14, "Sennheiser HD 660S2",
            "Open-back audiophile headphones with natural, detailed sound and low impedance.",
            499.99, "Electronics", guarantee: true),

        Row(15, "Jabra Evolve2 85",
            "Professional wireless headset with ANC, 37-hour battery, and superior call quality. Available in Black and Beige.",
            379.99, "Electronics",
            colours: [("Black","202020"),("Beige","E8D5B7")], guarantee: true),

        Row(16, "Sonos Era 300 Speaker",
            "Spatial audio speaker with Dolby Atmos, Trueplay tuning, and multi-room audio. Available in Black and White.",
            449.99, "Electronics",
            colours: [("Black","1A1A1A"),("White","F5F5F5")], guarantee: true),

        Row(17, "Bose SoundLink Max",
            "Premium portable Bluetooth speaker with IP67 waterproofing and 20-hour battery. Available in Black and Blue.",
            329.99, "Electronics",
            colours: [("Black","202020"),("Blue","1A56DB")], guarantee: true),

        Row(18, "JBL Charge 5 Speaker",
            "Portable IP67 speaker with punchy bass, PartyBoost, and built-in power bank. Available in Blue, Black, Red, and Teal.",
            179.99, "Electronics",
            colours: [("Blue","0047AB"),("Black","1A1A1A"),("Red","CC0000"),("Teal","008080")], guarantee: true),

        Row(19, "Anker USB-C Hub 7-in-1",
            "7-in-1 hub with 4K HDMI, 100W Power Delivery, USB-A 3.0 ports, and SD card reader.",
            49.99, "Electronics", guarantee: true),

        Row(20, "Logitech MX Keys Keyboard",
            "Advanced wireless keyboard with backlit keys, USB-C charging, and multi-device pairing. Available in Space Grey and Graphite.",
            119.99, "Electronics",
            colours: [("Space Grey","4A4A52"),("Graphite","3D3D3D")], guarantee: true),

        Row(21, "Logitech MX Master 3S Mouse",
            "Ergonomic wireless mouse with 8K DPI, MagSpeed scroll wheel, and whisper-quiet clicks. Available in Space Grey and Graphite.",
            99.99, "Electronics",
            colours: [("Space Grey","4A4A52"),("Graphite","3D3D3D")], guarantee: true),

        Row(22, "Elgato 4K Webcam",
            "4K Pro webcam with Sony sensor, wide-angle lens, and superior low-light performance.",
            149.99, "Electronics", guarantee: true),

        // MARK: Furniture (23–44)
        Row(23, "Ergonomic Office Chair",
            "Adjustable lumbar support, breathable mesh back, and 4D armrests for all-day comfort. Available in Black, Grey, and Blue.",
            299.99, "Furniture",
            colours: [("Black","1A1A1A"),("Grey","6B7280"),("Blue","1A56DB")]),

        Row(24, "Mesh Task Chair",
            "Lightweight task chair with contoured mesh back, seat depth adjustment, and tilt lock. Available in Black and Grey.",
            219.99, "Furniture",
            colours: [("Black","1A1A1A"),("Grey","9CA3AF")]),

        Row(25, "Executive Leather Chair",
            "High-back leather chair with padded armrests, lumbar support, and smooth recline. Available in Black and Brown.",
            449.99, "Furniture",
            colours: [("Black","1A1A1A"),("Brown","92400E")]),

        Row(26, "Height-Adjustable Desk 140cm",
            "Electric sit-stand desk with memory presets, anti-collision sensor, and cable tray. Available in White, Black, and Natural Oak.",
            399.99, "Furniture",
            colours: [("White","F5F5F5"),("Black","1A1A1A"),("Natural Oak","C19A6B")]),

        Row(27, "Standing Desk 160cm",
            "Spacious dual-motor standing desk, 80 kg capacity, programmable heights, 160×80 cm. Available in White and Black.",
            499.99, "Furniture",
            colours: [("White","F5F5F5"),("Black","1A1A1A")]),

        Row(28, "L-Shaped Corner Desk",
            "Large L-shaped workstation with cable grommet, reversible layout, and scratch-resistant top. Available in White, Black, and Walnut.",
            579.99, "Furniture",
            colours: [("White","F5F5F5"),("Black","1A1A1A"),("Walnut","773B1A")]),

        Row(29, "Compact Writing Desk",
            "Minimalist writing desk with cable slot, solid wood legs, and a Scandi-inspired design. Available in White and Oak.",
            179.99, "Furniture",
            colours: [("White","F5F5F5"),("Oak","C19A6B")]),

        Row(30, "Lounge Chair with Ottoman",
            "Mid-century leather lounge chair with matching footstool, foam cushioning, and swivel base. Available in Tan, Walnut, and White.",
            599.99, "Furniture",
            colours: [("Tan","C19A6B"),("Walnut","4A2B0F"),("White","F5F5F5")]),

        Row(31, "Mid-Century Accent Chair",
            "Solid walnut legs, foam cushioning, and bouclé fabric upholstery in a timeless silhouette. Available in Natural, Charcoal, and Terracotta.",
            349.99, "Furniture",
            colours: [("Natural","E8D5B7"),("Charcoal","374151"),("Terracotta","C2714B")]),

        Row(32, "Reading Chair with Footrest",
            "Reclining reading chair with adjustable footrest, swivel base, and plush microfibre fabric. Available in Navy, Grey, and Rust.",
            429.99, "Furniture",
            colours: [("Navy","1E3A5F"),("Grey","6B7280"),("Rust","B44C1A")]),

        Row(33, "2-Seater Sofa",
            "Contemporary sofa with deep-seated comfort, removable washable covers, and solid oak feet. Available in Charcoal, Sand, and Sage.",
            849.99, "Furniture",
            colours: [("Charcoal","374151"),("Sand","D2B48C"),("Sage","6B8E6B")]),

        Row(34, "3-Seater Sofa",
            "Generously proportioned with pocket springs, high-density foam, and linen upholstery. Available in Charcoal, Sand, Navy, and Sage.",
            1099.99, "Furniture",
            colours: [("Charcoal","374151"),("Sand","D2B48C"),("Navy","1E3A5F"),("Sage","6B8E6B")]),

        Row(35, "L-Shaped Corner Sofa",
            "Modular corner sofa with chaise longue, premium stain-resistant fabric, and USB ports. Available in Charcoal and Navy.",
            1399.99, "Furniture",
            colours: [("Charcoal","374151"),("Navy","1E3A5F")]),

        Row(36, "3-Shelf Bookcase",
            "Simple solid pine bookcase with adjustable shelf heights and a natural lacquered finish. Available in White, Black, and Oak.",
            139.99, "Furniture",
            colours: [("White","F5F5F5"),("Black","1A1A1A"),("Oak","C19A6B")]),

        Row(37, "5-Shelf Bookcase",
            "Tall industrial bookcase with black metal frame, solid wood shelves, and wall-anchor kit. Available in Black, White, and Oak.",
            219.99, "Furniture",
            colours: [("Black","1A1A1A"),("White","F5F5F5"),("Oak","C19A6B")]),

        Row(38, "Storage Cabinet with Doors",
            "Two-door storage cabinet with adjustable internal shelf and magnetic push-to-open doors. Available in White, Black, and Oak.",
            279.99, "Furniture",
            colours: [("White","F5F5F5"),("Black","1A1A1A"),("Oak","C19A6B")]),

        Row(39, "Storage Box Set (4-pack)",
            "Set of 4 collapsible fabric boxes in graduated sizes with reinforced handles and lids.",
            34.99, "Furniture", available: false),

        Row(40, "Anti-fatigue Standing Mat",
            "Ergonomic mat with bevelled edges, ribbed surface, and foam core for standing desks. Available in Black and Grey.",
            39.99, "Furniture",
            colours: [("Black","1A1A1A"),("Grey","6B7280")]),

        Row(41, "Office Chair Mat",
            "Transparent PVC floor protector for hard floors, 120×90 cm, with non-slip backing.",
            54.99, "Furniture"),

        Row(42, "LED Desk Lamp",
            "Adjustable LED lamp with 5 colour temperatures, touch dimmer, and USB-A charging port. Available in White, Black, and Silver.",
            69.99, "Furniture",
            colours: [("White","F5F5F5"),("Black","1A1A1A"),("Silver","C0C0C0")]),

        Row(43, "Arc Floor Lamp",
            "Modern arc floor lamp with linen shade, weighted marble base, and inline dimmer switch. Available in White, Black, and Brass.",
            99.99, "Furniture",
            colours: [("White","F5F5F5"),("Black","1A1A1A"),("Brass","B08B3A")]),

        Row(44, "Monitor Riser Stand",
            "Bamboo monitor riser with two USB-A ports, storage drawer, and non-slip rubber pads. Available in Natural Bamboo, Black, and White.",
            39.99, "Furniture",
            colours: [("Natural Bamboo","C8A26A"),("Black","1A1A1A"),("White","F5F5F5")]),

        // MARK: Garden (45–66)
        Row(45, "Acacia Garden Dining Table",
            "FSC-certified acacia wood table for 6, with natural grain and weather-resistant oil finish.",
            379.99, "Garden"),

        Row(46, "Rattan Garden Coffee Table",
            "All-weather synthetic rattan coffee table with tempered glass top and powder-coated frame.",
            199.99, "Garden"),

        Row(47, "Folding Garden Chair",
            "Lightweight aluminium folding chair with textilene mesh seat, stackable and UV-resistant. Available in Anthracite, White, and Green.",
            44.99, "Garden",
            colours: [("Anthracite","3D3D3D"),("White","F5F5F5"),("Green","2D5A27")]),

        Row(48, "Stacking Rattan Armchair",
            "Comfortable outdoor armchair with synthetic rattan weave, cushion included, stackable. Available in Natural and Mocha.",
            89.99, "Garden",
            colours: [("Natural","C8A26A"),("Mocha","6B4423")]),

        Row(49, "Garden Lounge Chair",
            "Deep-seat outdoor chair with aluminium frame, thick UV-resistant cushion, and cup holder. Available in Anthracite and Taupe.",
            179.99, "Garden",
            colours: [("Anthracite","3D3D3D"),("Taupe","8B7355")]),

        Row(50, "Reclining Sun Lounger",
            "Adjustable 7-position sun lounger with padded mattress, side table, and rolling wheels. Available in Grey and Anthracite.",
            249.99, "Garden",
            colours: [("Grey","6B7280"),("Anthracite","3D3D3D")]),

        Row(51, "2-Seater Garden Bench",
            "Solid teak garden bench with slatted seat, weather-resistant oil finish, and classic lines.",
            159.99, "Garden"),

        Row(52, "3-Seater Garden Bench",
            "Generous 3-person bench in powder-coated steel with hardwood slatted seat and back. Available in Anthracite and Forest Green.",
            219.99, "Garden",
            colours: [("Anthracite","3D3D3D"),("Forest Green","2D5016")]),

        Row(53, "Rattan Bistro Set",
            "3-piece bistro set — round table and 2 armchairs in all-weather rattan, cushions included. Available in Natural and Coffee.",
            199.99, "Garden",
            colours: [("Natural","C8A26A"),("Coffee","6B4423")]),

        Row(54, "6-Piece Garden Dining Set",
            "Extendable table and 6 stacking chairs in powder-coated aluminium, seats up to 8. Available in Anthracite and White.",
            749.99, "Garden",
            colours: [("Anthracite","3D3D3D"),("White","F5F5F5")]),

        Row(55, "Outdoor Corner Sofa Set",
            "Modular 5-seater corner sofa with coffee table and all-weather cushions included. Available in Anthracite and Sandstone.",
            1249.99, "Garden",
            colours: [("Anthracite","3D3D3D"),("Sandstone","D2B48C")]),

        Row(56, "Hammock with Steel Stand",
            "Brazilian-style cotton rope hammock with powder-coated steel stand, 150 kg capacity.",
            259.99, "Garden"),

        Row(57, "Garden Parasol 2.5m",
            "Crank-operated parasol with tilt function, 8-rib frame, and UV50+ protective canopy. Available in Blue, Beige, Green, and Grey.",
            129.99, "Garden",
            colours: [("Blue","1A56DB"),("Beige","D2B48C"),("Green","2D5A27"),("Grey","6B7280")]),

        Row(58, "Cantilever Parasol 3m",
            "3 m cantilever parasol with 360° rotation, cross base, and easy winding handle. Available in Taupe, Cream, Anthracite, and Blue.",
            229.99, "Garden",
            colours: [("Taupe","8B7355"),("Cream","FFFDD0"),("Anthracite","3D3D3D"),("Blue","1A56DB")]),

        Row(59, "Large Planter Box",
            "Tall rectangular planter in powder-coated galvanised steel with drainage holes and liner. Available in Anthracite, Terracotta, and Sage.",
            74.99, "Garden",
            colours: [("Anthracite","3D3D3D"),("Terracotta","C2714B"),("Sage","6B8E6B")]),

        Row(60, "Raised Garden Bed 120cm",
            "120 cm raised planting bed in FSC-certified pre-treated pine with corner posts.",
            94.99, "Garden"),

        Row(61, "Outdoor Storage Box 300L",
            "300-litre weather-proof storage box in UV-resistant resin, doubles as seating. Available in Beige and Grey.",
            139.99, "Garden",
            colours: [("Beige","D2B48C"),("Grey","6B7280")]),

        Row(62, "Outdoor Rug 200×300cm",
            "Flatweave polypropylene rug in a geometric pattern, suitable outdoors and indoors. Available in Terracotta, Blue, Sand, and Sage.",
            84.99, "Garden",
            colours: [("Terracotta","C2714B"),("Blue","1A56DB"),("Sand","D2B48C"),("Sage","6B8E6B")]),

        Row(63, "Solar Path Lights (set of 8)",
            "Set of 8 stainless steel solar lights with warm white LEDs and automatic dusk-to-dawn.",
            44.99, "Garden"),

        Row(64, "Garden String Lights 10m",
            "10-metre outdoor string lights with warm white filament bulbs and waterproof connectors.",
            29.99, "Garden"),

        Row(65, "Bird Bath Pedestal",
            "Cast stone bird bath with deep basin, antique mossy finish, and stable pedestal base.",
            64.99, "Garden"),

        Row(66, "Patio Gas Heater",
            "Freestanding stainless steel heater, 12 kW output, auto ignition, and safety tip-over switch.",
            319.99, "Garden", available: false),

        // MARK: Kitchen (67–88)
        Row(67, "Solid Oak Dining Table",
            "4-seater solid oak table with tapered legs, natural grain, and protective oil finish.",
            699.99, "Kitchen"),

        Row(68, "Extending Dining Table",
            "Butterfly-leaf table seating 6–10, lacquered MDF with solid oak veneer and chrome feet.",
            849.99, "Kitchen"),

        Row(69, "Round Pedestal Table",
            "Marble-effect round table on a chrome pedestal, seats 4, scratch-resistant surface.",
            479.99, "Kitchen"),

        Row(70, "Marble-top Dining Table",
            "6-seater table with genuine Carrara marble top, solid brass hairpin legs, and felt feet.",
            1099.99, "Kitchen"),

        Row(71, "Industrial Dining Table",
            "Reclaimed pine top on a black powder-coated metal frame, seats 6, 180×90 cm.",
            579.99, "Kitchen"),

        Row(72, "Dining Chair Oak (set of 2)",
            "Set of 2 solid oak dining chairs with woven rush seat and traditional ladder-back design. Available in Natural Oak, Black, and White.",
            159.99, "Kitchen",
            colours: [("Natural Oak","C19A6B"),("Black","1A1A1A"),("White","F5F5F5")]),

        Row(73, "Padded Dining Chair (set of 4)",
            "Set of 4 upholstered chairs with foam-padded seat, linen fabric, and solid beech legs. Available in Natural Linen, Charcoal, Navy, and Blush.",
            319.99, "Kitchen",
            colours: [("Natural Linen","F5F0E8"),("Charcoal","374151"),("Navy","1E3A5F"),("Blush","C4A4A4")]),

        Row(74, "Faux Leather Dining Chair (set of 2)",
            "Set of 2 button-tufted faux leather chairs with brushed gold legs and easy-clean seat. Available in White, Black, and Mink.",
            229.99, "Kitchen",
            colours: [("White","F5F5F5"),("Black","1A1A1A"),("Mink","B8A090")]),

        Row(75, "Stackable Dining Chair (set of 4)",
            "Set of 4 polypropylene shell chairs in a sleek modern form, stackable up to 8 high. Available in White, Black, Sage, and Terracotta.",
            199.99, "Kitchen",
            colours: [("White","F5F5F5"),("Black","1A1A1A"),("Sage","6B8E6B"),("Terracotta","C2714B")]),

        Row(76, "Upholstered Dining Bench",
            "140 cm bench with foam cushion, linen cover, and solid beech legs, seats 2–3 people. Available in Natural Linen, Charcoal, and Navy.",
            139.99, "Kitchen",
            colours: [("Natural Linen","F5F0E8"),("Charcoal","374151"),("Navy","1E3A5F")]),

        Row(77, "Adjustable Bar Stool (set of 2)",
            "Set of 2 gas-lift counter stools with padded seat, chrome footrest, and swivel function. Available in Black, White, and Grey.",
            169.99, "Kitchen",
            colours: [("Black","1A1A1A"),("White","F5F5F5"),("Grey","6B7280")]),

        Row(78, "Fixed-Height Bar Stool (set of 4)",
            "Set of 4 solid wood breakfast bar stools with foot rail and a natural wax finish. Available in Natural Oak and Black.",
            259.99, "Kitchen",
            colours: [("Natural Oak","C19A6B"),("Black","1A1A1A")]),

        Row(79, "Kitchen Island on Wheels",
            "Rolling island with butcher-block top, 2 drawers, open shelves, and locking casters. Available in White, Black, and Natural Oak.",
            329.99, "Kitchen",
            colours: [("White","F5F5F5"),("Black","1A1A1A"),("Natural Oak","C19A6B")]),

        Row(80, "High Bar Table",
            "Poseur-height table with solid oak top and black metal hairpin legs, seats 4 bar stools.",
            219.99, "Kitchen"),

        Row(81, "Corner Bench Dining Set",
            "L-shaped corner bench plus dining table, seats up to 6, with under-seat storage drawers.",
            549.99, "Kitchen"),

        Row(82, "Sideboard Buffet Cabinet",
            "4-door sideboard in solid oak veneer with soft-close doors and adjustable inner shelves. Available in Natural Oak, Black, and White.",
            479.99, "Kitchen",
            colours: [("Natural Oak","C19A6B"),("Black","1A1A1A"),("White","F5F5F5")]),

        Row(83, "Display Hutch Cabinet",
            "Glazed display top with solid wood base, adjustable shelves, and interior LED strip light. Available in Natural Oak and Black.",
            369.99, "Kitchen",
            colours: [("Natural Oak","C19A6B"),("Black","1A1A1A")]),

        Row(84, "Wine Rack 12-bottle",
            "Freestanding 12-bottle wine rack in solid pine with a minimalist slatted design. Available in Natural Pine and Black.",
            64.99, "Kitchen",
            colours: [("Natural Pine","C8A878"),("Black","1A1A1A")]),

        Row(85, "Kitchen Trolley on Wheels",
            "Bamboo kitchen trolley with 2 shelves, towel rail, and locking wheels, 60×40 cm. Available in Natural Bamboo and White.",
            129.99, "Kitchen",
            colours: [("Natural Bamboo","C8A26A"),("White","F5F5F5")]),

        Row(86, "Wall-Mounted Pot Rack",
            "Stainless steel pot rack with 10 S-hooks and a 60 cm hanging rail for kitchen walls.",
            54.99, "Kitchen"),

        Row(87, "Bar Cabinet with Glass Doors",
            "Mid-century bar cabinet with smoked glass doors, interior lighting, and bottle storage. Available in Black and Walnut.",
            399.99, "Kitchen",
            colours: [("Black","1A1A1A"),("Walnut","773B1A")]),

        Row(88, "Extendable Bench Seat",
            "Solid pine bench that extends from 140 to 180 cm, seats 3–4, with protective wax finish. Available in Natural Pine, Black, and White.",
            109.99, "Kitchen",
            colours: [("Natural Pine","C8A878"),("Black","1A1A1A"),("White","F5F5F5")]),
    ]

    // MARK: - Derived product arrays

    static let storeProducts: [StoreProduct] = catalogue.map { row in
        StoreProduct(
            id: uuid("0001", row.n),
            name: row.name,
            description: row.description,
            price: row.price,
            imageURL: nil,
            category: row.category,
            isAvailable: row.available,
            availableColours: row.colours.map { ProductColour(name: $0.name, hex: $0.hex) },
            supportsExtendedGuarantee: row.guarantee
        )
    }

    static let searchProducts: [SearchProduct] = catalogue.map { row in
        SearchProduct(
            id: uuid("0001", row.n),
            name: row.name,
            description: row.description,
            price: row.price,
            imageURL: nil,
            category: row.category,
            availableColours: row.colours.map { ProductColour(name: $0.name, hex: $0.hex) },
            supportsExtendedGuarantee: row.guarantee
        )
    }

    // MARK: - Suggested Products (prefix 0008)

    static let suggestedProducts: [SuggestedProduct] = [
        SuggestedProduct(id: uuid("0008", 1),  name: "MacBook Pro 16\"",
            description: "Apple M3 Pro chip, 18 GB RAM, up to 22-hour battery. The ultimate professional laptop. Available in Space Black, Silver, and Space Grey.",
            price: 2499.99, category: "Electronics",
            availableColours: [.init(name:"Space Black",hex:"2C2C2E"),.init(name:"Silver",hex:"E8E8ED"),.init(name:"Space Grey",hex:"6E6E73")],
            supportsExtendedGuarantee: true),

        SuggestedProduct(id: uuid("0008", 2),  name: "Sony WH-1000XM5 Headphones",
            description: "Industry-leading ANC headphones with 30-hour battery and multipoint pairing. Available in Black, Silver, and Midnight Blue.",
            price: 349.99, category: "Electronics",
            availableColours: [.init(name:"Black",hex:"191919"),.init(name:"Silver",hex:"E8E8E8"),.init(name:"Midnight Blue",hex:"1B3A5C")],
            supportsExtendedGuarantee: true),

        SuggestedProduct(id: uuid("0008", 3),  name: "Sonos Era 300 Speaker",
            description: "Spatial audio speaker with Dolby Atmos, Trueplay tuning, and multi-room audio. Available in Black and White.",
            price: 449.99, category: "Electronics",
            availableColours: [.init(name:"Black",hex:"1A1A1A"),.init(name:"White",hex:"F5F5F5")],
            supportsExtendedGuarantee: true),

        SuggestedProduct(id: uuid("0008", 4),  name: "Logitech MX Master 3S Mouse",
            description: "Ergonomic wireless mouse with 8K DPI, MagSpeed scroll wheel, and whisper-quiet clicks. Available in Space Grey and Graphite.",
            price: 99.99, category: "Electronics",
            availableColours: [.init(name:"Space Grey",hex:"4A4A52"),.init(name:"Graphite",hex:"3D3D3D")],
            supportsExtendedGuarantee: true),

        SuggestedProduct(id: uuid("0008", 5),  name: "Dell UltraSharp 32\" Monitor",
            description: "32-inch 4K IPS with ComfortView Plus, USB-C 90W, and fully adjustable stand.",
            price: 699.99, category: "Electronics",
            supportsExtendedGuarantee: true),

        SuggestedProduct(id: uuid("0008", 6),  name: "Ergonomic Office Chair",
            description: "Adjustable lumbar support, breathable mesh back, and 4D armrests for all-day comfort. Available in Black, Grey, and Blue.",
            price: 299.99, category: "Furniture",
            availableColours: [.init(name:"Black",hex:"1A1A1A"),.init(name:"Grey",hex:"6B7280"),.init(name:"Blue",hex:"1A56DB")]),

        SuggestedProduct(id: uuid("0008", 7),  name: "Standing Desk 160cm",
            description: "Spacious dual-motor standing desk, 80 kg capacity, programmable heights, 160×80 cm. Available in White and Black.",
            price: 499.99, category: "Furniture",
            availableColours: [.init(name:"White",hex:"F5F5F5"),.init(name:"Black",hex:"1A1A1A")]),

        SuggestedProduct(id: uuid("0008", 8),  name: "Lounge Chair with Ottoman",
            description: "Mid-century leather lounge chair with matching footstool and foam cushioning. Available in Tan, Walnut, and White.",
            price: 599.99, category: "Furniture",
            availableColours: [.init(name:"Tan",hex:"C19A6B"),.init(name:"Walnut",hex:"4A2B0F"),.init(name:"White",hex:"F5F5F5")]),

        SuggestedProduct(id: uuid("0008", 9),  name: "Arc Floor Lamp",
            description: "Modern arc floor lamp with linen shade, weighted marble base, and inline dimmer switch. Available in White, Black, and Brass.",
            price: 99.99, category: "Furniture",
            availableColours: [.init(name:"White",hex:"F5F5F5"),.init(name:"Black",hex:"1A1A1A"),.init(name:"Brass",hex:"B08B3A")]),

        SuggestedProduct(id: uuid("0008", 10), name: "5-Shelf Bookcase",
            description: "Tall industrial bookcase with black metal frame, solid wood shelves, and wall-anchor kit. Available in Black, White, and Oak.",
            price: 219.99, category: "Furniture",
            availableColours: [.init(name:"Black",hex:"1A1A1A"),.init(name:"White",hex:"F5F5F5"),.init(name:"Oak",hex:"C19A6B")]),

        SuggestedProduct(id: uuid("0008", 11), name: "6-Piece Garden Dining Set",
            description: "Extendable table and 6 stacking chairs in powder-coated aluminium, seats up to 8. Available in Anthracite and White.",
            price: 749.99, category: "Garden",
            availableColours: [.init(name:"Anthracite",hex:"3D3D3D"),.init(name:"White",hex:"F5F5F5")]),

        SuggestedProduct(id: uuid("0008", 12), name: "Reclining Sun Lounger",
            description: "Adjustable 7-position sun lounger with padded mattress, side table, and rolling wheels. Available in Grey and Anthracite.",
            price: 249.99, category: "Garden",
            availableColours: [.init(name:"Grey",hex:"6B7280"),.init(name:"Anthracite",hex:"3D3D3D")]),

        SuggestedProduct(id: uuid("0008", 13), name: "Outdoor Corner Sofa Set",
            description: "Modular 5-seater corner sofa with coffee table and all-weather cushions included. Available in Anthracite and Sandstone.",
            price: 1249.99, category: "Garden",
            availableColours: [.init(name:"Anthracite",hex:"3D3D3D"),.init(name:"Sandstone",hex:"D2B48C")]),

        SuggestedProduct(id: uuid("0008", 14), name: "Cantilever Parasol 3m",
            description: "3 m cantilever parasol with 360° rotation, cross base, and easy winding handle. Available in Taupe, Cream, Anthracite, and Blue.",
            price: 229.99, category: "Garden",
            availableColours: [.init(name:"Taupe",hex:"8B7355"),.init(name:"Cream",hex:"FFFDD0"),.init(name:"Anthracite",hex:"3D3D3D"),.init(name:"Blue",hex:"1A56DB")]),

        SuggestedProduct(id: uuid("0008", 15), name: "Garden String Lights 10m",
            description: "10-metre outdoor string lights with warm white filament bulbs and waterproof connectors.",
            price: 29.99, category: "Garden"),

        SuggestedProduct(id: uuid("0008", 16), name: "Extending Dining Table",
            description: "Butterfly-leaf table seating 6–10, lacquered MDF with solid oak veneer and chrome feet.",
            price: 849.99, category: "Kitchen"),

        SuggestedProduct(id: uuid("0008", 17), name: "Padded Dining Chair (set of 4)",
            description: "Set of 4 upholstered chairs with foam-padded seat, linen fabric, and solid beech legs. Available in Natural Linen, Charcoal, Navy, and Blush.",
            price: 319.99, category: "Kitchen",
            availableColours: [.init(name:"Natural Linen",hex:"F5F0E8"),.init(name:"Charcoal",hex:"374151"),.init(name:"Navy",hex:"1E3A5F"),.init(name:"Blush",hex:"C4A4A4")]),

        SuggestedProduct(id: uuid("0008", 18), name: "Kitchen Island on Wheels",
            description: "Rolling island with butcher-block top, 2 drawers, open shelves, and locking casters. Available in White, Black, and Natural Oak.",
            price: 329.99, category: "Kitchen",
            availableColours: [.init(name:"White",hex:"F5F5F5"),.init(name:"Black",hex:"1A1A1A"),.init(name:"Natural Oak",hex:"C19A6B")]),

        SuggestedProduct(id: uuid("0008", 19), name: "Adjustable Bar Stool (set of 2)",
            description: "Set of 2 gas-lift counter stools with padded seat, chrome footrest, and swivel function. Available in Black, White, and Grey.",
            price: 169.99, category: "Kitchen",
            availableColours: [.init(name:"Black",hex:"1A1A1A"),.init(name:"White",hex:"F5F5F5"),.init(name:"Grey",hex:"6B7280")]),

        SuggestedProduct(id: uuid("0008", 20), name: "Bar Cabinet with Glass Doors",
            description: "Mid-century bar cabinet with smoked glass doors, interior lighting, and bottle storage. Available in Black and Walnut.",
            price: 399.99, category: "Kitchen",
            availableColours: [.init(name:"Black",hex:"1A1A1A"),.init(name:"Walnut",hex:"773B1A")]),
    ]

    // MARK: - Account

    static let userProfile = UserProfile(
        id: UUID(uuidString: "00000000-0000-0000-BBBB-000000000001")!,
        email: "alex@example.com",
        displayName: "Alex Johnson",
        avatarURL: nil
    )

    static let savedAddresses: [SavedAddress] = [
        SavedAddress(
            id: UUID(uuidString: "00000000-0000-0000-BBBB-000000000002")!,
            fullName: "Alex Johnson", line1: "123 Main Street", line2: "Apt 4B",
            city: "San Francisco", state: "CA", postalCode: "94105",
            country: "United States", isDefault: true
        ),
        SavedAddress(
            id: UUID(uuidString: "00000000-0000-0000-BBBB-000000000004")!,
            fullName: "Alex Johnson", line1: "14 Grafton Street", line2: nil,
            city: "Dublin", state: "Dublin 2", postalCode: "D02 HH57",
            country: "Ireland", isDefault: false
        ),
        SavedAddress(
            id: UUID(uuidString: "00000000-0000-0000-BBBB-000000000005")!,
            fullName: "Alex Johnson", line1: "22 Baker Street", line2: "Flat 3",
            city: "London", state: "England", postalCode: "NW1 6XE",
            country: "United Kingdom", isDefault: false
        ),
    ]

    static let savedCards: [SavedCard] = [
        SavedCard(
            id: UUID(uuidString: "00000000-0000-0000-BBBB-000000000003")!,
            token: "tok_stub_visa_4242", lastFour: "4242",
            brand: .visa, expiryMonth: 12, expiryYear: 2028, isDefault: true
        )
    ]

    // MARK: - Promotions

    static let promotions: [Promotion] = [
        Promotion(
            id: UUID(uuidString: "00000000-0000-0000-000A-000000000001")!,
            title: "Weekend Flash Sale",
            subtitle: "Electronics & Accessories",
            discountPercent: 20,
            expiresAt: ISO8601DateFormatter().date(from: "2026-04-28T23:59:59Z")
        ),
        Promotion(
            id: UUID(uuidString: "00000000-0000-0000-000A-000000000002")!,
            title: "New Member Offer",
            subtitle: "First order discount",
            discountPercent: 15,
            expiresAt: nil
        ),
    ]

    // MARK: - Past Orders

    private static let iso: ISO8601DateFormatter = ISO8601DateFormatter()

    static let pastOrders: [PastOrder] = [
        PastOrder(
            id: UUID(uuidString: "00000000-0000-0000-0009-000000000001")!,
            placedAt: iso.date(from: "2026-03-15T10:00:00Z")!,
            estimatedDelivery: iso.date(from: "2026-03-20T10:00:00Z")!,
            status: .delivered,
            lines: [
                PastOrderLine(
                    productID: UUID(uuidString: "00000000-0000-0000-0004-000000000001")!,
                    name: "MacBook Pro 16\"", unitPrice: 2499.99, quantity: 1, hasExtendedGuarantee: true
                ),
                PastOrderLine(
                    productID: UUID(uuidString: "00000000-0000-0000-0004-000000000004")!,
                    name: "Sony WH-1000XM5 Headphones", unitPrice: 349.99, quantity: 1, hasExtendedGuarantee: false
                ),
            ],
            deliveryOptionName: "Standard Delivery",
            itemsSubtotal: 2849.98, deliveryCost: 0, guaranteeCost: 9.99, total: 2859.97,
            shippingAddress: PastOrderAddress(
                fullName: "Alex Johnson", line1: "123 Main Street", line2: "Apt 4B",
                city: "San Francisco", state: "CA", postalCode: "94105", country: "United States"
            )
        ),
        PastOrder(
            id: UUID(uuidString: "00000000-0000-0000-0009-000000000002")!,
            placedAt: iso.date(from: "2026-04-01T14:30:00Z")!,
            estimatedDelivery: iso.date(from: "2026-04-02T14:30:00Z")!,
            status: .shipped,
            lines: [
                PastOrderLine(
                    productID: UUID(uuidString: "00000000-0000-0000-0004-000000000007")!,
                    name: "Ergonomic Office Chair", unitPrice: 299.99, quantity: 1, hasExtendedGuarantee: false
                ),
            ],
            deliveryOptionName: "Express Delivery",
            itemsSubtotal: 299.99, deliveryCost: 9.99, guaranteeCost: 0, total: 309.98,
            shippingAddress: PastOrderAddress(
                fullName: "Alex Johnson", line1: "123 Main Street", line2: "Apt 4B",
                city: "San Francisco", state: "CA", postalCode: "94105", country: "United States"
            )
        ),
    ]

    // MARK: - Checkout stub shipping address

    static let shippingAddress = ShippingAddress(
        id: UUID(uuidString: "00000000-0000-0000-0006-000000000001")!,
        fullName: "Alex Johnson", line1: "123 Main Street", line2: "Apt 4B",
        city: "San Francisco", state: "CA", postalCode: "94105",
        country: "United States", isDefault: true
    )
}
