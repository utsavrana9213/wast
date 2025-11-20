import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:confetti/confetti.dart';
import '../../widgets/coins_animation.dart';
import '../../components/back_button.dart';
import '../../components/app_buttons.dart';
import '../../cubits/wallet/near_by_reward/near_by_reward_cubit.dart';
import '../../cubits/wallet/near_by_reward/near_by_reward_state.dart';
import '../../cubits/wallet/collect_near_by_reward/collect_near_by_cubit.dart';
import '../../cubits/wallet/collect_near_by_reward/collect_near_by_state.dart';
import '../../helpers/color_helper.dart';
import '../../helpers/dimens_helper.dart';
import '../../helpers/font_helper.dart';
import '../../helpers/storage_helper.dart';
import '../../helpers/string_helper.dart';
import '../../models/wallet_model/near_by_reward.dart';
import '../../routes/routes_name.dart';
import '../../utils/toast_message.dart';

class RewardsMapScreen extends StatefulWidget {
  const RewardsMapScreen({super.key});

  @override
  State<RewardsMapScreen> createState() => _RewardsMapScreenState();
}

class _RewardsMapScreenState extends State<RewardsMapScreen> {
  final Completer<GoogleMapController> _controller = Completer();
  late final ConfettiController _confettiController;
  bool _showCoinsAnimation = false;
  int _claimedCoinsAmount = 0;
  bool _showLocationPulse = false;
  Offset? _pulseOffset; // in Stack coordinates
  
  // Map state
  Position? _currentPosition;
  bool _isLoadingLocation = true;
  bool _isLoadingRewards = true;
  String _errorMessage = '';
  
  // Map components
  final Set<Marker> _markers = {};
  final Set<Circle> _circles = {};
  CameraPosition? _initialCameraPosition;
  BitmapDescriptor? _giftIcon;
  // Track locally-claimed rewards to prevent re-claim until refresh
  final Set<String> _claimedRewardIds = <String>{};
  
