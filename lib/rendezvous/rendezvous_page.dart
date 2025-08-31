import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Version modernisée avec profils détaillés des médecins
class RendezVousPage extends StatefulWidget {
  const RendezVousPage({super.key});

  @override
  State<RendezVousPage> createState() => _RendezVousPageState();
}

class _RendezVousPageState extends State<RendezVousPage> {
  // Liste des médecins avec leurs disponibilités et profils détaillés
  final List<Map<String, dynamic>> medecinsList = [
    {
      'id': 1,
      'nom': 'Dr. Martin Dupont',
      'specialite': 'Cardiologue',
      'icon': Icons.favorite,
      'note': 4.8,
      'anneesExperience': 12,
      'description':
          'Spécialiste en cardiologie interventionnelle avec une expertise dans le traitement des maladies coronariennes. Diplômé de l\'Université de Paris et ancien chef de clinique à l\'hôpital européen Georges-Pompidou.',
      'photo': 'assets/docteur1.jpg', // Remplacez par vos assets
      'prixConsultation': 70,
      'langues': ['Français', 'Anglais', 'Espagnol'],
      'disponibilites': [
        {'date': DateTime.now().add(const Duration(days: 1)), 'heure': '09:00'},
        {'date': DateTime.now().add(const Duration(days: 1)), 'heure': '10:30'},
        {'date': DateTime.now().add(const Duration(days: 1)), 'heure': '14:00'},
        {'date': DateTime.now().add(const Duration(days: 2)), 'heure': '11:00'},
        {'date': DateTime.now().add(const Duration(days: 2)), 'heure': '15:30'},
      ]
    },
    {
      'id': 2,
      'nom': 'Dr. Sophie Laurent',
      'specialite': 'Dermatologue',
      'icon': Icons.health_and_safety,
      'note': 4.9,
      'anneesExperience': 8,
      'description':
          'Dermatologue esthétique et médicale, spécialisée dans le traitement de l\'acné, le rajeunissement cutané et la dermatoscopie. Membre de la Société Française de Dermatologie.',
      'photo': 'assets/docteur2.jpg',
      'prixConsultation': 80,
      'langues': ['Français', 'Anglais'],
      'disponibilites': [
        {'date': DateTime.now().add(const Duration(days: 1)), 'heure': '08:30'},
        {'date': DateTime.now().add(const Duration(days: 1)), 'heure': '13:00'},
        {'date': DateTime.now().add(const Duration(days: 3)), 'heure': '09:30'},
        {'date': DateTime.now().add(const Duration(days: 3)), 'heure': '14:30'},
      ]
    },
    {
      'id': 3,
      'nom': 'Dr. Pierre Moreau',
      'specialite': 'Généraliste',
      'icon': Icons.medical_services,
      'note': 4.7,
      'anneesExperience': 15,
      'description':
          'Médecin généraliste avec une approche holistique de la santé. Spécialisé en médecine préventive et suivi des maladies chroniques. Ancien interne des Hôpitaux de Marseille.',
      'photo': 'assets/docteur3.jpg',
      'prixConsultation': 50,
      'langues': ['Français', 'Arabe'],
      'disponibilites': [
        {'date': DateTime.now().add(const Duration(days: 1)), 'heure': '10:00'},
        {'date': DateTime.now().add(const Duration(days: 1)), 'heure': '16:00'},
        {'date': DateTime.now().add(const Duration(days: 4)), 'heure': '08:00'},
        {'date': DateTime.now().add(const Duration(days: 4)), 'heure': '12:00'},
      ]
    },
    {
      'id': 4,
      'nom': 'Dr. Marie Legrand',
      'specialite': 'Gynécologue',
      'icon': Icons.woman,
      'note': 4.9,
      'anneesExperience': 10,
      'description':
          'Gynécologue-obstétricienne spécialisée en échographie et suivi de grossesse. Pratique une médecine respectueuse et à l\'écoute des patientes. Diplômée de la faculté de médecine de Lyon.',
      'photo': 'assets/docteur4.jpg',
      'prixConsultation': 75,
      'langues': ['Français', 'Italien'],
      'disponibilites': [
        {'date': DateTime.now().add(const Duration(days: 1)), 'heure': '09:30'},
        {'date': DateTime.now().add(const Duration(days: 2)), 'heure': '14:00'},
        {'date': DateTime.now().add(const Duration(days: 3)), 'heure': '10:30'},
      ]
    },
  ];

