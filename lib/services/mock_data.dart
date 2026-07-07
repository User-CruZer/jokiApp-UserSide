import '../models/user.dart';
import '../models/profile.dart';
import '../models/game.dart';
import '../models/service_category.dart';
import '../models/service.dart';
import '../models/order.dart';
import '../models/order_status.dart';
import '../models/order_progress.dart';
import '../models/review.dart';
import '../models/company_info.dart';
import '../models/cart_item.dart';

class MockData {
  static final List<User> users = [];
  static final List<Profile> profiles = [];
  static final List<Game> games = [];
  static final List<ServiceCategory> categories = [];
  static final List<Service> services = [];
  static final List<Order> orders = [];
  static final List<OrderStatus> orderStatuses = [];
  static final List<OrderProgress> orderProgresses = [];
  static final List<Review> reviews = [];
  static final List<CartItem> cartItems = [];
  static CompanyInfo? companyInfo;
  static int _nextId = 1;

  static int get nextId => _nextId++;

  static void initialize() {
    reset();
    _seedData();
  }

  static void reset() {
    users.clear();
    profiles.clear();
    games.clear();
    categories.clear();
    services.clear();
    orders.clear();
    orderStatuses.clear();
    orderProgresses.clear();
    reviews.clear();
    cartItems.clear();
    companyInfo = null;
    _nextId = 1;
  }

  static void _seedData() {
    _seedGames();
    _seedUsers();
    _seedServiceCategories();
    _seedServices();
    _seedOrders();
    _seedReviews();
    _seedCompanyInfo();
  }

  static void _seedUsers() {
    final admin = User(
      id: nextId,
      name: 'Admin JasaJoki',
      email: 'admin@jasajoki.com',
      phone: '081234567890',
      role: 'admin',
      createdAt: DateTime(2024, 1, 1),
    );
    users.add(admin);
    profiles.add(Profile(
      id: nextId,
      userId: admin.id,
      bio: 'Admin JasaJoki Marketplace',
      city: 'Jakarta',
      country: 'Indonesia',
    ));

    final jockeyData = [
      {'name': 'Cruzer', 'bio': 'Ingpokan Endgame Mangkrak anda', 'status': 'active'},
      {'name': 'HengZin', 'bio': 'Siap libas Endgame 24/7', 'status': 'active'},
      {'name': 'Fitra', 'bio': 'Iyah Aku WK Gengshing ngapa emg? Btw infokan HSR', 'status': 'active'},
      {'name': 'Ritsu', 'bio': 'Siap bantu weh pokoknya', 'status': 'active'},
      {'name': 'Arrayy', 'bio': 'The Greatest Factory Engineering Thats Ever Lived', 'status': 'active'},
      {'name': 'RagingZet', 'bio': 'Ex Top Global Endgame WUWA', 'status': 'active'},
      {'name': 'wallenstein', 'bio': 'Your Friendly Content Creator', 'status': 'active'},
      {'name': '4danz', 'bio': 'Clank* Clank* Clank* Aku PGR', 'status': 'active'},
      {'name': 'Ryota', 'bio': 'OPEN JOKI GENSHIN', 'status': 'active'},
      {'name': 'El', 'bio': 'Siap Explore explore map NTE Ampe Kering', 'status': 'busy'},
      {'name': 'RyadZ', 'bio': 'underrated game Reverse: 1999 FR', 'status': 'busy'},
      {'name': 'DIMSK', 'bio': 'Walau aku pensi Guardian Tales aku tetap open joki', 'status': 'busy'},
    ];
    for (final data in jockeyData) {
      final jockey = User(
        id: nextId,
        name: data['name'] as String,
        email: '',
        role: 'jockey',
        status: data['status'] as String,
        createdAt: DateTime(2024, 1, 1),
      );
      users.add(jockey);
      profiles.add(Profile(
        id: nextId,
        userId: jockey.id,
        bio: data['bio'] as String,
        city: 'Jakarta',
        country: 'Indonesia',
      ));
    }

    for (int i = 0; i < 3; i++) {
      final customerNames = ['WK-Benshing', 'Siti Rahayu', 'Ahmad Fauzi'];
      final customer = User(
        id: nextId,
        name: customerNames[i],
        email: 'customer${i + 1}@gmail.com',
        phone: '087654321${i}0',
        role: 'customer',
        createdAt: DateTime(2024, 2, 1 + i),
      );
      users.add(customer);
      profiles.add(Profile(
        id: nextId,
        userId: customer.id,
        bio: 'Customer setia JasaJoki.',
        city: ['Jakarta', 'Bandung', 'Surabaya'][i],
        country: 'Indonesia',
      ));
    }
  }

