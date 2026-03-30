-- ------------------------------
-- OPTION
-- ------------------------------

OPTION IMPORT;

-- ------------------------------
-- TABLE: CREATES
-- ------------------------------

DEFINE TABLE CREATES TYPE ANY SCHEMALESS PERMISSIONS NONE;




-- ------------------------------
-- TABLE DATA: CREATES
-- ------------------------------

INSERT RELATION [ { evidence: '§6 Satz 2 GastG regelt die Preisgestaltung für alkoholfreie Getränke.', id: CREATES:2z74o9gjy4nvah8p1lls, in: laws:GastG, out: obligations:`GastG__§6_Satz2__1` }, { evidence: '§2 Abs.1 GastG legt fest, dass eine Erlaubnis für den Betrieb eines Gaststättengewerbes erforderlich ist.', id: CREATES:33pamksdoahukrbr5kpy, in: laws:GastG, out: obligations:`GastG__§2_Abs1__1` }, { evidence: '§9 Satz 3 GastG verlangt die Anzeige des Ausscheidens eines Stellvertreters.', id: CREATES:5izyx2uxfuaxjo4rs2ug, in: laws:GastG, out: obligations:`GastG__§9_Satz3__1` }, { evidence: '§4 Abs.2 GastG verlangt die Anzeige einer neuen vertretungsberechtigten Person.', id: CREATES:7m8z2q6rmemzx0ob320e, in: laws:GastG, out: obligations:`GastG__§4_Abs2__1` }, { evidence: '§22 Abs.2 GastG verpflichtet zur Duldung von Prüfungen und Einsichtnahme in Unterlagen.', id: CREATES:cbkn1aq7i8uxt6u6coxu, in: laws:GastG, out: obligations:`GastG__§22_Abs2__1` }, { evidence: '§3 Abs.1 GastG regelt den Inhalt der Erlaubnis und die Bezeichnung der Betriebsart.', id: CREATES:dnsrhrzfuq9n2uszdgrn, in: laws:GastG, out: obligations:`GastG__§3_Abs1__1` }, { evidence: '§9 Satz 1 GastG verlangt eine Stellvertretungserlaubnis.', id: CREATES:ih3otpbwe69nnapfr4ou, in: laws:GastG, out: obligations:`GastG__§9_Satz1__1` }, { evidence: '§8 GastG regelt das Erlöschen der Erlaubnis bei Nichtaufnahme des Betriebs.', id: CREATES:n57saczs1jptmo73z7iy, in: laws:GastG, out: obligations:`GastG__§8__1` }, { evidence: '§6 Satz 1 GastG verpflichtet zur Verabreichung alkoholfreier Getränke.', id: CREATES:pq3hqrkryklxxz2svst7, in: laws:GastG, out: obligations:`GastG__§6_Satz1__1` }, { evidence: '§34 Abs.3 GastG verlangt die Anzeige des Betriebs nach Übergangsvorschriften.', id: CREATES:spudbgbk897jdm0fw0ra, in: laws:GastG, out: obligations:`GastG__§34_Abs3__1` }, { evidence: '§5 Abs.1 GastG ermöglicht die Erteilung von Auflagen an Gewerbetreibende.', id: CREATES:u7kkmd6ss301rt039fyr, in: laws:GastG, out: obligations:`GastG__§5_Abs1__1` }, { evidence: '§10 Satz 3 GastG verlangt die Anzeige der Weiterführung des Betriebs nach dem Tod des Erlaubnisinhabers.', id: CREATES:uajbbcgw589p37srdcmq, in: laws:GastG, out: obligations:`GastG__§10_Satz3__1` }, { evidence: '§22 Abs.1 GastG verpflichtet zur Erteilung von Auskünften an Behörden.', id: CREATES:vzghzi4j6g7x8sb26j2w, in: laws:GastG, out: obligations:`GastG__§22_Abs1__1` }, { evidence: '§4 Abs.1 Nr.4 GastG verlangt den Nachweis lebensmittelrechtlicher Kenntnisse.', id: CREATES:xhj4801jc2vppa4v9b5i, in: laws:GastG, out: obligations:`GastG__§4_Abs1_Nr4__1` }, { evidence: '§10 Satz 1 und 2 GastG verlangt den Nachweis lebensmittelrechtlicher Kenntnisse nach dem Tod des Erlaubnisinhabers.', id: CREATES:yzcbpfqbt2kiqlhrk829, in: laws:GastG, out: obligations:`GastG__§10_Satz1_2__1` } ];

