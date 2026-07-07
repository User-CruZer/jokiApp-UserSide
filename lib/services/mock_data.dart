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

    for (int i = 0; i < 4; i++) {
      final jockeyNames = [
        'JokiMaster99',
        'ProGamerJoki',
        'SpeedRunJoki',
        'GachaKing'
      ];
      final jockey = User(
        id: nextId,
        name: jockeyNames[i],
        email: 'joki${i + 1}@jasajoki.com',
        phone: '08123456789$i',
        role: 'jockey',
        createdAt: DateTime(2024, 1, 1 + i),
      );
      users.add(jockey);
      profiles.add(Profile(
        id: nextId,
        userId: jockey.id,
        bio: 'Joki berpengalaman siap membantu Anda.',
        city: ['Jakarta', 'Bandung', 'Surabaya', 'Yogyakarta'][i],
        country: 'Indonesia',
      ));
    }

    for (int i = 0; i < 3; i++) {
      final customerNames = ['Budi Santoso', 'Siti Rahayu', 'Ahmad Fauzi'];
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
        'description':
            'Game open-world RPG dari miHoYo dengan sistem gacha karakter dan senjata.',
        'publisher': 'miHoYo',
        'genre': 'RPG, Open World',
      },
      {
        'name': 'Honor of Kings',
        'slug': 'honor-of-kings',
        'description':
            'Game MOBA populer dari Tencent dengan berbagai hero dan skin.',
        'publisher': 'Tencent',
        'genre': 'MOBA',
      },
      {
        'name': 'Mobile Legends',
        'slug': 'mobile-legends',
        'description':
            'Game MOBA 5v5 yang sangat populer di Asia Tenggara.',
        'publisher': 'Moonton',
        'genre': 'MOBA',
      },
      {
        'name': 'Fortnite',
        'slug': 'fortnite',
        'description':
            'Game battle royale dari Epic Games dengan berbagai skin dan battle pass.',
        'publisher': 'Epic Games',
        'genre': 'Battle Royale',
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
    final categoryData = [
      { 'gameId': games[0].id, 'name': 'Battle Pass', 'slug': 'battle-pass' },
      { 'gameId': games[0].id, 'name': 'Top Up', 'slug': 'top-up' },
      { 'gameId': games[0].id, 'name': 'Daily Commissions', 'slug': 'daily-comissions' },
      { 'gameId': games[1].id, 'name': 'Rank Push', 'slug': 'rank-push' },
      { 'gameId': games[1].id, 'name': 'Skin & Top Up', 'slug': 'skin-top-up' },
      { 'gameId': games[2].id, 'name': 'Rank Push', 'slug': 'rank-push' },
      { 'gameId': games[2].id, 'name': 'Skin & Top Up', 'slug': 'skin-top-up' },
      { 'gameId': games[3].id, 'name': 'Battle Pass', 'slug': 'battle-pass' },
      { 'gameId': games[3].id, 'name': 'Skin & Top Up', 'slug': 'skin-top-up' },
    ];

    for (final data in categoryData) {
      final gameId = data['gameId'] as int;
      categories.add(ServiceCategory(
        id: nextId,
        gameId: gameId,
        name: data['name'] as String,
        slug: data['slug'] as String,
        game: games.firstWhere((g) => g.id == gameId),
      ));
    }
  }

  static void _seedServices() {
    final games = MockData.games;
    final serviceData = [
      {
        'gameId': games[0].id,
        'category': 'Battle Pass',
        'name': 'Battle Pass Genshin Impact',
        'slug': 'battle-pass-genshin-impact',
        'type': 'Battle Pass',
        'subType': 'Gnostic Hymn',
        'description':
            'Jasa naikkan Battle Pass Genshin Impact Anda hingga level 50.',
        'price': 85000,
        'duration': '3-5 Hari',
        'requirements': 'Login info Genshin Impact',
      },
      {
        'gameId': games[0].id,
        'category': 'Top Up',
        'name': 'Top Up Genesis Crystal',
        'slug': 'top-up-genesis-crystal',
        'type': 'Top Up',
        'subType': 'Genesis Crystal',
        'description':
            'Top up Genesis Crystal dengan harga terbaik.',
        'price': 15000,
        'duration': '1x24 Jam',
        'requirements': 'UID Game',
        'discountPrice': 13500,
      },
      {
        'gameId': games[0].id,
        'category': 'Daily Commissions',
        'name': 'Daily Commissions Genshin',
        'slug': 'daily-commisions-genshin',
        'type': 'Daily',
        'subType': 'Commissions',
        'description':
            'Jasa mengerjakan daily commissions Genshin Impact.',
        'price': 50000,
        'duration': '1 Hari',
        'requirements': 'Login info',
      },
      {
        'gameId': games[1].id,
        'category': 'Rank Push',
        'name': 'Rank Push Mobile Legends',
        'slug': 'rank-push-ml',
        'type': 'Rank Push',
        'subType': 'Joki Rank',
        'description':
            'Push rank Mobile Legends Anda ke tier yang diinginkan.',
        'price': 100000,
        'duration': '2-7 Hari',
        'requirements': 'Login info Mobile Legends',
      },
      {
        'gameId': games[1].id,
        'category': 'Rank Push',
        'name': 'Rank Push Legend',
        'slug': 'rank-push-legend',
        'type': 'Rank Push',
        'subType': 'Joki Rank Legend',
        'description':
            'Push rank hingga Legend dengan win rate tinggi.',
        'price': 200000,
        'duration': '3-10 Hari',
        'requirements': 'Login info',
      },
      {
        'gameId': games[1].id,
        'category': 'Skin & Top Up',
        'name': 'Top Up Diamond ML',
        'slug': 'top-up-diamond-ml',
        'type': 'Top Up',
        'subType': 'Diamond',
        'description': 'Top up Diamond Mobile Legends murah dan cepat.',
        'price': 12000,
        'duration': '1x24 Jam',
        'requirements': 'User ID & Server',
      },
      {
        'gameId': games[2].id,
        'category': 'Rank Push',
        'name': 'Rank Push Honor of Kings',
        'slug': 'rank-push-hok',
        'type': 'Rank Push',
        'subType': 'Joki Rank',
        'description':
            'Push rank Honor of Kings Anda ke tier tertinggi.',
        'price': 150000,
        'duration': '3-7 Hari',
        'requirements': 'Login info Honor of Kings',
      },
      {
        'gameId': games[3].id,
        'category': 'Battle Pass',
        'name': 'Battle Pass Fortnite',
        'slug': 'battle-pass-fortnite',
        'type': 'Battle Pass',
        'subType': 'Complete Battle Pass',
        'description':
            'Selesaikan Battle Pass Fortnite Anda hingga level 100.',
        'price': 120000,
        'duration': '5-10 Hari',
        'requirements': 'Login info Fortnite',
      },
      {
        'gameId': games[3].id,
        'category': 'Skin & Top Up',
        'name': 'Top Up V-Bucks',
        'slug': 'top-up-vbucks',
        'type': 'Top Up',
        'subType': 'V-Bucks',
        'description':
            'Top up V-Bucks Fortnite dengan harga spesial.',
        'price': 25000,
        'duration': '1x24 Jam',
        'requirements': 'Email Epic Games',
      },
    ];

    for (final data in serviceData) {
      final gameId = data['gameId'] as int;
      final categoryName = data['category'] as String;
      final category = categories.firstWhere(
        (c) => c.gameId == gameId && c.name == categoryName,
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
        discountPrice: data['discountPrice'] != null
            ? (data['discountPrice'] as num).toDouble()
            : null,
        estimatedDuration: data['duration'] as String?,
        requirements: data['requirements'] as String?,
        whatsIncluded: 'Proses cepat dan aman\nStok selalu tersedia\nGaransi',
        isFeatured: [true, false, true, false, true, false, true, false, true]
            [services.length],
        serviceCategory: category,
        createdAt: DateTime(2024, 2, 1),
      ));
    }
  }

  static void _seedOrders() {
    final customer1 = users.firstWhere((u) => u.email == 'customer1@gmail.com');
    final customer2 = users.firstWhere((u) => u.email == 'customer2@gmail.com');
    final jockey1 = users.firstWhere((u) => u.email == 'joki1@jasajoki.com');
    final jockey2 = users.firstWhere((u) => u.email == 'joki2@jasajoki.com');
    final gi = games.firstWhere((g) => g.slug == 'genshin-impact');
    final hok = games.firstWhere((g) => g.slug == 'honor-of-kings');
    final bpGi = services.firstWhere(
        (s) => s.slug == 'battle-pass-genshin-impact');
    const fee = 0.05;

    final order1 = Order(
      id: nextId,
      orderCode: 'JJK-1001',
      customerId: customer1.id,
      jockeyId: jockey1.id,
      gameId: gi.id,
      serviceId: bpGi.id,
      price: bpGi.price,
      fee: bpGi.price * fee,
      total: bpGi.price * (1 + fee),
      gameUsername: 'budi_gaming',
      gameUid: '812345678',
      gameServer: 'Asia',
      notes: 'Tolong dikerjakan secepatnya',
      status: 'completed',
      acceptedAt: DateTime(2024, 3, 2),
      completedAt: DateTime(2024, 3, 5),
      credentialVisible: false,
      customer: customer1,
      jockey: jockey1,
      game: gi,
      service: bpGi,
      createdAt: DateTime(2024, 3, 1),
    );
    orders.add(order1);

    orderStatuses.addAll([
      OrderStatus(id: nextId, orderId: order1.id, status: 'pending',
          createdAt: DateTime(2024, 3, 1)),
      OrderStatus(id: nextId, orderId: order1.id, status: 'confirmed',
          createdAt: DateTime(2024, 3, 1)),
      OrderStatus(id: nextId, orderId: order1.id, status: 'accepted',
          createdAt: DateTime(2024, 3, 2)),
      OrderStatus(id: nextId, orderId: order1.id, status: 'in_progress',
          createdAt: DateTime(2024, 3, 2)),
      OrderStatus(id: nextId, orderId: order1.id, status: 'completed',
          createdAt: DateTime(2024, 3, 5)),
    ]);

    orderProgresses.addAll([
      OrderProgress(id: nextId, orderId: order1.id, jockeyId: jockey1.id,
          description: 'Memulai pengerjaan battle pass',
          progressPercentage: 10, createdAt: DateTime(2024, 3, 2)),
      OrderProgress(id: nextId, orderId: order1.id, jockeyId: jockey1.id,
          description: 'Progress 50% battle pass',
          progressPercentage: 50, createdAt: DateTime(2024, 3, 3)),
      OrderProgress(id: nextId, orderId: order1.id, jockeyId: jockey1.id,
          description: 'Battle pass hampir selesai',
          progressPercentage: 85, createdAt: DateTime(2024, 3, 4)),
      OrderProgress(id: nextId, orderId: order1.id, jockeyId: jockey1.id,
          description: 'Battle pass selesai 100%',
          progressPercentage: 100, createdAt: DateTime(2024, 3, 5)),
    ]);

    final order2 = Order(
      id: nextId,
      orderCode: 'JJK-1002',
      customerId: customer2.id,
      jockeyId: jockey2.id,
      gameId: hok.id,
      serviceId: services.firstWhere((s) => s.slug == 'rank-push-hok').id,
      price: 150000,
      fee: 150000 * fee,
      total: 150000 * (1 + fee),
      gameUsername: 'siti_rh',
      gameUid: '876543210',
      gameServer: 'Indonesia',
      status: 'in_progress',
      acceptedAt: DateTime(2024, 3, 10),
      credentialVisible: true,
      customer: customer2,
      jockey: jockey2,
      game: hok,
      service: services.firstWhere((s) => s.slug == 'rank-push-hok'),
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
          description: 'Mulai push rank',
          progressPercentage: 15, createdAt: DateTime(2024, 3, 10)),
      OrderProgress(id: nextId, orderId: order2.id, jockeyId: jockey2.id,
          description: 'Progress 40% menuju target',
          progressPercentage: 40, createdAt: DateTime(2024, 3, 12)),
    ]);

    final order3 = Order(
      id: nextId,
      orderCode: 'JJK-1003',
      customerId: customer1.id,
      gameId: gi.id,
      serviceId: services.firstWhere((s) => s.slug == 'top-up-genesis-crystal').id,
      price: 13500,
      fee: 13500 * fee,
      total: 13500 * (1 + fee),
      status: 'pending',
      customer: customer1,
      game: gi,
      service: services.firstWhere((s) => s.slug == 'top-up-genesis-crystal'),
      createdAt: DateTime(2024, 3, 15),
    );
    orders.add(order3);

    orderStatuses.add(
      OrderStatus(id: nextId, orderId: order3.id, status: 'pending',
          createdAt: DateTime(2024, 3, 15)),
    );

    final order4 = Order(
      id: nextId,
      orderCode: 'JJK-1004',
      customerId: customer1.id,
      jockeyId: jockey1.id,
      gameId: gi.id,
      serviceId: bpGi.id,
      price: bpGi.price,
      fee: bpGi.price * fee,
      total: bpGi.price * (1 + fee),
      gameUsername: 'budi_alt',
      gameUid: '998877665',
      gameServer: 'America',
      status: 'cancelled',
      cancelledAt: DateTime(2024, 3, 12),
      cancellationReason: 'Membatalkan pesanan',
      credentialVisible: true,
      customer: customer1,
      jockey: jockey1,
      game: gi,
      service: bpGi,
      createdAt: DateTime(2024, 3, 10),
    );
    orders.add(order4);

    orderStatuses.addAll([
      OrderStatus(id: nextId, orderId: order4.id, status: 'pending',
          createdAt: DateTime(2024, 3, 10)),
      OrderStatus(id: nextId, orderId: order4.id, status: 'confirmed',
          createdAt: DateTime(2024, 3, 10)),
      OrderStatus(id: nextId, orderId: order4.id, status: 'cancelled',
          createdAt: DateTime(2024, 3, 12)),
    ]);
  }

  static void _seedReviews() {
    final customer1 = users.firstWhere((u) => u.email == 'customer1@gmail.com');
    final jockey1 = users.firstWhere((u) => u.email == 'joki1@jasajoki.com');
    final gi = games.firstWhere((g) => g.slug == 'genshin-impact');
    final bpGi = services.firstWhere(
        (s) => s.slug == 'battle-pass-genshin-impact');
    final completedOrder = orders.firstWhere((o) => o.status == 'completed');

    reviews.add(Review(
      id: nextId,
      orderId: completedOrder.id,
      customerId: customer1.id,
      jockeyId: jockey1.id,
      gameId: gi.id,
      serviceId: bpGi.id,
      rating: 5,
      reviewText:
          'Pelayanan sangat baik! Battle pass selesai lebih cepat dari estimasi. Recommended!',
      customer: customer1,
      jockey: jockey1,
      game: gi,
      service: bpGi,
      order: completedOrder,
      createdAt: DateTime(2024, 3, 6),
    ));
  }

  static void _seedCompanyInfo() {
    companyInfo = CompanyInfo(
      name: 'JasaJoki',
      tagline: 'Partner Gaming Terpercaya Anda',
      description:
          'JasaJoki adalah platform marketplace yang menghubungkan pemain game dengan joki profesional. Kami menyediakan berbagai layanan joki game mulai dari battle pass, rank push, top up, hingga daily commissions untuk game-game populer seperti Genshin Impact, Mobile Legends, Honor of Kings, dan Fortnite.',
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
      totalCustomers: 1500,
      totalJockeys: 50,
      totalOrdersCompleted: 5000,
      averageRating: 4.8,
    );
  }
}