  static void _seedGames() {
    final gameData = [
      {
        'name': 'Genshin Impact',
        'slug': 'genshin-impact',
        'description': 'Game open-world RPG dari miHoYo dengan sistem gacha karakter dan senjata.',
        'publisher': 'miHoYo',
        'genre': 'RPG, Open World',
      },
      {
        'name': 'Neverness To Everness',
        'slug': 'neverness-to-everness',
        'description': 'Game open-world RPG supernatural dari Hotta Studio.',
        'publisher': 'Hotta Studio',
        'genre': 'RPG, Open World',
      },
      {
        'name': 'Wuthering Waves',
        'slug': 'wuthering-waves',
        'description': 'Game open-world action RPG dari Kuro Games.',
        'publisher': 'Kuro Games',
        'genre': 'RPG, Open World, Action',
      },
      {
        'name': 'Arknights',
        'slug': 'arknights',
        'description': 'Game tower defense RPG dari Hypergryph.',
        'publisher': 'Hypergryph',
        'genre': 'Tower Defense, RPG',
      },
      {
        'name': 'Arknights: Endfield',
        'slug': 'arknights-endfield',
        'description': 'Game RPG strategi real-time 3D dari Hypergryph.',
        'publisher': 'Hypergryph',
        'genre': 'RPG, Strategy',
      },
      {
        'name': 'Punishing Gray Raven',
        'slug': 'punishing-gray-raven',
        'description': 'Game action RPG sci-fi dari Kuro Games.',
        'publisher': 'Kuro Games',
        'genre': 'Action RPG',
      },
      {
        'name': 'Honkai: Star Rail',
        'slug': 'honkai-star-rail',
        'description': 'Game turn-based RPG dari miHoYo dengan setting luar angkasa.',
        'publisher': 'miHoYo',
        'genre': 'Turn-based RPG',
      },
      {
        'name': 'Guardian Tales',
        'slug': 'guardian-tales',
        'description': 'Game action RPG petualangan pixel dari Kong Studios.',
        'publisher': 'Kong Studios',
        'genre': 'Action RPG, Adventure',
      },
      {
        'name': 'Reverse 1999',
        'slug': 'reverse-1999',
        'description': 'Game turn-based RPG dengan tema time-travel dari Bluepoch.',
        'publisher': 'Bluepoch',
        'genre': 'Turn-based RPG',
      },
    ];

    for (final data in gameData) {
      games.add(Game(
        id: nextId,
        name: data['name'] as String,
        slug: data['slug'] as String,
        description: data['description'] as String,
        publisher: data['publisher'] as String,
        genre: data['genre'] as String,
        createdAt: DateTime(2024, 1, 1),
      ));
    }
  }

  static void _seedServiceCategories() {
    final games = MockData.games;
    for (final game in games) {
      categories.add(ServiceCategory(
        id: nextId,
        gameId: game.id,
        name: 'Joki',
        slug: 'joki',
        game: game,
      ));
    }
  }