  List<Map<String, dynamic>> rendezVousList = [];
  int _selectedIndex = 0; // 0: Médecins, 1: Mes rendez-vous

  // --- UTILITAIRES ---
  String _formatFull(DateTime dt) =>
      DateFormat('EEEE d MMMM yyyy • HH:mm', 'fr').format(dt);
  String _monthShort(DateTime dt) =>
      DateFormat('MMM', 'fr').format(dt).toUpperCase();
  String _dayNum(DateTime dt) => DateFormat('d', 'fr').format(dt);

  // --- AFFICHER LE PROFIL DU MÉDECIN ---
  void _showMedecinProfile(Map<String, dynamic> medecin) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 60,
                    height: 6,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),

                // Photo et informations principales
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Photo de profil (remplacée par un avatar si pas d'image)
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(medecin['icon'],
                          size: 40,
                          color:
                              Theme.of(context).colorScheme.onPrimaryContainer),
                    ),
                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            medecin['nom'],
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          Text(
                            medecin['specialite'],
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Colors.grey[600],
                                ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.amber, size: 20),
                              const SizedBox(width: 4),
                              Text(
                                medecin['note'].toString(),
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                              const SizedBox(width: 16),
                              Icon(Icons.work,
                                  color: Colors.grey[600], size: 20),
                              const SizedBox(width: 4),
                              Text(
                                '${medecin['anneesExperience']} ans exp.',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${medecin['prixConsultation']}€ consultation',
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Description
                Text(
                  'À propos',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  medecin['description'],
                  style: Theme.of(context).textTheme.bodyMedium,
                ),

                const SizedBox(height: 24),

                // Langues parlées
                Text(
                  'Langues parlées',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: (medecin['langues'] as List<String>).map((langue) {
                    return Chip(
                      label: Text(langue),
                      backgroundColor:
                          Theme.of(context).colorScheme.primaryContainer,
                    );
                  }).toList(),
                ),

                const SizedBox(height: 24),

                // Disponibilités
                Text(
                  'Prochaines disponibilités',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: medecin['disponibilites'].map<Widget>((disp) {
                    final date = disp['date'] as DateTime;
                    final heure = disp['heure'] as String;
                    return ActionChip(
                      avatar: const Icon(Icons.access_time, size: 16),
                      label: Text(
                        '${DateFormat('dd/MM').format(date)} à $heure',
                      ),
                      onPressed: () {
                        Navigator.pop(context); // Fermer le profil
                        _showForm(medecin: medecin, heure: heure);
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 32),

                // Bouton pour prendre RDV
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pop(context); // Fermer le profil
                      if (medecin['disponibilites'].isNotEmpty) {
                        final firstDisp = medecin['disponibilites'][0];
                        _showForm(medecin: medecin, heure: firstDisp['heure']);
                      }
                    },
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Prendre rendez-vous'),
                  ),
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- FORMULAIRE GRAND ET CLAIR ---
  void _showForm(
      {Map<String, dynamic>? rendezVous,
      Map<String, dynamic>? medecin,
      String? heure}) {
    final formKey = GlobalKey<FormState>();
    final TextEditingController titleController = TextEditingController(
        text: rendezVous?['title'] ?? medecin?['nom'] ?? '');
    DateTime selectedDate = rendezVous?['date'] ??
        (medecin != null && heure != null
            ? _combineDateAndTime(
                medecin['disponibilites']
                    .firstWhere((disp) => disp['heure'] == heure)['date'],
                heure)
            : DateTime.now());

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

                    // Affichage du médecin si sélectionné
                    if (medecin != null) ...[
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          backgroundColor:
                              Theme.of(context).colorScheme.primaryContainer,
                          child: Icon(medecin['icon'],
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer,
                              size: 24),
                          radius: 24,
                        ),
                        title: Text(medecin['nom']),
                        subtitle: Text(medecin['specialite']),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star,
                                color: Colors.amber, size: 20),
                            const SizedBox(width: 4),
                            Text(medecin['note'].toString()),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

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
                                    'medecin': medecin,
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

  // --- Fonction pour combiner date et heure ---
  DateTime _combineDateAndTime(DateTime date, String time) {
    final timeParts = time.split(':');
    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(timeParts[0]),
      int.parse(timeParts[1]),
    );
  }

  // --- UI LISTE MODERNE ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes rendez-vous'),
        actions: [
          if (rendezVousList.isNotEmpty && _selectedIndex == 1)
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
      body: _selectedIndex == 0
          ? _MedecinsList(
              medecins: medecinsList,
              onSelectDisponibilite: (medecin, heure) {
                _showForm(medecin: medecin, heure: heure);
              },
              onViewProfile: _showMedecinProfile,
            )
          : (rendezVousList.isEmpty
              ? _EmptyState(onCreate: () => _showForm())
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: rendezVousList.length,
                  itemBuilder: (context, index) {
                    final item = rendezVousList[index];
                    return _AppointmentCard(
                      title: item['title'],
                      date: item['date'],
                      medecin: item['medecin'],
                      onEdit: () => _showForm(rendezVous: item),
                      onDelete: () => _confirmDelete(index),
                    );
                  },
                )),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.medical_services),
            label: 'Médecins',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event),
            label: 'Mes rendez-vous',
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton.extended(
              onPressed: () => _showForm(),
              icon: const Icon(Icons.add),
              label: const Text('Ajouter'),
            )
          : null,
    );
  }
}

