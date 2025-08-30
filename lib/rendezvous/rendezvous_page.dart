import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Version modernisée et professionnelle en conservant vos variables/fonctions :
/// - `rendezVousList` (List<Map<String, dynamic>>)
/// - `_showForm({Map<String, dynamic>? rendezVous})`
/// - `_deleteRendezVous(int index)`
/// - Affichage, ajout/modification, suppression avec confirmation
/// - Formulaire grand, clair et accessible (Material 3, bottom sheet plein écran)
class RendezVousPage extends StatefulWidget {
  const RendezVousPage({super.key});

  @override
  State<RendezVousPage> createState() => _RendezVousPageState();
}

class _RendezVousPageState extends State<RendezVousPage> {
  // ⚠️ On garde la même structure de données que votre code initial
  List<Map<String, dynamic>> rendezVousList = [];

  // --- UTILITAIRES ---
  String _formatFull(DateTime dt) =>
      DateFormat('EEEE d MMMM yyyy • HH:mm', 'fr').format(dt);
  String _monthShort(DateTime dt) =>
      DateFormat('MMM', 'fr').format(dt).toUpperCase();
  String _dayNum(DateTime dt) => DateFormat('d', 'fr').format(dt);

  // --- FORMULAIRE GRAND ET CLAIR ---
  void _showForm({Map<String, dynamic>? rendezVous}) {
    final formKey = GlobalKey<FormState>();
    final TextEditingController titleController =
        TextEditingController(text: rendezVous?['title'] ?? '');
    DateTime selectedDate = rendezVous?['date'] ?? DateTime.now();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final viewInsets = MediaQuery.of(context).viewInsets.bottom;
        return Padding(
          padding: EdgeInsets.only(bottom: viewInsets),
          child: StatefulBuilder(
            builder: (context, setSheetState) {
              Future<void> pickDateTime() async {
                final DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                  locale: const Locale('fr'),
                );
                if (pickedDate == null) return;
                final TimeOfDay? pickedTime = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.fromDateTime(selectedDate),
                );
                if (pickedTime == null) return;
                setSheetState(() {
                  selectedDate = DateTime(
                    pickedDate.year,
                    pickedDate.month,
                    pickedDate.day,
                    pickedTime.hour,
                    pickedTime.minute,
                  );
                });
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // En-tête
                    Row(
                      children: [
                        Icon(Icons.event,
                            size: 28,
                            color: Theme.of(context).colorScheme.primary),
                        const SizedBox(width: 12),
                        Text(
                          rendezVous == null
                              ? 'Nouveau rendez-vous'
                              : 'Modifier le rendez-vous',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Formulaire
                    Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextFormField(
                            controller: titleController,
                            autofocus: rendezVous == null,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              labelText: 'Titre du rendez-vous',
                              hintText: 'Ex. Consultation, Réunion...',
                              prefixIcon: Icon(Icons.title),
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Veuillez saisir un titre'
                                : null,
                          ),
                          const SizedBox(height: 16),

                          // Sélecteur Date & Heure grand format
                          Text('Date et heure',
                              style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 8),
                          InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: pickDateTime,
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: Theme.of(context).dividerColor),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 56,
                                    height: 56,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primaryContainer,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(_monthShort(selectedDate),
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelLarge
                                                ?.copyWith(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .onPrimaryContainer)),
                                        Text(
                                          _dayNum(selectedDate),
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .onPrimaryContainer,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _formatFull(selectedDate),
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Touchez pour modifier la date et l\'heure',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.edit_calendar),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),

                    // Boutons d'action collés en bas
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close),
                            label: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 14),
                              child: Text('Annuler'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () {
                              if (!formKey.currentState!.validate()) return;

                              // Règle : nouvelle création => date future
                              if (rendezVous == null &&
                                  selectedDate.isBefore(DateTime.now())) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text(
                                          'Veuillez choisir une date/heure future.')),
                                );
                                return;
                              }

                              setState(() {
                                if (rendezVous == null) {
                                  rendezVousList.add({
                                    'title': titleController.text.trim(),
                                    'date': selectedDate,
                                  });
                                } else {
                                  rendezVous['title'] =
                                      titleController.text.trim();
                                  rendezVous['date'] = selectedDate;
                                }
                              });
                              Navigator.pop(context);
                            },
                            icon: const Icon(Icons.save),
                            label: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 14),
                              child: Text('Enregistrer'),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  // --- SUPPRESSION AVEC CONFIRMATION ---
  void _deleteRendezVous(int index) {
    setState(() => rendezVousList.removeAt(index));
  }

  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Supprimer le rendez-vous ?'),
        content: const Text('Voulez-vous vraiment supprimer ce rendez-vous ?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              _deleteRendezVous(index);
              Navigator.pop(context);
            },
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  // --- UI LISTE MODERNE ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes rendez-vous'),
        actions: [
          if (rendezVousList.isNotEmpty)
            IconButton(
              tooltip: 'Trier par date',
              onPressed: () {
                setState(() {
                  rendezVousList.sort((a, b) =>
                      (a['date'] as DateTime).compareTo(b['date'] as DateTime));
                });
              },
              icon: const Icon(Icons.sort),
            ),
        ],
      ),
      body: rendezVousList.isEmpty
          ? _EmptyState(onCreate: () => _showForm())
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: rendezVousList.length,
              itemBuilder: (context, index) {
                final item = rendezVousList[index];
                return _AppointmentCard(
                  title: item['title'],
                  date: item['date'],
                  onEdit: () => _showForm(rendezVous: item),
                  onDelete: () => _confirmDelete(index),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showForm(),
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
    );
  }
}

// --- WIDGETS DÉDIÉS POUR UN RENDU PROPRE ---
class _AppointmentCard extends StatelessWidget {
  final String title;
  final DateTime date;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const _AppointmentCard({
    required this.title,
    required this.date,
    required this.onEdit,
    required this.onDelete,
  });

  String _formatFull(DateTime dt) =>
      DateFormat('EEEE d MMMM yyyy • HH:mm', 'fr').format(dt);
  String _monthShort(DateTime dt) =>
      DateFormat('MMM', 'fr').format(dt).toUpperCase();
  String _dayNum(DateTime dt) => DateFormat('d', 'fr').format(dt);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            // Capsule date bien visible
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_monthShort(date),
                      style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.onPrimaryContainer)),
                  Text(
                    _dayNum(date),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Détails
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.schedule, size: 18),
                      const SizedBox(width: 6),
                      Flexible(
                          child: Text(_formatFull(date),
                              style: theme.textTheme.bodyMedium)),
                    ],
                  ),
                ],
              ),
            ),
            // Actions
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Modifier',
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit),
                ),
                IconButton(
                  tooltip: 'Supprimer',
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onCreate;
  const _EmptyState({required this.onCreate});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.event_busy, size: 64),
            const SizedBox(height: 12),
            Text('Aucun rendez-vous',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              'Appuyez sur "Ajouter" pour créer votre premier rendez-vous.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onCreate,
              icon: const Icon(Icons.add),
              label: const Text('Ajouter un rendez-vous'),
            )
          ],
        ),
      ),
    );
  }
}