  static void _seedServices() {
    final games = MockData.games;
    final serviceData = [
      {
        'gameId': games[0].id,
        'name': 'Spiral Abyss',
        'slug': 'spiral-abyss',
        'type': 'Joki',
        'subType': 'Spiral Abyss',
        'description': 'Jasa joki Spiral Abyss Genshin Impact.',
        'price': 25000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Genshin Impact',
      },
      {
        'gameId': games[0].id,
        'name': 'Stygian Onslaught',
        'slug': 'stygian-onslaught',
        'type': 'Joki',
        'subType': 'Stygian Onslaught',
        'description': 'Jasa joki Stygian Onslaught Genshin Impact.',
        'price': 25000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Genshin Impact',
      },
      {
        'gameId': games[1].id,
        'name': 'Beyond The Rails Guide',
        'slug': 'beyond-the-rails-guide',
        'type': 'Joki',
        'subType': 'Beyond The Rails Guide',
        'description': 'Jasa joki Beyond The Rails Guide Neverness To Everness.',
        'price': 25000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Neverness To Everness',
      },
      {
        'gameId': games[2].id,
        'name': 'Tower Of Adversity',
        'slug': 'tower-of-adversity',
        'type': 'Joki',
        'subType': 'Tower Of Adversity',
        'description': 'Jasa joki Tower Of Adversity Wuthering Waves.',
        'price': 20000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Wuthering Waves',
      },
      {
        'gameId': games[2].id,
        'name': 'Whimpering Waste',
        'slug': 'whimpering-waste',
        'type': 'Joki',
        'subType': 'Whimpering Waste',
        'description': 'Jasa joki Whimpering Waste Wuthering Waves.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Wuthering Waves',
      },
      {
        'gameId': games[2].id,
        'name': 'Double Pawns Matrix',
        'slug': 'double-pawns-matrix',
        'type': 'Joki',
        'subType': 'Double Pawns Matrix',
        'description': 'Jasa joki Double Pawns Matrix Wuthering Waves.',
        'price': 35000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Wuthering Waves',
      },
      {
        'gameId': games[3].id,
        'name': 'Contingency Contract (CC)',
        'slug': 'contingency-contract-cc',
        'type': 'Joki',
        'subType': 'Contingency Contract (CC)',
        'description': 'Jasa joki Contingency Contract Arknights.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Arknights',
      },
      {
        'gameId': games[4].id,
        'name': 'Umbral Monument',
        'slug': 'umbral-monument',
        'type': 'Joki',
        'subType': 'Umbral Monument',
        'description': 'Jasa joki Umbral Monument Arknights: Endfield.',
        'price': 20000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Arknights: Endfield',
      },
      {
        'gameId': games[4].id,
        'name': 'Contingency Contract',
        'slug': 'contingency-contract',
        'type': 'Joki',
        'subType': 'Contingency Contract',
        'description': 'Jasa joki Contingency Contract Arknights: Endfield.',
        'price': 25000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Arknights: Endfield',
      },
      {
        'gameId': games[5].id,
        'name': 'Warzone',
        'slug': 'warzone',
        'type': 'Joki',
        'subType': 'Warzone',
        'description': 'Jasa joki Warzone Punishing Gray Raven.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Punishing Gray Raven',
      },
      {
        'gameId': games[5].id,
        'name': 'Phantom Pain Cage',
        'slug': 'phantom-pain-cage',
        'type': 'Joki',
        'subType': 'Phantom Pain Cage',
        'description': 'Jasa joki Phantom Pain Cage Punishing Gray Raven.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Punishing Gray Raven',
      },
      {
        'gameId': games[5].id,
        'name': 'Norman Revival Plan',
        'slug': 'norman-revival-plan',
        'type': 'Joki',
        'subType': 'Norman Revival Plan',
        'description': 'Jasa joki Norman Revival Plan Punishing Gray Raven.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Punishing Gray Raven',
      },
      {
        'gameId': games[6].id,
        'name': 'Memory Of Chaos',
        'slug': 'memory-of-chaos',
        'type': 'Joki',
        'subType': 'Memory Of Chaos',
        'description': 'Jasa joki Memory Of Chaos Honkai: Star Rail.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Honkai: Star Rail',
      },
      {
        'gameId': games[6].id,
        'name': 'Pure Fiction',
        'slug': 'pure-fiction',
        'type': 'Joki',
        'subType': 'Pure Fiction',
        'description': 'Jasa joki Pure Fiction Honkai: Star Rail.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Honkai: Star Rail',
      },
      {
        'gameId': games[6].id,
        'name': 'Apocalyptic Shadow',
        'slug': 'apocalyptic-shadow',
        'type': 'Joki',
        'subType': 'Apocalyptic Shadow',
        'description': 'Jasa joki Apocalyptic Shadow Honkai: Star Rail.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Honkai: Star Rail',
      },
      {
        'gameId': games[7].id,
        'name': 'Arena',
        'slug': 'arena',
        'type': 'Joki',
        'subType': 'Arena',
        'description': 'Jasa joki Arena Guardian Tales.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Guardian Tales',
      },
      {
        'gameId': games[7].id,
        'name': 'Boss Rush',
        'slug': 'boss-rush',
        'type': 'Joki',
        'subType': 'Boss Rush',
        'description': 'Jasa joki Boss Rush Guardian Tales.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Guardian Tales',
      },
      {
        'gameId': games[7].id,
        'name': 'Raid',
        'slug': 'raid',
        'type': 'Joki',
        'subType': 'Raid',
        'description': 'Jasa joki Raid Guardian Tales.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Guardian Tales',
      },
      {
        'gameId': games[7].id,
        'name': 'Guild Modes',
        'slug': 'guild-modes',
        'type': 'Joki',
        'subType': 'Guild Modes',
        'description': 'Jasa joki Guild Modes Guardian Tales.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Guardian Tales',
      },
      {
        'gameId': games[8].id,
        'name': 'Tides Of Thought',
        'slug': 'tides-of-thought',
        'type': 'Joki',
        'subType': 'Tides Of Thought',
        'description': 'Jasa joki Tides Of Thought Reverse 1999.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Reverse 1999',
      },
      {
        'gameId': games[8].id,
        'name': 'Limbo',
        'slug': 'limbo',
        'type': 'Joki',
        'subType': 'Limbo',
        'description': 'Jasa joki Limbo Reverse 1999.',
        'price': 15000,
        'duration': '1-2 Jam',
        'requirements': 'Login info Reverse 1999',
      },
    ];

    for (final data in serviceData) {
      final gameId = data['gameId'] as int;
      final category = categories.firstWhere(
        (c) => c.gameId == gameId,
      );

      services.add(Service(
        id: nextId,
        gameId: gameId,
        serviceCategoryId: category.id,
        type: data['type'] as String,
        subType: data['subType'] as String,
        name: data['name'] as String,
        slug: data['slug'] as String,
        description: data['description'] as String,
        price: (data['price'] as num).toDouble(),
        estimatedDuration: data['duration'] as String?,
        requirements: data['requirements'] as String?,
        whatsIncluded: 'Proses cepat dan aman\nStok selalu tersedia\nGaransi',
        isFeatured: true,
        serviceCategory: category,
        createdAt: DateTime(2024, 2, 1),
      ));
    }
  }