-- ------------------------------
-- TABLE: ENFORCED_BY
-- ------------------------------

DEFINE TABLE ENFORCED_BY TYPE ANY SCHEMALESS PERMISSIONS NONE;




-- ------------------------------
-- TABLE DATA: ENFORCED_BY
-- ------------------------------

INSERT RELATION [ { evidence: 'Die zuständige Behörde nimmt Auskünfte nach §22 Abs.1 GastG entgegen.', id: ENFORCED_BY:0gfyxj1tol0dquw4svaa, in: obligations:`GastG__§22_Abs1__1`, out: authorities:`zuständige_Behörde` }, { evidence: 'Die Erlaubnisbehörde nimmt Anzeigen nach §4 Abs.2 GastG entgegen.', id: ENFORCED_BY:3hz2m349h34fcqnuu1p2, in: obligations:`GastG__§4_Abs2__1`, out: authorities:`Erlaubnisbehörde` }, { evidence: 'Die Erlaubnisbehörde nimmt Anzeigen nach §9 Satz 3 GastG entgegen.', id: ENFORCED_BY:68t95inzwl43ifelk5io, in: obligations:`GastG__§9_Satz3__1`, out: authorities:`Erlaubnisbehörde` }, { evidence: 'Die Erlaubnisbehörde nimmt Anzeigen nach §10 Satz 3 GastG entgegen.', id: ENFORCED_BY:9uxjb8n6304b8ymrnws4, in: obligations:`GastG__§10_Satz3__1`, out: authorities:`Erlaubnisbehörde` }, { evidence: 'Die Erlaubnisbehörde prüft den Nachweis nach §4 Abs.1 Nr.4 GastG.', id: ENFORCED_BY:b9iof9j972xm996mu3vi, in: obligations:`GastG__§4_Abs1_Nr4__1`, out: authorities:`Erlaubnisbehörde` }, { evidence: 'Die Erlaubnisbehörde nimmt Anzeigen nach §34 Abs.3 GastG entgegen.', id: ENFORCED_BY:crgqpgj5160836dy7ywu, in: obligations:`GastG__§34_Abs3__1`, out: authorities:`Erlaubnisbehörde` }, { evidence: 'Die Erlaubnisbehörde erteilt die Stellvertretungserlaubnis nach §9 Satz 1 GastG.', id: ENFORCED_BY:qz6ufveiknb750jdfbm7, in: obligations:`GastG__§9_Satz1__1`, out: authorities:`Erlaubnisbehörde` }, { evidence: 'Die Erlaubnisbehörde erteilt Auflagen nach §5 Abs.1 GastG.', id: ENFORCED_BY:sc85sdflxjos0d1fbqfl, in: obligations:`GastG__§5_Abs1__1`, out: authorities:`Erlaubnisbehörde` }, { evidence: 'Die zuständige Behörde führt Prüfungen nach §22 Abs.2 GastG durch.', id: ENFORCED_BY:uf02s0q98go15hae1ik4, in: obligations:`GastG__§22_Abs2__1`, out: authorities:`zuständige_Behörde` }, { evidence: 'Die Erlaubnisbehörde ist für die Erteilung und Überwachung der Erlaubnis nach §2 Abs.1 GastG zuständig.', id: ENFORCED_BY:yxm3zphy151sznm26i1k, in: obligations:`GastG__§2_Abs1__1`, out: authorities:`Erlaubnisbehörde` } ];

-- ------------------------------
-- TABLE: REDUNDANT_WITH
-- ------------------------------

DEFINE TABLE REDUNDANT_WITH TYPE ANY SCHEMALESS PERMISSIONS NONE;




-- ------------------------------
-- TABLE DATA: REDUNDANT_WITH
-- ------------------------------