  // Constants
  static const double _radiusKm = 15.0; // 15km radius
  static const double _radiusMeters = _radiusKm * 1000; // Convert to meters
  
  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    _initializeMap();
  }

  Future<void> _initializeMap() async {
    try {
      // Initialize custom marker icon
      await _createGiftIcon();
      
      // Get current location
      await _getCurrentLocation();
      
      // Load rewards data
      _loadRewards();
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to initialize map: ${e.toString()}';
        _isLoadingLocation = false;
        _isLoadingRewards = false;
      });
    }
  }

  Future<void> _createGiftIcon() async {
    try {
      // Load the gift icon from assets
      final ByteData data = await rootBundle.load('assets/icons/gift.png');
      final ui.Codec codec = await ui.instantiateImageCodec(
        data.buffer.asUint8List(),
        targetWidth: 100, // Resize for better visibility
        targetHeight: 100,
      );
      final ui.FrameInfo fi = await codec.getNextFrame();
      final ByteData? byteData = await fi.image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      
      if (byteData != null) {
        _giftIcon = BitmapDescriptor.fromBytes(byteData.buffer.asUint8List());
      } else {
        // Fallback to default marker
        _giftIcon = BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange);
      }
    } catch (e) {
      // Fallback to default marker if gift icon fails to load
      _giftIcon = BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange);
    }
  }

  Future<void> _getCurrentLocation() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled');
      }

      // Check location permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permissions are denied');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permissions are permanently denied');
      }

      // Get current position
      _currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Store location in storage helper
      StorageHelper().setLat(_currentPosition!.latitude.toString());
      StorageHelper().setLong(_currentPosition!.longitude.toString());

      // Set initial camera position
      _initialCameraPosition = CameraPosition(
        target: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
        zoom: 13.0,
      );

      // Add user marker and circle
      _addUserMarkerAndCircle();

      setState(() {
        _isLoadingLocation = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Location error: ${e.toString()}';
        _isLoadingLocation = false;
      });
    }
  }

  void _addUserMarkerAndCircle() {
    if (_currentPosition == null) return;

    final userLatLng = LatLng(_currentPosition!.latitude, _currentPosition!.longitude);

    // Add user marker
    _markers.add(
      Marker(
        markerId: const MarkerId('user_location'),
        position: userLatLng,
        infoWindow: const InfoWindow(
          title: 'Your Location',
          snippet: 'You are here',
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      ),
    );

    // Add 5km radius circle
    _circles.add(
      Circle(
        circleId: const CircleId('search_radius'),
        center: userLatLng,
        radius: _radiusMeters,
        fillColor: ColorHelper.primaryColor.withOpacity(0.1),
        strokeColor: ColorHelper.primaryColor.withOpacity(0.5),
        strokeWidth: 2,
      ),
    );
  }

  void _loadRewards() {
    final nearByRewardCubit = context.read<NearByRewardCubit>();
    final state = nearByRewardCubit.state;

    if (state is NearByRewardLoaded) {
      _processRewardsData(state);
    } else if (state is NearByRewardLoading) {
      // Wait for loading to complete
      _listenForRewardsData(nearByRewardCubit);
    } else {
      // Load rewards data
      nearByRewardCubit.getNearByRewardData();
      _listenForRewardsData(nearByRewardCubit);
    }
  }

  void _listenForRewardsData(NearByRewardCubit cubit) {
    final subscription = cubit.stream.listen((state) {
      if (state is NearByRewardLoaded) {
        _processRewardsData(state);
      } else if (state is NearByRewardError) {
        setState(() {
          _errorMessage = 'Failed to load rewards data';
          _isLoadingRewards = false;
        });
      }
    });

    // Cancel subscription after timeout
    Timer(const Duration(seconds: 10), () {
      subscription.cancel();
      if (_isLoadingRewards) {
        setState(() {
          _isLoadingRewards = false;
          _errorMessage = 'Timeout loading rewards data';
        });
      }
    });
  }

  void _processRewardsData(NearByRewardLoaded state) {
    if (_currentPosition == null) return;

    final rewards = state.nearByRewardsModel.rewardsList;
    if (rewards == null || rewards.isEmpty) {
      setState(() {
        _isLoadingRewards = false;
      });
      return;
    }

    final userLatLng = LatLng(_currentPosition!.latitude, _currentPosition!.longitude);

    // Process each reward
    for (int i = 0; i < rewards.length; i++) {
      final reward = rewards[i];
      final rewardId = reward.sId ?? '';
      if (_claimedRewardIds.contains(rewardId)) continue; // skip already claimed locally
      if (reward.locations == null) continue;

      for (int j = 0; j < reward.locations!.length; j++) {
        final location = reward.locations![j];
        if (location.lat == null || location.long == null) continue;

        final rewardLatLng = LatLng(location.lat!, location.long!);
        
        // Calculate distance from user
        final distance = Geolocator.distanceBetween(
          userLatLng.latitude,
          userLatLng.longitude,
          rewardLatLng.latitude,
          rewardLatLng.longitude,
        );

        // Only show rewards within radius and matching brand filter (if any)
        final matchesRadius = distance <= _radiusMeters;
        bool matchesBrand = true;
        if (_selectedBrandName != null && _selectedBrandName!.isNotEmpty) {
          final rn = (reward.name ?? '').toLowerCase();
          final bn = _selectedBrandName!.toLowerCase();
          matchesBrand = rn.contains(bn);
        }

        if (matchesRadius && matchesBrand) {
          _markers.add(
            Marker(
              markerId: MarkerId('reward_${rewardId}_${j}'),
              position: rewardLatLng,
              icon: _giftIcon ?? BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
              infoWindow: InfoWindow(
                title: reward.name ?? 'Reward',
                snippet: '${location.place ?? 'Unknown location'}\n'
                    '${(distance / 1000).toStringAsFixed(2)} km away\n'
                    '${reward.coins ?? 0} coins',
              ),
              onTap: () => _onRewardMarkerTapped(reward, location, distance, i, j),
            ),
          );
        }
      }
    }

    setState(() {
      _isLoadingRewards = false;
    });
  }

  void _onRewardMarkerTapped(dynamic reward, Location location, double distance, int rewardIndex, int locationIndex) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => BlocProvider.value(
        value: context.read<CollectNearByCubit>(),
        child: _buildRewardBottomSheet(reward, location, distance, rewardIndex, locationIndex),
      ),
    );
  }

  Widget _buildRewardBottomSheet(dynamic reward, Location location, double distance, int rewardIndex, int locationIndex) {
    final bool isWithinClaimDistance = distance <= 2000; // 2km for claiming
    
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          
          // Reward title with type badge
          Row(
            children: [
              Expanded(
                child: Text(
                  reward.name ?? 'Reward',
                  style: const TextStyle(
                    fontSize: FontHelper.size_20,
                    fontWeight: FontHelper.bold,
                    color: ColorHelper.blackColor,
                  ),
                ),
              ),
              if (reward.type != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getTypeColor(reward.type).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: _getTypeColor(reward.type), width: 1),
                  ),
                  child: Text(
                    reward.type.toString().toUpperCase(),
                    style: TextStyle(
                      fontSize: FontHelper.size_10,
                      fontWeight: FontHelper.bold,
                      color: _getTypeColor(reward.type),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Location info
          _buildInfoRow(
            icon: Icons.location_on,
            title: 'Location',
            content: location.place ?? 'Unknown location',
          ),
          
          // Distance info with claim status
          _buildInfoRow(
            icon: Icons.directions_walk,
            title: 'Distance',
            content: '${(distance / 1000).toStringAsFixed(2)} km away',
            trailing: isWithinClaimDistance 
              ? const Icon(Icons.check_circle, color: Colors.green, size: 16)
              : const Icon(Icons.location_disabled, color: Colors.orange, size: 16),
          ),
          
          // Reward info
          _buildInfoRow(
            icon: Icons.card_giftcard,
            title: 'Reward',
            content: reward.type == 'coins' 
              ? '${reward.coins ?? 0} coins'
              : reward.type == 'discount'
                ? 'Special discount'
                : 'Badge reward',
          ),
          
          // Issue date
          if (reward.issuedAt != null)
            _buildInfoRow(
              icon: Icons.schedule,
              title: 'Issued',
              content: _formatDate(reward.issuedAt),
            ),
          
          if (reward.description != null && reward.description.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              'Description',
              style: const TextStyle(
                fontSize: FontHelper.size_14,
                fontWeight: FontHelper.medium,
                color: ColorHelper.blackColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              reward.description,
              style: const TextStyle(
                fontSize: FontHelper.size_14,
                color: ColorHelper.greyIcon2Color,
              ),
            ),
          ],
          
          const SizedBox(height: 20),
          
          // Claim status message
          if (!isWithinClaimDistance)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info, color: Colors.orange, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'You need to be within 2km to claim this reward',
                      style: const TextStyle(
                        fontSize: FontHelper.size_12,
                        color: Colors.orange,
                        fontWeight: FontHelper.medium,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          
          const SizedBox(height: 16),
          
          // Action buttons
          Row(
            children: [
              // View Details button
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _navigateToRewardDetails(reward, location, distance, rewardIndex, locationIndex);
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: ColorHelper.primaryColor),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'View Details',
                    style: TextStyle(
                      color: ColorHelper.primaryColor,
                      fontSize: FontHelper.size_14,
                      fontWeight: FontHelper.medium,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(width: 12),
              
              // Claim button
              Expanded(
                child: ClaimRewardButton(
                  rewardId: reward.sId ?? '',
                  isWithinClaimDistance: isWithinClaimDistance,
                  coinsAdded: reward.coins ?? 10,
                  pinLatLng: LatLng(location.lat ?? 0, location.long ?? 0),
                  onClaimSuccess: () {
                    Navigator.pop(context);
                    toastMessage('Reward claimed successfully!');
                    _confettiController.play();
                    _triggerLocationPulseAndCoins(
                      LatLng(location.lat ?? 0, location.long ?? 0),
                      reward.coins ?? 10,
                    );
                    // Immediately prevent re-claim locally
                    final rid = reward.sId ?? '';
                    if (rid.isNotEmpty) {
                      setState(() {
                        _claimedRewardIds.add(rid);
                        _markers.removeWhere((m) => m.markerId.value.startsWith('reward_${rid}_'));
                      });
                    }
                    // Then refresh from backend to stay in sync
                    _refreshRewards();
                  },
                  onClaimError: () {
                    toastMessage('Failed to claim reward. Please try again.');
                  },
                ),
              ),
            ],
          ),
          
          // Safe area padding
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String content,
    Widget? trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: ColorHelper.primaryColor, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: FontHelper.size_12,
                    fontWeight: FontHelper.medium,
                    color: ColorHelper.greyIcon2Color,
                  ),
                ),
                Text(
                  content,
                  style: const TextStyle(
                    fontSize: FontHelper.size_14,
                    color: ColorHelper.blackColor,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  Color _getTypeColor(String? type) {
    switch (type?.toLowerCase()) {
      case 'coins':
        return Colors.amber;
      case 'discount':
        return Colors.green;
      case 'badge':
        return Colors.purple;
      default:
        return ColorHelper.primaryColor;
    }
  }

  // ===== Brand filter state (simple single-select for now) =====
  String? _selectedBrandName;

  /// Builds a responsive filter button with icon + "Filter" text label
  /// Shows active state with primary color when a filter is applied
  Widget _buildFilterButton(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isCompact = screenWidth < 380; // Very compact layout for small screens
    
    return Tooltip(
      message: 'Filter by brand',
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isCompact ? 4.0 : 8.0),
        child: TextButton.icon(
          icon: Icon(
            Icons.filter_list,
            size: isCompact ? 18 : 20,
          ),
          label: Text(
            'Filter',
            style: TextStyle(
              fontSize: isCompact ? FontHelper.size_12 : FontHelper.size_14,
              fontWeight: FontHelper.medium,
            ),
          ),
          style: TextButton.styleFrom(
            foregroundColor: _selectedBrandName != null 
                ? ColorHelper.primaryColor 
                : ColorHelper.blackColor,
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 8 : 12, 
              vertical: isCompact ? 6 : 8
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: _selectedBrandName != null
                  ? const BorderSide(color: ColorHelper.primaryColor, width: 1.5)
                  : BorderSide.none,
            ),
          ),
          onPressed: _openBrandFilterSheet,
        ),
      ),
    );
  }

  List<BrandMeta> _collectAvailableBrands(NearByReward model){
    if (model.meta != null && model.meta!.isNotEmpty) return model.meta!;
    final Set<String> seen = {};
    final List<BrandMeta> derived = [];
    for (final r in model.rewardsList) {
      final n = (r.name ?? '').trim();
      if (n.isEmpty) continue;
      if (!seen.contains(n)) {
        seen.add(n);
        derived.add(BrandMeta(brandName: n, brandImage: r.image));
      }
    }
    return derived;
  }

  void _openBrandFilterSheet(){
    final st = context.read<NearByRewardCubit>().state;
    final model = st is NearByRewardLoaded ? st.nearByRewardsModel : null;
    final brands = model != null ? _collectAvailableBrands(model) : <BrandMeta>[];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 12),
            const Text('Filter by brand', style: TextStyle(fontSize: FontHelper.size_16, fontWeight: FontHelper.bold)),
            const SizedBox(height: 12),
            if(brands.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('No brands available'),
              )
            else ...[
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: brands.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i){
                    final b = brands[i];
                    final selected = _selectedBrandName == (b.brandName ?? '');
                    final img = b.brandImage ?? '';
                    final hasImage = img.isNotEmpty;
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: ColorHelper.secondaryChipColor,
                        child: hasImage
                            ? ClipOval(
                                child: Image.network(
                                  img,
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(
                                    Icons.store,
                                    color: ColorHelper.primaryColor,
                                    size: 18,
                                  ),
                                ),
                              )
                            : const Icon(
                                Icons.store,
                                color: ColorHelper.primaryColor,
                                size: 18,
                              ),
                      ),
                      title: Text(b.brandName ?? 'Brand'),
                      trailing: selected ? const Icon(Icons.check, color: ColorHelper.primaryColor) : null,
                      onTap: (){
                        setState((){ _selectedBrandName = selected ? null : (b.brandName ?? ''); });
                        Navigator.pop(context);
                        _applyBrandFilter();
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: OutlinedButton(
                  onPressed: (){ setState((){ _selectedBrandName = null; }); Navigator.pop(context); _applyBrandFilter(); },
                  child: const Text('Clear filter'),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  void _applyBrandFilter(){
    // Rebuild markers from current data based on selected brand
    final state = context.read<NearByRewardCubit>().state;
    if(state is NearByRewardLoaded){
      setState((){
        _markers.removeWhere((m) => m.markerId.value.startsWith('reward_'));
      });
      _processRewardsData(state);
    }
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'Unknown';
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return 'Unknown';
    }
  }

  void _navigateToRewardDetails(dynamic reward, Location location, double distance, int rewardIndex, int locationIndex) {
    Navigator.pushNamed(
      context,
      RouteName.singleNearByReward,
      arguments: {
        "title": reward.name ?? "Reward",
        "description": reward.description ?? "",
        "image": reward.image ?? "",
        "issuedAt": reward.issuedAt ?? "",
        "sId": reward.sId ?? "",
        "coins": reward.coins?.toString() ?? "0",
        "location": [location],
        "distanceInKM": distance / 1000,
        "type": reward.type ?? "coins",
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    if (_isLoadingLocation || _initialCameraPosition == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Rewards Map'),
          leading: const BackButtonWidget(),
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Getting your location...'),
            ],
          ),
        ),
      );
    }

    if (_errorMessage.isNotEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Rewards Map'),
          leading: const BackButtonWidget(),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                _errorMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _errorMessage = '';
                    _isLoadingLocation = true;
                    _isLoadingRewards = true;
                  });
                  _initializeMap();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rewards Map'),
        leading: const BackButtonWidget(),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          // Responsive Filter button
          _buildFilterButton(context),
          if (_isLoadingRewards)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: _centerOnUserLocation,
            tooltip: 'Center on my location',
          ),
        ],
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: (GoogleMapController controller) {
              if (!_controller.isCompleted) {
                _controller.complete(controller);
              }
            },
            initialCameraPosition: _initialCameraPosition!,
            markers: _markers,
            circles: _circles,
            myLocationEnabled: false, // We're using custom marker
            myLocationButtonEnabled: false,
            zoomControlsEnabled: true,
            mapToolbarEnabled: false,
            compassEnabled: true,
            trafficEnabled: false,
            buildingsEnabled: true,
            mapType: MapType.normal,
          ),
          // Confetti overlay (centered)
          Align(
            alignment: Alignment.center,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              emissionFrequency: 0.05,
              numberOfParticles: 30,
              shouldLoop: false,
            ),
          ),
          if (_showLocationPulse && _pulseOffset != null)
            Positioned.fill(
              child: CustomPaint(
                painter: _LocationPulsePainter(center: _pulseOffset!),
              ),
            ),
          if (_showCoinsAnimation)
            Positioned.fill(
              child: CoinsAnimation(
                coinCount: 12,
                duration: const Duration(milliseconds: 1300),
                addedAmount: _claimedCoinsAmount,
                bannerTitle: 'Location Reward Credited',
                messages: const [
                  "🗺️ You just ran into another win! Cardio paying off — +[amount] coins credited 🏃‍♂️💨",
                  "💪 Map conquered, calories burned, ego boosted — +[amount] coins credited 🔥",
                  "🎯 That step counter’s jealous now — you just claimed this spot! +[amount] coins credited 💸",
                  "🏋️ You flexed on this location like it owed you money — +[amount] coins credited 💪💰",
                  "🌍 Exploring AND earning? Who are you, Indiana Gains? — +[amount] coins credited 🧭💎",
                  "🧠 Brain says rest, map says grind — you chose glory 😎 +[amount] coins credited!",
                  "🧭 Claim secured! GPS literally said ‘Bro’s built different.’ — +[amount] coins credited 😂",
                  "💥 Boom! You just hit that spot harder than leg day — +[amount] coins credited 🦵🔥",
                  "🧘 Mind calm, wallet fuller, map cleaner — +[amount] coins credited 🧘‍♀️💰",
                  "🚀 Another location down — your fitness arc is entering beast mode! +[amount] coins credited 💥",
                  "🏃‍♀️ Steps: ✅ Location: ✅ Motivation: 💯 +[amount] coins credited 🎉",
                  "🥇 If claiming locations was cardio, you’d be shredded — +[amount] coins credited 💪💸",
                  "😎 Fit, fierce & claiming everywhere like a boss — +[amount] coins credited 🗺️🔥",
                  "⚡ GPS couldn’t keep up with your hustle — +[amount] coins credited ⚡🏃‍♂️",
                  "💎 You’re officially collecting coins faster than sweat drops — +[amount] coins credited 💧💰",
                ],
                onAnimationComplete: () {
                  setState(() { _showCoinsAnimation = false; });
                },
              ),
            ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "refresh",
            onPressed: _refreshRewards,
            backgroundColor: ColorHelper.primaryColor,
            child: const Icon(Icons.refresh, color: Colors.white),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            heroTag: "location",
            onPressed: _centerOnUserLocation,
            backgroundColor: ColorHelper.primaryColor,
            child: const Icon(Icons.my_location, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Future<void> _centerOnUserLocation() async {
    if (_currentPosition == null) return;
    
    final GoogleMapController controller = await _controller.future;
    controller.animateCamera(
      CameraUpdate.newLatLng(
        LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
      ),
    );
  }

  void _refreshRewards() {
    setState(() {
      _isLoadingRewards = true;
      _markers.removeWhere((marker) => marker.markerId.value.startsWith('reward_'));
    });
    
    context.read<NearByRewardCubit>().getNearByRewardData();
    _loadRewards();
  }

  // Convert a LatLng to Stack offset for pulse painter
  Future<Offset?> _toScreenOffset(LatLng latLng) async {
    if (!_controller.isCompleted) return null;
    final controller = await _controller.future;
    final screenPoint = await controller.getScreenCoordinate(latLng);
    // GoogleMap's ScreenCoordinate is in device pixels relative to the map view
    // We'll assume the Stack fills the screen and use those values directly
    return Offset(screenPoint.x.toDouble(), screenPoint.y.toDouble());
  }

  // Show a brief ripple (0.5s) then coins
  void _triggerLocationPulseAndCoins(LatLng latLng, int coins) async {
    _triggerLocationPulse(latLng);
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      _claimedCoinsAmount = coins;
      _showCoinsAnimation = true;
    });
  }

  void _triggerLocationPulse(LatLng latLng) async {
    final offset = await _toScreenOffset(latLng);
    if (offset == null) return;
    setState(() {
      _pulseOffset = offset;
      _showLocationPulse = true;
    });
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() {
      _showLocationPulse = false;
      _pulseOffset = null;
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }
}