  static void _seedOrders() {
    final customer1 = users.firstWhere((u) => u.email == 'customer1@gmail.com');
    final customer2 = users.firstWhere((u) => u.email == 'customer2@gmail.com');
    final allJockeys = users.where((u) => u.role == 'jockey').toList();
    final jockey1 = allJockeys[0];
    final jockey2 = allJockeys[1];
    final gi = games.firstWhere((g) => g.slug == 'genshin-impact');
    final ww = games.firstWhere((g) => g.slug == 'wuthering-waves');
    final abyss = services.firstWhere((s) => s.slug == 'spiral-abyss');
    final tot = services.firstWhere((s) => s.slug == 'tower-of-adversity');
    const fee = 0.05;

    final order1 = Order(
      id: nextId,
      orderCode: 'JJK-1001',
      customerId: customer1.id,
      jockeyId: jockey1.id,
      gameId: gi.id,
      serviceId: abyss.id,
      price: abyss.price,
      fee: abyss.price * fee,
      total: abyss.price * (1 + fee),
      gameUsername: 'budi_gaming',
      gameUid: '812345678',
      gameServer: 'Asia',
      notes: 'Tolong dikerjakan secepatnya',
      status: 'completed',
      acceptedAt: DateTime(2026, 3, 2),
      completedAt: DateTime(2026, 3, 5),
      credentialVisible: false,
      customer: customer1,
      jockey: jockey1,
      game: gi,
      service: abyss,
      createdAt: DateTime(2026, 3, 1),
    );
    orders.add(order1);

    orderStatuses.addAll([
      OrderStatus(id: nextId, orderId: order1.id, status: 'pending',
          createdAt: DateTime(2026, 3, 1)),
      OrderStatus(id: nextId, orderId: order1.id, status: 'confirmed',
          createdAt: DateTime(2026, 3, 1)),
      OrderStatus(id: nextId, orderId: order1.id, status: 'accepted',
          createdAt: DateTime(2026, 3, 2)),
      OrderStatus(id: nextId, orderId: order1.id, status: 'in_progress',
          createdAt: DateTime(2026, 3, 2)),
      OrderStatus(id: nextId, orderId: order1.id, status: 'completed',
          createdAt: DateTime(2026, 3, 5)),
    ]);

    orderProgresses.addAll([
      OrderProgress(id: nextId, orderId: order1.id, jockeyId: jockey1.id,
          description: 'Memulai joki Spiral Abyss',
          progressPercentage: 10, createdAt: DateTime(2026, 3, 2)),
      OrderProgress(id: nextId, orderId: order1.id, jockeyId: jockey1.id,
          description: 'Progress 50% Spiral Abyss',
          progressPercentage: 50, createdAt: DateTime(2026, 3, 3)),
      OrderProgress(id: nextId, orderId: order1.id, jockeyId: jockey1.id,
          description: 'Spiral Abyss hampir selesai',
          progressPercentage: 85, createdAt: DateTime(2026, 3, 4)),
      OrderProgress(id: nextId, orderId: order1.id, jockeyId: jockey1.id,
          description: 'Spiral Abyss selesai 100%',
          progressPercentage: 100, createdAt: DateTime(2026, 3, 5)),
    ]);

    final order2 = Order(
      id: nextId,
      orderCode: 'JJK-1002',
      customerId: customer2.id,
      jockeyId: jockey2.id,
      gameId: ww.id,
      serviceId: tot.id,
      price: tot.price,
      fee: tot.price * fee,
      total: tot.price * (1 + fee),
      gameUsername: 'siti_rh',
      gameUid: '876543210',
      gameServer: 'Asia',
      status: 'in_progress',
      acceptedAt: DateTime(2024, 3, 10),
      credentialVisible: true,
      customer: customer2,
      jockey: jockey2,
      game: ww,
      service: tot,
      createdAt: DateTime(2024, 3, 8),
    );
    orders.add(order2);

    orderStatuses.addAll([
      OrderStatus(id: nextId, orderId: order2.id, status: 'pending',
          createdAt: DateTime(2024, 3, 8)),
      OrderStatus(id: nextId, orderId: order2.id, status: 'confirmed',
          createdAt: DateTime(2024, 3, 8)),
      OrderStatus(id: nextId, orderId: order2.id, status: 'accepted',
          createdAt: DateTime(2024, 3, 10)),
      OrderStatus(id: nextId, orderId: order2.id, status: 'in_progress',
          createdAt: DateTime(2024, 3, 10)),
    ]);

    orderProgresses.addAll([
      OrderProgress(id: nextId, orderId: order2.id, jockeyId: jockey2.id,
          description: 'Mulai joki Tower Of Adversity',
          progressPercentage: 15, createdAt: DateTime(2024, 3, 10)),
      OrderProgress(id: nextId, orderId: order2.id, jockeyId: jockey2.id,
          description: 'Progress 40% menuju target',
          progressPercentage: 40, createdAt: DateTime(2024, 3, 12)),
    ]);

    final stylgian = services.firstWhere((s) => s.slug == 'stygian-onslaught');
    final order3 = Order(
      id: nextId,
      orderCode: 'JJK-1003',
      customerId: customer1.id,
      gameId: gi.id,
      serviceId: stylgian.id,
      price: stylgian.price,
      fee: stylgian.price * fee,
      total: stylgian.price * (1 + fee),
      status: 'pending',
      customer: customer1,
      game: gi,
      service: stylgian,
      createdAt: DateTime(2026, 3, 15),
    );
    orders.add(order3);

    orderStatuses.add(
      OrderStatus(id: nextId, orderId: order3.id, status: 'pending',
          createdAt: DateTime(2026, 3, 15)),
    );

    final order4 = Order(
      id: nextId,
      orderCode: 'JJK-1004',
      customerId: customer1.id,
      jockeyId: jockey1.id,
      gameId: gi.id,
      serviceId: abyss.id,
      price: abyss.price,
      fee: abyss.price * fee,
      total: abyss.price * (1 + fee),
      gameUsername: 'budi_alt',
      gameUid: '998877665',
      gameServer: 'America',
      status: 'cancelled',
      cancelledAt: DateTime(2026, 3, 12),
      cancellationReason: 'Membatalkan pesanan',
      credentialVisible: true,
      customer: customer1,
      jockey: jockey1,
      game: gi,
      service: abyss,
      createdAt: DateTime(2026, 3, 10),
    );
    orders.add(order4);

    orderStatuses.addAll([
      OrderStatus(id: nextId, orderId: order4.id, status: 'pending',
          createdAt: DateTime(2026, 3, 10)),
      OrderStatus(id: nextId, orderId: order4.id, status: 'confirmed',
          createdAt: DateTime(2026, 3, 10)),
      OrderStatus(id: nextId, orderId: order4.id, status: 'cancelled',
          createdAt: DateTime(2026, 3, 12)),
    ]);
  }

