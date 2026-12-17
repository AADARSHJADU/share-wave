/// Stylized product artwork variants for campaign previews.
enum CampaignArtworkType {
  headphones,
  shoes,
  burger,
  smartphone,
}

/// Lifecycle state for promoter campaign requests shown on My Requests.
enum PlacementRequestStatus {
  awaitingApproval,
  approved,
  rejected,
  expired,
}

/// Campaign entity displayed in Home, Discover Campaigns, and Campaign Details.
class CampaignModel {
  const CampaignModel({
    required this.id,
    required this.title,
    required this.advertiser,
    required this.category,
    required this.rewardXaf,
    required this.minViews,
    required this.campaignCode,
    required this.availableSlots,
    required this.totalSlots,
    required this.deadline,
    required this.caption,
    required this.hashtags,
    required this.trackingLink,
    required this.artwork,
    this.isVideo = false,
    this.isFull = false,
  });

  final String id;
  final String title;
  final String advertiser;
  final String category;
  final int rewardXaf;
  final int minViews;
  final String campaignCode;
  final int availableSlots;
  final int totalSlots;
  final String deadline;
  final String caption;
  final String hashtags;
  final String trackingLink;
  final CampaignArtworkType artwork;
  final bool isVideo;
  final bool isFull;

  static const List<CampaignModel> sampleCampaigns = [
    CampaignModel(
      id: 'cam_001',
      title: 'New Wireless Headphones',
      advertiser: 'Nova Electronics',
      category: 'Technology',
      rewardXaf: 150,
      minViews: 100,
      campaignCode: 'CLM-386271',
      availableSlots: 48,
      totalSlots: 200,
      deadline: 'Dec 01 -Dec 31, 2026',
      caption:
          'Get the latest Wireless Headphones from Nova Electronics! High-quality sound, sleek design. Shop now!',
      hashtags: '#NovaElectronics #AudioLife',
      trackingLink: 'https://sharewave.app/t/CAM-00128',
      artwork: CampaignArtworkType.headphones,
    ),
    CampaignModel(
      id: 'cam_002',
      title: 'Sports Shoes Launch',
      advertiser: 'Nova Electronics',
      category: 'Fashion',
      rewardXaf: 150,
      minViews: 100,
      campaignCode: 'CLM-492018',
      availableSlots: 64,
      totalSlots: 150,
      deadline: 'Dec 05 -Dec 31, 2026',
      caption:
          'Step into comfort with our new Sports Shoes collection. Lightweight grip built for every mile!',
      hashtags: '#StepUpStyle #RunDouala',
      trackingLink: 'https://sharewave.app/t/CAM-00219',
      artwork: CampaignArtworkType.shoes,
      isVideo: true,
    ),
    CampaignModel(
      id: 'cam_003',
      title: 'Burger Weekend Offer',
      advertiser: 'Nova Electronics',
      category: 'Food & Drinks',
      rewardXaf: 150,
      minViews: 100,
      campaignCode: 'CLM-519044',
      availableSlots: 32,
      totalSlots: 120,
      deadline: 'Dec 10 -Dec 28, 2026',
      caption:
          'Double cheese weekend combo at special prices this Friday to Sunday. Order or visit us today!',
      hashtags: '#TastyBites #WeekendCombo',
      trackingLink: 'https://sharewave.app/t/CAM-00304',
      artwork: CampaignArtworkType.burger,
    ),
    CampaignModel(
      id: 'cam_004',
      title: 'Smartphone Mega Sale',
      advertiser: 'Nova Electronics',
      category: 'Technology',
      rewardXaf: 150,
      minViews: 100,
      campaignCode: 'CLM-604912',
      availableSlots: 0,
      totalSlots: 200,
      deadline: 'Dec 01 -Dec 31, 2026',
      caption:
          'Upgrade your camera and speed during the Smartphone Mega Sale. Limited units available!',
      hashtags: '#NovaElectronics #MegaSale',
      trackingLink: 'https://sharewave.app/t/CAM-00412',
      artwork: CampaignArtworkType.smartphone,
      isFull: true,
    ),
  ];
}

