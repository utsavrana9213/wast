class TransactionsModel {
  bool? success;
  int? status;
  String? message;
  TransactionData? data;

  TransactionsModel({this.success, this.status, this.message, this.data});

  TransactionsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    // Backend may return either:
    // 1) data: { items: [...], pagination ... } (new, paginated)
    // 2) data: [ ... ] (legacy, non-paginated)
    final rawData = json['data'];
    if (rawData == null) {
      data = null;
    } else if (rawData is List) {
      // Legacy shape: wrap list into TransactionData.items
      final items = <TransactionsData>[];
      for (final v in rawData) {
        if (v is Map<String, dynamic>) {
          items.add(TransactionsData.fromJson(v));
        }
      }
      data = TransactionData(items: items);
    } else if (rawData is Map<String, dynamic>) {
      data = TransactionData.fromJson(rawData);
    } else {
      data = null;
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class TransactionData {
  List<TransactionsData>? items;
  int? totalItems;
  int? totalPages;
  int? currentPage;
  int? pageSize;
  bool? hasNextPage;
  bool? hasPrevPage;

  TransactionData({
    this.items,
    this.totalItems,
    this.totalPages,
    this.currentPage,
    this.pageSize,
    this.hasNextPage,
    this.hasPrevPage,
  });

  TransactionData.fromJson(Map<String, dynamic> json) {
    if (json['items'] != null) {
      items = <TransactionsData>[];
      json['items'].forEach((v) {
        items!.add(TransactionsData.fromJson(v));
      });
    }
    totalItems = json['totalItems'];
    totalPages = json['totalPages'];
    currentPage = json['currentPage'];
    pageSize = json['pageSize'];
    hasNextPage = json['hasNextPage'];
    hasPrevPage = json['hasPrevPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    data['totalItems'] = totalItems;
    data['totalPages'] = totalPages;
    data['currentPage'] = currentPage;
    data['pageSize'] = pageSize;
    data['hasNextPage'] = hasNextPage;
    data['hasPrevPage'] = hasPrevPage;
    return data;
  }
}

class TransactionsData {
  String? sId;
  String? userId;
  dynamic amount;
  String? type;
  String? description;
  String? date;
  String? walletId;
  ChallengeId? challengeId;
  String? source;
  String? createdAt;
  String? updatedAt;
  int? iV;

  TransactionsData(
      {this.sId,
        this.userId,
        this.amount,
        this.type,
        this.description,
        this.date,
        this.walletId,
        this.challengeId,
        this.source,
        this.createdAt,
        this.updatedAt,
        this.iV});

  TransactionsData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    amount = json['amount'];
    type = json['type'];
    description = json['description'];
    date = json['date'];
    walletId = json['walletId'];
    challengeId = json['challengeId'] != null
        ? new ChallengeId.fromJson(json['challengeId'])
        : null;
    source = json['source'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    data['amount'] = amount;
    data['type'] = type;
    data['description'] = description;
    data['date'] = date;
    data['walletId'] = walletId;
    if (challengeId != null) {
      data['challengeId'] = challengeId!.toJson();
    }
    data['source'] = source;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
  
  /// Get display label for transaction source
  String getSourceLabel() {
    switch (source) {
      case 'daily_reward':
        return 'Daily reward';
      case 'challenge_reward':
        return 'Challenge reward';
      case 'store_purchase':
        return 'Store purchase';
      case 'giftcard_redeem':
        return 'Gift card redeem';
      case 'nearby_reward':
        return 'Nearby reward';
      default:
        return 'Transaction';
    }
  }
}

class ChallengeId {
  String? sId;
  String? title;
  String? goal;

  ChallengeId({this.sId, this.title, this.goal});

  ChallengeId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    goal = json['goal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['title'] = title;
    data['goal'] = goal;
    return data;
  }
}