INSERT RELATION [ { evidence: 'Beide Verpflichtungen verlangen den Nachweis lebensmittelrechtlicher Kenntnisse nach §4 Abs.1 Nr.4 GastG, einmal für den Antragsteller und einmal für die Weiterführenden nach dem Tod des Erlaubnisinhabers.', id: REDUNDANT_WITH:yalo7hai67p6ful3quft, in: obligations:`GastG__§4_Abs1_Nr4__1`, out: obligations:`GastG__§10_Satz1_2__1` } ];

-- ------------------------------
-- TABLE: REFERENCES
-- ------------------------------

DEFINE TABLE REFERENCES TYPE ANY SCHEMALESS PERMISSIONS NONE;




-- ------------------------------
-- TABLE DATA: REFERENCES
-- ------------------------------

INSERT RELATION [ { evidence: '§4 Abs.1 Nr.3 und §5 Abs.1 Nr.3 GastG verweisen auf das Bundes-Immissionsschutzgesetz.', id: REFERENCES:822yzm8x41s9k1sovlna, in: laws:GastG, out: laws:BImSchG }, { evidence: '§4 Abs.1 Nr.4 GastG verweist auf lebensmittelrechtliche Kenntnisse, die in der Verordnung (EG) Nr. 852/2004 geregelt sind.', id: REFERENCES:ccl3ndv133rh4xvmp6pf, in: obligations:`GastG__§4_Abs1_Nr4__1`, out: laws:EC_852_2004 }, { evidence: '§4 Abs.1 Nr.1 GastG verweist auf den Jugendschutz, der im Jugendarbeitsschutzgesetz geregelt ist.', id: REFERENCES:xghi9gbp4p87x3t7ukju, in: laws:GastG, out: laws:JuSchG } ];

-- ------------------------------
-- TABLE: REQUIRED_IN
-- ------------------------------

DEFINE TABLE REQUIRED_IN TYPE ANY SCHEMALESS PERMISSIONS NONE;




-- ------------------------------
-- TABLE DATA: REQUIRED_IN
-- ------------------------------

INSERT RELATION [ { evidence: 'Die Auskunftserteilung nach §22 Abs.1 GastG ist ein Prozessschritt im Rahmen der behördlichen Überwachung.', id: REQUIRED_IN:0ne67fbudb6gwwwme5vd, in: obligations:`GastG__§22_Abs1__1`, out: process_steps:step_behoerdenauskunft }, { evidence: 'Der Nachweis nach §4 Abs.1 Nr.4 GastG ist Teil der Erlaubnisbeantragung.', id: REQUIRED_IN:6uokhvtn6pvbn61dezlq, in: obligations:`GastG__§4_Abs1_Nr4__1`, out: process_steps:step_erlaubnisbeantragung }, { evidence: 'Die Anzeige nach §34 Abs.3 GastG ist ein Prozessschritt für bestehende Betriebe.', id: REQUIRED_IN:a7jisx1p04bwsrpjrssx, in: obligations:`GastG__§34_Abs3__1`, out: process_steps:step_betriebsanzeige_uebergangsvorschrift }, { evidence: 'Die Duldung von Prüfungen nach §22 Abs.2 GastG ist ein Prozessschritt im Rahmen der behördlichen Überwachung.', id: REQUIRED_IN:a8n033fhdlkvbzdqzr4p, in: obligations:`GastG__§22_Abs2__1`, out: process_steps:step_behoerdenzugang }, { evidence: 'Die Anzeige nach §9 Satz 3 GastG ist ein Prozessschritt bei einem Stellvertreterwechsel.', id: REQUIRED_IN:imoc9of1wldcj446jmdd, in: obligations:`GastG__§9_Satz3__1`, out: process_steps:step_anzeige_stellvertreterwechsel }, { evidence: 'Die Anzeige nach §10 Satz 3 GastG ist ein Prozessschritt bei der Weiterführung nach dem Tod des Erlaubnisinhabers.', id: REQUIRED_IN:ug17vko40rfraqj77xl0, in: obligations:`GastG__§10_Satz3__1`, out: process_steps:step_anzeige_weiterfuehrung_nach_tod }, { evidence: 'Die Beantragung der Erlaubnis nach §2 Abs.1 GastG ist ein zentraler Schritt im Eröffnungsprozess.', id: REQUIRED_IN:xafa0bjgudc3n3jhpxhi, in: obligations:`GastG__§2_Abs1__1`, out: process_steps:step_erlaubnisbeantragung } ];