/// Promoter placement request displayed on the My Requests / Placements tab.
class PlacementRequestModel {
  const PlacementRequestModel({
    required this.requestId,
    required this.campaignTitle,
    required this.advertiser,
    required this.category,
    required this.rewardXaf,
    required this.minViews,
    required this.submittedAt,
    required this.status,
    required this.artwork,
    this.claimReference = 'CLM-784321',
    this.campaignCode = 'NOVA-2611',
    this.deadlineRange = 'Dec 01 -Dec 31, 2026',
    this.caption =
        'Get the latest Wireless Headphones from Nova Electronics! High-quality sound, sleek design. Shop now!',
    this.hashtags = '#NovaElectronics #AudioLife',
    this.trackingLink = 'https://sharewave.app/t/CAM-00128',
    this.isDeclaredPosted = false,
  });

  final String requestId;
  final String campaignTitle;
  final String advertiser;
  final String category;
  final int rewardXaf;
  final int minViews;
  final String submittedAt;
  final PlacementRequestStatus status;
  final CampaignArtworkType artwork;
  final String claimReference;
  final String campaignCode;
  final String deadlineRange;
  final String caption;
  final String hashtags;
  final String trackingLink;
  final bool isDeclaredPosted;

  PlacementRequestModel copyWith({
    PlacementRequestStatus? status,
    bool? isDeclaredPosted,
  }) {
    return PlacementRequestModel(
      requestId: requestId,
      campaignTitle: campaignTitle,
      advertiser: advertiser,
      category: category,
      rewardXaf: rewardXaf,
      minViews: minViews,
      submittedAt: submittedAt,
      status: status ?? this.status,
      artwork: artwork,
      claimReference: claimReference,
      campaignCode: campaignCode,
      deadlineRange: deadlineRange,
      caption: caption,
      hashtags: hashtags,
      trackingLink: trackingLink,
      isDeclaredPosted: isDeclaredPosted ?? this.isDeclaredPosted,
    );
  }

  static const List<PlacementRequestModel> sampleRequests = [
    PlacementRequestModel(
      requestId: 'REQ-784321',
      campaignTitle: 'New Wireless Headphones',
      advertiser: 'Nova Electronics',
      category: 'Technology',
      rewardXaf: 150,
      minViews: 100,
      submittedAt: 'Dec 31, 2026  10:24 AM',
      status: PlacementRequestStatus.awaitingApproval,
      artwork: CampaignArtworkType.headphones,
    ),
    PlacementRequestModel(
      requestId: 'REQ-784321',
      campaignTitle: 'Sports Shoes Launch',
      advertiser: 'StepUp Store',
      category: 'Fashion',
      rewardXaf: 150,
      minViews: 100,
      submittedAt: 'Dec 11, 2026  10:24 AM',
      status: PlacementRequestStatus.approved,
      artwork: CampaignArtworkType.shoes,
      claimReference: 'CLM-784321',
      campaignCode: 'STEP-2611',
      caption:
          'Step into comfort with our new Sports Shoes collection. Lightweight grip built for every mile!',
      hashtags: '#StepUpStyle #RunDouala',
      trackingLink: 'https://sharewave.app/t/CAM-00219',
    ),
    PlacementRequestModel(
      requestId: 'REQ-784321',
      campaignTitle: 'Burger Weekend Offer',
      advertiser: 'Tasty Bites',
      category: 'Food & Drinks',
      rewardXaf: 150,
      minViews: 100,
      submittedAt: 'Dec 31, 2026  10:24 AM',
      status: PlacementRequestStatus.rejected,
      artwork: CampaignArtworkType.burger,
      campaignCode: 'TAST-2611',
    ),
    PlacementRequestModel(
      requestId: 'REQ-784321',
      campaignTitle: 'Smartphone Mega Sale',
      advertiser: 'Nova Electronics',
      category: 'Technology',
      rewardXaf: 150,
      minViews: 100,
      submittedAt: 'Dec 31, 2026  10:24 AM',
      status: PlacementRequestStatus.expired,
      artwork: CampaignArtworkType.smartphone,
    ),
  ];
}
