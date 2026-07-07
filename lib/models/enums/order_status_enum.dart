enum OrderStatusEnum {
  pending,
  confirmed,
  accepted,
  inProgress,
  completed,
  cancelled,
  disputed;

  String get value {
    switch (this) {
      case OrderStatusEnum.inProgress:
        return 'in_progress';
      default:
        return name;
    }
  }

  String get label {
    switch (this) {
      case OrderStatusEnum.pending:
        return 'Menunggu Konfirmasi';
      case OrderStatusEnum.confirmed:
        return 'Dikonfirmasi';
      case OrderStatusEnum.accepted:
        return 'Diterima Joki';
      case OrderStatusEnum.inProgress:
        return 'Sedang Dikerjakan';
      case OrderStatusEnum.completed:
        return 'Selesai';
      case OrderStatusEnum.cancelled:
        return 'Dibatalkan';
      case OrderStatusEnum.disputed:
        return 'Dispute';
    }
  }

  static OrderStatusEnum fromString(String value) {
    switch (value) {
      case 'pending':
        return OrderStatusEnum.pending;
      case 'confirmed':
        return OrderStatusEnum.confirmed;
      case 'accepted':
        return OrderStatusEnum.accepted;
      case 'in_progress':
        return OrderStatusEnum.inProgress;
      case 'completed':
        return OrderStatusEnum.completed;
      case 'cancelled':
        return OrderStatusEnum.cancelled;
      case 'disputed':
        return OrderStatusEnum.disputed;
      default:
        return OrderStatusEnum.pending;
    }
  }
}
