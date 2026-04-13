import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/user_service.dart';

class UserProvider extends ChangeNotifier {
  final UserService _service = UserService();

  List<User> _users = [];
  bool _isLoading = false;
  String? _error;

  List<User> get users => _users;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? value) {
    _error = value;
    notifyListeners();
  }

  Future<void> fetchAll() async {
    _setLoading(true);
    _setError(null);
    try {
      _users = await _service.getAll();
    } catch (e) {
      _setError('Erro ao buscar usuários: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> create(User user) async {
    _setLoading(true);
    _setError(null);
    try {
      final created = await _service.create(user);
      _users.add(created);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Erro ao criar usuário: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> update(String id, User user) async {
    _setLoading(true);
    _setError(null);
    try {
      final updated = await _service.update(id, user);
      final index = _users.indexWhere((u) => u.id == id);
      if (index != -1) _users[index] = updated;
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Erro ao atualizar usuário: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> delete(String id) async {
    _setLoading(true);
    _setError(null);
    try {
      await _service.delete(id);
      _users.removeWhere((u) => u.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Erro ao deletar usuário: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }
}