// --- WIDGETS DÉDIÉS POUR LES MÉDECINS ---
class _MedecinsList extends StatelessWidget {
  final List<Map<String, dynamic>> medecins;
  final Function(Map<String, dynamic>, String) onSelectDisponibilite;
  final Function(Map<String, dynamic>) onViewProfile;

  const _MedecinsList({
    required this.medecins,
    required this.onSelectDisponibilite,
    required this.onViewProfile,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: medecins.length,
      itemBuilder: (context, index) {
        final medecin = medecins[index];
        return _MedecinCard(
          medecin: medecin,
          onSelectDisponibilite: onSelectDisponibilite,
          onViewProfile: onViewProfile,
        );
      },
    );
  }
}

class _MedecinCard extends StatefulWidget {
  final Map<String, dynamic> medecin;
  final Function(Map<String, dynamic>, String) onSelectDisponibilite;
  final Function(Map<String, dynamic>) onViewProfile;

  const _MedecinCard({
    required this.medecin,
    required this.onSelectDisponibilite,
    required this.onViewProfile,
  });

  @override
  State<_MedecinCard> createState() => _MedecinCardState();
}

class _MedecinCardState extends State<_MedecinCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          widget.onViewProfile(widget.medecin);
        },
        child: Column(
          children: [
            // En-tête du médecin
            ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Icon(widget.medecin['icon'],
                    color: theme.colorScheme.onPrimaryContainer, size: 24),
                radius: 24,
              ),
              title: Text(
                widget.medecin['nom'],
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.medecin['specialite']),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(widget.medecin['note'].toString()),
                      const SizedBox(width: 8),
                      Icon(Icons.work, color: Colors.grey[600], size: 16),
                      const SizedBox(width: 4),
                      Text('${widget.medecin['anneesExperience']} ans exp.'),
                    ],
                  ),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(
                      _expanded ? Icons.expand_less : Icons.expand_more,
                    ),
                    onPressed: () {
                      setState(() {
                        _expanded = !_expanded;
                      });
                    },
                  ),
                ],
              ),
            ),

            // Disponibilités (affichées seulement si expandé)
            if (_expanded) ...[
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Disponibilités:',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children:
                          widget.medecin['disponibilites'].map<Widget>((disp) {
                        final date = disp['date'] as DateTime;
                        final heure = disp['heure'] as String;
                        return ActionChip(
                          avatar: const Icon(Icons.access_time, size: 16),
                          label: Text(
                            '${DateFormat('dd/MM').format(date)} à $heure',
                          ),
                          onPressed: () {
                            widget.onSelectDisponibilite(widget.medecin, heure);
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          widget.onViewProfile(widget.medecin);
                        },
                        child: const Text('Voir le profil complet'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// --- WIDGETS DÉDIÉS POUR UN RENDU PROPRE ---
class _AppointmentCard extends StatelessWidget {
  final String title;
  final DateTime date;
  final Map<String, dynamic>? medecin;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const _AppointmentCard({
    required this.title,
    required this.date,
    this.medecin,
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
                  if (medecin != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Avec ${medecin!['nom']}',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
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