// Separate widget for claim button to handle BlocConsumer properly
class ClaimRewardButton extends StatelessWidget {
  final String rewardId;
  final bool isWithinClaimDistance;
  final VoidCallback onClaimSuccess;
  final VoidCallback onClaimError;
  final int? coinsAdded;
  final LatLng? pinLatLng;

  const ClaimRewardButton({
    super.key,
    required this.rewardId,
    required this.isWithinClaimDistance,
    required this.onClaimSuccess,
    required this.onClaimError,
    this.coinsAdded,
    this.pinLatLng,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectNearByCubit, CollectNearByState>(
      listener: (context, state) {
        if (state is CollectNearByLoaded) {
          onClaimSuccess();
          // Trigger coins animation like daily login
          final stateful = context.findAncestorStateOfType<_RewardsMapScreenState>();
          if (stateful != null) {
            stateful.setState(() {
              stateful._claimedCoinsAmount = coinsAdded ?? 0;
              stateful._showCoinsAnimation = true;
            });
          }
        } else if (state is CollectNearByError) {
          onClaimError();
        }
      },
      builder: (context, state) {
        final bool isLoading = state is CollectNearByLoading;
        final bool canClaim = isWithinClaimDistance && !isLoading;
        
        return ElevatedButton(
          onPressed: canClaim 
            ? () => _claimReward(context, rewardId)
            : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: canClaim 
              ? ColorHelper.primaryColor 
              : Colors.grey,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: isLoading
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                isWithinClaimDistance ? 'Claim Now' : 'Too Far',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: FontHelper.size_14,
                  fontWeight: FontHelper.medium,
                ),
              ),
        );
      },
    );
  }

  void _claimReward(BuildContext context, String rewardId) {
    if (rewardId.isEmpty) {
      toastMessage('Invalid reward ID');
      return;
    }
    // Brief location-verified ripple cue before calling API
    final parent = context.findAncestorStateOfType<_RewardsMapScreenState>();
    if (parent != null && pinLatLng != null) {
      parent._triggerLocationPulse(pinLatLng!);
    }

    context.read<CollectNearByCubit>().getCollectNearByData(id: rewardId);
  }
}

// Painter for subtle expanding ripple at claimed location
class _LocationPulsePainter extends CustomPainter {
  final Offset center;
  final Paint _paint = Paint()
    ..style = PaintingStyle.stroke
    ..color = Colors.white.withOpacity(0.6)
    ..strokeWidth = 2;

  _LocationPulsePainter({required this.center});

  @override
  void paint(Canvas canvas, Size size) {
    final now = DateTime.now().millisecondsSinceEpoch % 700;
    final t = now / 700.0; // 0..1
    final radius1 = 10 + 40 * t;
    final radius2 = 20 + 60 * ((t + 0.5) % 1.0);
    final alpha1 = (1.0 - t).clamp(0.0, 1.0);
    final alpha2 = (1.0 - ((t + 0.5) % 1.0)).clamp(0.0, 1.0);

    _paint.color = Colors.white.withOpacity(0.35 * alpha1);
    canvas.drawCircle(center, radius1, _paint);
    _paint.color = Colors.white.withOpacity(0.25 * alpha2);
    canvas.drawCircle(center, radius2, _paint);
  }

  @override
  bool shouldRepaint(covariant _LocationPulsePainter oldDelegate) => true;
}