-- ------------------------------
-- TABLE: authorities
-- ------------------------------

DEFINE TABLE authorities TYPE ANY SCHEMALESS PERMISSIONS NONE;




-- ------------------------------
-- TABLE DATA: authorities
-- ------------------------------

INSERT [ { entity_type: 'Authority', full_name: 'Erlaubnisbehörde (zuständige Behörde für die Erteilung von Gaststättenerlaubnissen)', id: authorities:`Erlaubnisbehörde`, jurisdiction: 'Germany', level: 'municipal', role_in_process: 'Erteilung, Überwachung und Widerruf von Gaststättenerlaubnissen sowie Entgegennahme von Anzeigen und Nachweisen.' }, { entity_type: 'Authority', full_name: 'Industrie- und Handelskammer', id: authorities:Industrie_und_Handelskammer, jurisdiction: 'Germany', level: 'state', role_in_process: 'Ausstellung von Bescheinigungen über lebensmittelrechtliche Kenntnisse nach §4 Abs.1 Nr.4 GastG.' }, { entity_type: 'Authority', full_name: 'Landesregierungen', id: authorities:Landesregierungen, jurisdiction: 'Germany', level: 'state', role_in_process: 'Erlass von Rechtsverordnungen zur Durchführung des Gaststättengesetzes, z.B. zu Mindestanforderungen an Räume oder Sperrzeiten.' }, { entity_type: 'Authority', full_name: 'Zuständige Behörde (für Überwachung und Auskunft)', id: authorities:`zuständige_Behörde`, jurisdiction: 'Germany', level: 'municipal', role_in_process: 'Überwachung der Einhaltung des Gaststättengesetzes, Entgegennahme von Auskünften und Durchführung von Prüfungen.' } ];

-- ------------------------------
-- TABLE: laws
-- ------------------------------

DEFINE TABLE laws TYPE ANY SCHEMALESS PERMISSIONS NONE;




-- ------------------------------
-- TABLE DATA: laws
-- ------------------------------

INSERT [ { entity_type: 'Law', full_name: 'Bundes-Immissionsschutzgesetz', id: laws:BImSchG, jurisdiction: 'Germany', level: 'federal', relevant_articles: [] }, { entity_type: 'Law', full_name: 'Verordnung (EG) Nr. 852/2004 des Europäischen Parlaments und des Rates vom 29. April 2004 über Lebensmittelhygiene', id: laws:EC_852_2004, jurisdiction: 'EU', level: 'EU', relevant_articles: [] }, { entity_type: 'Law', full_name: 'Gaststättengesetz in der Fassung der Bekanntmachung vom 20. November 1998 (BGBl. I S. 3418)', id: laws:GastG, jurisdiction: 'Germany', level: 'federal', relevant_articles: ['§1', '§2', '§3', '§4', '§5', '§6', '§8', '§9', '§10', '§11', '§12', '§14', '§15', '§18', '§20', '§21', '§22', '§24', '§25', '§26', '§28', '§30', '§31', '§32', '§34'] }, { entity_type: 'Law', full_name: 'Jugendarbeitsschutzgesetz', id: laws:JuSchG, jurisdiction: 'Germany', level: 'federal', relevant_articles: ['§26'] } ];

-- ------------------------------
-- TABLE: obligations
-- ------------------------------

DEFINE TABLE obligations TYPE ANY SCHEMALESS PERMISSIONS NONE;




-- ------------------------------
-- TABLE DATA: obligations
-- ------------------------------