  static void _seedReviews() {
    final customer1 = users.firstWhere((u) => u.email == 'customer1@gmail.com');
    final allJockeys = users.where((u) => u.role == 'jockey').toList();
    final jockey1 = allJockeys[0];
    final gi = games.firstWhere((g) => g.slug == 'genshin-impact');
    final abyss = services.firstWhere((s) => s.slug == 'spiral-abyss');
    final completedOrder = orders.firstWhere((o) => o.status == 'completed');

    reviews.add(Review(
      id: nextId,
      orderId: completedOrder.id,
      customerId: customer1.id,
      jockeyId: jockey1.id,
      gameId: gi.id,
      serviceId: abyss.id,
      rating: 5,
      reviewText:
          'Pelayanan sangat baik! Spiral Abyss selesai lebih cepat dari estimasi. Recommended!',
      customer: customer1,
      jockey: jockey1,
      game: gi,
      service: abyss,
      order: completedOrder,
      createdAt: DateTime(2026, 3, 6),
    ));
  }

  static void _seedCompanyInfo() {
    companyInfo = CompanyInfo(
      name: 'JasaJoki',
      tagline: 'Partner Gaming Terpercaya Anda',
      description:
          'JasaJoki adalah platform marketplace yang menghubungkan pemain game dengan joki profesional. Kami menyediakan berbagai layanan joki game untuk game-game populer seperti Genshin Impact, Wuthering Waves, Honkai: Star Rail, dan masih banyak lagi.',
      vision:
          'Menjadi platform jasa joki game terbesar dan terpercaya di Indonesia.',
      mission:
          'Menyediakan layanan joki game berkualitas tinggi dengan harga terjangkau.\nMenghubungkan pemain game dengan joki profesional dan terpercaya.\nMemberikan pengalaman gaming yang lebih menyenangkan bagi semua orang.',
      email: 'hello@jasajoki.com',
      phone: '021-12345678',
      whatsapp: '6281234567890',
      address: 'Jl. Gaming No. 123',
      city: 'Jakarta',
      country: 'Indonesia',
      website: 'https://jasajoki.com',
      instagram: 'jasajoki_id',
      twitter: 'jasajoki_id',
      discord: 'discord.gg/jasajoki',
      foundedYear: 2023,
      totalCustomers: 69,
      totalJockeys: 12,
      totalOrdersCompleted: 146,
      averageRating: 4.8,
    );
  }
}