INSERT [ { actor_type: 'restaurant_operator', description: 'Nach dem Tode des Erlaubnisinhabers müssen die in §10 Satz 1 und 2 genannten Personen innerhalb von sechs Monaten den Nachweis nach §4 Abs.1 Nr.4 (lebensmittelrechtliche Kenntnisse) erbringen.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'once', id: obligations:`GastG__§10_Satz1_2__1`, notes: 'Die Frist beginnt mit der Weiterführung des Betriebs.', obligation_type: 'document', original_intent: 'Schützt die öffentliche Gesundheit, indem sichergestellt wird, dass auch nach einem Wechsel der Betriebsverantwortlichen grundlegende lebensmittelrechtliche Kenntnisse vorliegen.', penalty_if_violated: 'Widerruf der Erlaubnis nach §15 Abs.3 Nr.7 GastG', receiving_authority: 'Erlaubnisbehörde', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§10 Satz 1 und 2', verbatim_trigger: 'Die in den Sätzen 1 und 2 bezeichneten Personen haben... den Nachweis nach § 4 Abs. 1 Nr. 4 zu erbringen.' }, { actor_type: 'restaurant_operator', description: 'Nach dem Tode des Erlaubnisinhabers müssen Ehegatten, Lebenspartner, minderjährige Erben, Nachlassverwalter, Nachlasspfleger oder Testamentsvollstrecker der Erlaubnisbehörde unverzüglich anzeigen, wenn sie den Betrieb weiterführen wollen.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'per_event', id: obligations:`GastG__§10_Satz3__1`, notes: 'Die Anzeige ist Voraussetzung für die Weiterführung des Betriebs.', obligation_type: 'notify', original_intent: 'Sichert die Transparenz über die verantwortlichen Personen im Betrieb und ermöglicht die Überprüfung ihrer Zuverlässigkeit.', penalty_if_violated: 'Ordnungswidrigkeit nach §28 Abs.1 Nr.5 GastG', receiving_authority: 'Erlaubnisbehörde', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§10 Satz 3', verbatim_trigger: 'Die in den Sätzen 1 und 2 bezeichneten Personen haben der Erlaubnisbehörde unverzüglich Anzeige zu erstatten, wenn sie den Betrieb weiterführen wollen.' }, { actor_type: 'restaurant_operator', description: 'Der Betreiber, sein Stellvertreter oder die mit der Leitung des Betriebs beauftragten Personen müssen den zuständigen Behörden die für die Durchführung des Gesetzes erforderlichen Auskünfte erteilen.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'per_event', id: obligations:`GastG__§22_Abs1__1`, obligation_type: 'report', original_intent: 'Ermöglicht die effektive Überwachung des Betriebs und die Durchsetzung der gesetzlichen Anforderungen.', penalty_if_violated: 'Ordnungswidrigkeit nach §28 Abs.1 Nr.11 GastG', receiving_authority: 'zuständige Behörde', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§22 Abs.1', verbatim_trigger: 'haben den zuständigen Behörden die für die Durchführung dieses Gesetzes... erforderlichen Auskünfte zu erteilen.' }, { actor_type: 'restaurant_operator', description: 'Der Betreiber muss den zuständigen Behörden den Zutritt zu Grundstücken und Geschäftsräumen, die Vornahme von Prüfungen und Besichtigungen sowie die Einsicht in geschäftliche Unterlagen gestatten.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'continuous', id: obligations:`GastG__§22_Abs2__1`, notes: 'Der Auskunftspflichtige hat diese Maßnahmen zu dulden.', obligation_type: 'inspect', original_intent: 'Ermöglicht die effektive Überwachung des Betriebs und die Durchsetzung der gesetzlichen Anforderungen.', penalty_if_violated: 'Ordnungswidrigkeit nach §28 Abs.1 Nr.11 GastG', receiving_authority: 'zuständige Behörde', requires_physical_presence: true, source_law_id: 'GastG', source_paragraph: '§22 Abs.2', verbatim_trigger: 'Die von der zuständigen Behörde... beauftragten Personen sind befugt, Grundstücke und Geschäftsräume des Auskunftspflichtigen zu betreten, dort Prüfungen und Besichtigungen vorzunehmen und in die geschäftlichen Unterlagen... Einsicht zu nehmen.' }, { actor_type: 'restaurant_operator', description: 'Der Betreiber eines Gaststättengewerbes muss eine Erlaubnis beantragen und erhalten, bevor er den Betrieb aufnimmt.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'once', id: obligations:`GastG__§2_Abs1__1`, notes: 'Ausnahmen für bestimmte Betriebe sind in §2 Abs.2 geregelt.', obligation_type: 'permit', original_intent: 'Sichert die Kontrolle über die Zuverlässigkeit des Betreibers und die Eignung der Räumlichkeiten, um öffentliche Sicherheit und Ordnung zu gewährleisten.', penalty_if_violated: 'Ordnungswidrigkeit nach §28 Abs.1 Nr.1 GastG', receiving_authority: 'Erlaubnisbehörde', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§2 Abs.1', verbatim_trigger: 'Wer ein Gaststättengewerbe betreiben will, bedarf der Erlaubnis.' }, { actor_type: 'restaurant_operator', description: 'Der Betreiber, der eine vor Inkrafttreten des Gesetzes erteilte Erlaubnis nicht nachweisen kann oder unter die Übergangsvorschrift des §34 Abs.2 fällt, muss seinen Betrieb der zuständigen Behörde anzeigen.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'once', id: obligations:`GastG__§34_Abs3__1`, notes: 'Die Anzeige muss innerhalb von sechs Monaten nach Inkrafttreten des Gesetzes erstattet werden.', obligation_type: 'notify', original_intent: 'Sichert die Transparenz über bestehende Betriebe und ermöglicht die Überprüfung ihrer Rechtmäßigkeit.', penalty_if_violated: 'Erlöschen der Erlaubnis nach §34 Abs.3 GastG', receiving_authority: 'Erlaubnisbehörde', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§34 Abs.3', verbatim_trigger: 'hat seinen Betrieb der zuständigen Behörde anzuzeigen.' }, { actor_type: 'authority', description: 'Die Erlaubnis muss für eine bestimmte Betriebsart und bestimmte Räume erteilt werden, und die Betriebsart ist in der Erlaubnisurkunde zu bezeichnen.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'once', id: obligations:`GastG__§3_Abs1__1`, notes: 'Die Betriebsart bestimmt sich nach der Art und Weise der Betriebsgestaltung.', obligation_type: 'document', original_intent: 'Gewährleistet Klarheit über den Umfang der erlaubten Tätigkeit und verhindert missbräuchliche Nutzung der Erlaubnis.', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§3 Abs.1', verbatim_trigger: 'Die Erlaubnis ist für eine bestimmte Betriebsart und für bestimmte Räume zu erteilen.' }, { actor_type: 'restaurant_operator', description: 'Der Antragsteller muss durch eine Bescheinigung einer Industrie- und Handelskammer nachweisen, dass er oder sein Stellvertreter über die Grundzüge der notwendigen lebensmittelrechtlichen Kenntnisse unterrichtet worden ist.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'once', id: obligations:`GastG__§4_Abs1_Nr4__1`, notes: 'Die Bescheinigung ist Voraussetzung für die Erteilung der Erlaubnis.', obligation_type: 'document', original_intent: 'Schützt die öffentliche Gesundheit, indem sichergestellt wird, dass Betreiber über grundlegende lebensmittelrechtliche Kenntnisse verfügen.', penalty_if_violated: 'Versagung der Erlaubnis nach §4 Abs.1 Nr.4 GastG', receiving_authority: 'Erlaubnisbehörde', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§4 Abs.1 Nr.4', verbatim_trigger: 'der Antragsteller nicht durch eine Bescheinigung einer Industrie- und Handelskammer nachweist, daß er oder sein Stellvertreter (§ 9) über die Grundzüge der für den in Aussicht genommenen Betrieb notwendigen lebensmittelrechtlichen Kenntnisse unterrichtet worden ist...' }, { actor_type: 'restaurant_operator', description: 'Bei juristischen Personen oder nichtrechtsfähigen Vereinen muss die Berufung einer neuen vertretungsberechtigten Person unverzüglich der Erlaubnisbehörde angezeigt werden.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'per_event', id: obligations:`GastG__§4_Abs2__1`, obligation_type: 'notify', original_intent: 'Sichert die Transparenz über die verantwortlichen Personen im Betrieb und ermöglicht die Überprüfung ihrer Zuverlässigkeit.', receiving_authority: 'Erlaubnisbehörde', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§4 Abs.2', verbatim_trigger: 'ist dies unverzüglich der Erlaubnisbehörde anzuzeigen.' }, { actor_type: 'restaurant_operator', description: 'Der Gewerbetreibende muss Auflagen zum Schutz der Gäste, Beschäftigten oder der Allgemeinheit erfüllen, die von der Erlaubnisbehörde erteilt werden.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'continuous', id: obligations:`GastG__§5_Abs1__1`, notes: 'Auflagen können jederzeit erteilt werden und sind verbindlich.', obligation_type: 'other', original_intent: 'Schützt Gäste, Beschäftigte und die Allgemeinheit vor Gefahren und Belästigungen, die vom Betrieb ausgehen können.', penalty_if_violated: 'Ordnungswidrigkeit nach §28 Abs.1 Nr.2 GastG', receiving_authority: 'Erlaubnisbehörde', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§5 Abs.1', verbatim_trigger: 'Gewerbetreibenden, die einer Erlaubnis bedürfen, können jederzeit Auflagen... erteilt werden.' }, { actor_type: 'restaurant_operator', description: 'Der Betreiber muss auf Verlangen alkoholfreie Getränke zum Verzehr an Ort und Stelle verabreichen, wenn der Ausschank alkoholischer Getränke gestattet ist.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'continuous', id: obligations:`GastG__§6_Satz1__1`, notes: 'Mindestens ein alkoholfreies Getränk muss nicht teurer sein als das billigste alkoholische Getränk.', obligation_type: 'other', original_intent: 'Fördert den verantwortungsvollen Umgang mit Alkohol und bietet Gästen alkoholfreie Alternativen an.', penalty_if_violated: 'Ordnungswidrigkeit nach §28 Abs.2 Nr.1 GastG', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§6 Satz 1', verbatim_trigger: 'sind auf Verlangen auch alkoholfreie Getränke zum Verzehr an Ort und Stelle zu verabreichen.' }, { actor_type: 'restaurant_operator', description: 'Der Betreiber muss mindestens ein alkoholfreies Getränk nicht teurer anbieten als das billigste alkoholische Getränk.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'continuous', id: obligations:`GastG__§6_Satz2__1`, notes: 'Der Preisvergleich erfolgt auf der Grundlage des hochgerechneten Preises für einen Liter der betreffenden Getränke.', obligation_type: 'other', original_intent: 'Fördert den verantwortungsvollen Konsum alkoholfreier Getränke und verhindert die Diskriminierung von Gästen, die keinen Alkohol konsumieren möchten.', penalty_if_violated: 'Ordnungswidrigkeit nach §28 Abs.2 Nr.1 GastG', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§6 Satz 2', verbatim_trigger: 'Davon ist mindestens ein alkoholfreies Getränk nicht teurer zu verabreichen als das billigste alkoholische Getränk.' }, { actor_type: 'restaurant_operator', description: 'Der Betreiber muss den Betrieb innerhalb eines Jahres nach Erteilung der Erlaubnis beginnen, andernfalls erlischt die Erlaubnis.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'once', id: obligations:`GastG__§8__1`, notes: 'Die Frist kann verlängert werden, wenn ein wichtiger Grund vorliegt.', obligation_type: 'other', original_intent: 'Verhindert das Horten von Erlaubnissen und stellt sicher, dass die Erlaubnis nur für aktive Betriebe genutzt wird.', penalty_if_violated: 'Erlöschen der Erlaubnis nach §8 GastG', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§8', verbatim_trigger: 'Die Erlaubnis erlischt, wenn der Inhaber den Betrieb nicht innerhalb eines Jahres nach Erteilung der Erlaubnis begonnen... hat.' }, { actor_type: 'restaurant_operator', description: 'Wer ein erlaubnisbedürftiges Gaststättengewerbe durch einen Stellvertreter betreiben will, muss eine Stellvertretungserlaubnis beantragen und erhalten.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'once', id: obligations:`GastG__§9_Satz1__1`, notes: 'Die Erlaubnis wird dem Erlaubnisinhaber für einen bestimmten Stellvertreter erteilt.', obligation_type: 'permit', original_intent: 'Sichert die Kontrolle über die Zuverlässigkeit des Stellvertreters und verhindert den Missbrauch der Stellvertretung.', penalty_if_violated: 'Ordnungswidrigkeit nach §28 Abs.1 Nr.4 GastG', receiving_authority: 'Erlaubnisbehörde', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§9 Satz 1', verbatim_trigger: 'Wer ein erlaubnisbedürftiges Gaststättengewerbe durch einen Stellvertreter betreiben will, bedarf einer Stellvertretungserlaubnis;' }, { actor_type: 'restaurant_operator', description: 'Der Betreiber muss der Erlaubnisbehörde unverzüglich anzeigen, wenn das Gewerbe nicht mehr durch den Stellvertreter betrieben wird.', digital_explicitly_allowed: false, digital_explicitly_excluded: false, entity_type: 'Obligation', frequency: 'per_event', id: obligations:`GastG__§9_Satz3__1`, obligation_type: 'notify', original_intent: 'Sichert die Transparenz über die verantwortlichen Personen im Betrieb und ermöglicht die Überprüfung ihrer Zuverlässigkeit.', penalty_if_violated: 'Ordnungswidrigkeit nach §28 Abs.1 Nr.5 GastG', receiving_authority: 'Erlaubnisbehörde', requires_physical_presence: false, source_law_id: 'GastG', source_paragraph: '§9 Satz 3', verbatim_trigger: 'Wird das Gewerbe nicht mehr durch den Stellvertreter betrieben, so ist dies unverzüglich der Erlaubnisbehörde anzuzeigen.' } ];

-- ------------------------------
-- TABLE: process_steps
-- ------------------------------

DEFINE TABLE process_steps TYPE ANY SCHEMALESS PERMISSIONS NONE;




-- ------------------------------
-- TABLE DATA: process_steps
-- ------------------------------

INSERT [ { entity_type: 'ProcessStep', id: process_steps:step_anzeige_stellvertreterwechsel, must_precede_opening: false, name: 'Anzeige des Stellvertreterwechsels', responsible_authority: 'Erlaubnisbehörde', step_type: 'form_submission' }, { entity_type: 'ProcessStep', id: process_steps:step_anzeige_weiterfuehrung_nach_tod, must_precede_opening: false, name: 'Anzeige der Weiterführung nach Tod des Erlaubnisinhabers', responsible_authority: 'Erlaubnisbehörde', step_type: 'form_submission' }, { entity_type: 'ProcessStep', id: process_steps:step_behoerdenauskunft, must_precede_opening: false, name: 'Erteilung von Auskünften an Behörden', responsible_authority: 'zuständige_Behörde', step_type: 'form_submission' }, { entity_type: 'ProcessStep', id: process_steps:step_behoerdenzugang, must_precede_opening: false, name: 'Gestattung des Behördenzugangs für Prüfungen', responsible_authority: 'zuständige_Behörde', step_type: 'in_person_visit' }, { entity_type: 'ProcessStep', id: process_steps:step_betriebsanzeige_uebergangsvorschrift, must_precede_opening: false, name: 'Anzeige des Betriebs nach Übergangsvorschrift', responsible_authority: 'Erlaubnisbehörde', step_type: 'form_submission' }, { entity_type: 'ProcessStep', id: process_steps:step_erlaubnisbeantragung, must_precede_opening: true, name: 'Beantragung der Gaststättenerlaubnis', responsible_authority: 'Erlaubnisbehörde', step_type: 'form_submission' }, { entity_type: 'ProcessStep', id: process_steps:step_nachweis_lebensmittelkenntnisse, must_precede_opening: true, name: 'Nachweis der lebensmittelrechtlichen Kenntnisse', responsible_authority: 'Industrie_und_Handelskammer', step_type: 'document_creation' } ];

