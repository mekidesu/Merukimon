--// Merukimon v3.1 (UI: LinoriaLib)
local SCRIPT_STARTED = os.clock()
if getgenv().__MK_UNLOAD then pcall(getgenv().__MK_UNLOAD) end
if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local Light = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local LP = Players.LocalPlayer

--// ===================== CONFIG (edite aqui) =====================
local CONFIG = {
    Name = "Merukimon",
    Entities = "Entities",   -- caminhos dentro do Workspace (use "Pasta.SubPasta")
    Pickups = "Pickups",
    Lockers = "Lockers",
    Folder = "Merukimon",    -- pasta das configs no workspace do executor
    Library = "https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/1be38aa599bb1f6a7c28f47e6fc13ade52dd0acd/Library.lua",
}

--// ===================== IDIOMAS =====================
-- ordem: en | pt | es | fr | de | it | ru | zh
local LANGS = { "English", "Português", "Español", "Français", "Deutsch", "Italiano", "Русский", "中文" }
local S = {
main="Main|Principal|Principal|Principal|Haupt|Principale|Главная|主页",
player="Player|Jogador|Jugador|Joueur|Spieler|Giocatore|Игрок|玩家",
visuals="Visuals|Visuais|Visuales|Visuels|Optik|Grafica|Визуал|视觉",
settings="Settings|Ajustes|Ajustes|Options|Optionen|Opzioni|Настройки|设置",
automation="Auto Play|Jogar automaticamente|Juego automático|Jeu automatique|Auto-Spiel|Gioco automatico|Авто-игра|自动游玩",
movement="Movement|Movimento|Movimiento|Déplacement|Bewegung|Movimento|Движение|移动",
position="Position|Posição|Posición|Position|Position|Posizione|Позиция|位置",
keycard="Keycard|Keycard|Keycard|Carte|Schlüsselkarte|Tessera|Ключ-карта|钥匙卡",
safety="Safety|Segurança|Seguridad|Sécurité|Sicherheit|Sicurezza|Защита|安全",
interact="Auto interact|Auto interagir|Auto interactuar|Auto-interaction|Auto-Interaktion|Auto interazione|Авто-действие|自动互动",
prompts="Prompts|Prompts|Prompts|Invites|Prompts|Prompt|Подсказки|提示",
autotp="Auto Play|Jogar automaticamente|Juego automático|Jeu automatique|Auto-Spiel|Gioco automatico|Авто-игра|自动游玩",
method="Travel method|Modo de viagem|Modo de viaje|Mode de trajet|Reiseart|Tipo di spostamento|Способ перемещения|移动方式",
teleportwarn="⚠ Teleport mode is unstable and may desync your character.|⚠ O modo Teleport é instável e pode dessincronizar seu personagem.|⚠ El modo Teleport es inestable y puede desincronizar al personaje.|⚠ Le mode Teleport est instable et peut désynchroniser le personnage.|⚠ Teleport ist instabil und kann deinen Charakter desynchronisieren.|⚠ La modalità Teleport è instabile e può desincronizzare il personaggio.|⚠ Режим Teleport нестабилен и может вызвать рассинхронизацию.|⚠ 传送模式不稳定，可能导致角色不同步。",
tweenspeed="Tween speed|Velocidade do tween|Velocidad del tween|Vitesse du tween|Tween-Tempo|Velocità tween|Скорость твина|平移速度",
currency="Collect CurrencyNodes first|Coletar CurrencyNodes antes|Recoger CurrencyNodes antes|Ramasser les nodes d'abord|Erst Nodes sammeln|Raccogli prima i nodi|Сначала собрать ноды|先收集货币点",
nodedist="Node search radius (0 = all)|Raio dos nodes (0 = todos)|Radio de nodos (0 = todos)|Rayon des nodes (0 = tous)|Node-Radius (0 = alle)|Raggio nodi (0 = tutti)|Радиус нод (0 = все)|搜索半径 (0=全部)",
nodetime="Give up on a node after|Desistir do node após|Abandonar nodo tras|Abandonner après|Node aufgeben nach|Abbandona nodo dopo|Бросить ноду через|单点超时",
nodey="Height on node|Altura no node|Altura en el nodo|Hauteur sur node|Höhe am Node|Altezza sul nodo|Высота над нодой|节点高度",
side="Stand on side|Ficar no lado|Lado de llegada|Côté d'arrivée|Zielseite|Lato di arrivo|Сторона|到达方向",
dist="Gap from door|Distância da porta|Distancia a la puerta|Écart de la porte|Abstand zur Tür|Distanza porta|Отступ от двери|与门距离",
height="Height offset|Ajuste de altura|Ajuste de altura|Décalage hauteur|Höhenversatz|Scarto altezza|Смещение высоты|高度偏移",
tpnow="Go to door now|Ir até a porta agora|Ir a la puerta ahora|Aller à la porte|Jetzt zur Tür|Vai alla porta|К двери сейчас|立即前往门",
kc="Solve keycard doors|Resolver portas com keycard|Resolver puertas con keycard|Ouvrir portes à carte|Kartentüren lösen|Apri porte con tessera|Открывать двери с картой|自动处理刷卡门",
kctime="Max time on keycard|Tempo máx. na keycard|Tiempo máx. keycard|Temps max carte|Max. Zeit Karte|Tempo max tessera|Макс. время на карте|拿卡超时",
rtime="Max time on reader|Tempo máx. no leitor|Tiempo máx. lector|Temps max lecteur|Max. Zeit Leser|Tempo max lettore|Макс. время на считывателе|读卡超时",
standy="Height at reader|Altura no leitor|Altura en el lector|Hauteur au lecteur|Höhe am Leser|Altezza al lettore|Высота у считывателя|读卡器高度",
evade="Hide from entities|Fugir das entidades|Huir de entidades|Fuir les entités|Vor Wesen fliehen|Evita le entità|Уклоняться от монстров|躲避实体",
evlist="Entity names (comma)|Nomes (com vírgula)|Nombres (con coma)|Noms (virgules)|Namen (Komma)|Nomi (virgole)|Имена (через запятую)|实体名称 (逗号分隔)",
evdist="Danger radius (0 = any)|Raio de perigo (0 = qualquer)|Radio de peligro (0 = todo)|Rayon de danger (0 = tout)|Gefahrenradius (0 = alle)|Raggio pericolo (0 = tutti)|Радиус опасности (0 = любой)|危险半径 (0=任意)",
evh="Height above door|Altura acima da porta|Altura sobre la puerta|Hauteur sur la porte|Höhe über Tür|Altezza sopra porta|Высота над дверью|门上方高度",
status="Status: %s|Status: %s|Estado: %s|Statut : %s|Status: %s|Stato: %s|Статус: %s|状态: %s",
idle="idle|parado|inactivo|inactif|untätig|inattivo|ожидание|空闲",
node="collecting node|coletando node|recogiendo nodo|collecte du node|sammle Node|raccolta nodo|сбор ноды|收集中",
door="going to door|indo à porta|yendo a la puerta|vers la porte|gehe zur Tür|verso la porta|идём к двери|前往门",
hide="hiding|escondido|escondido|caché|versteckt|nascosto|прячемся|躲避中",
aura="Auto interact nearby|Interagir por perto|Interactuar cercanos|Interagir à proximité|In der Nähe interagieren|Interagisci vicino|Взаимодействовать рядом|自动互动附近",
range="Reach|Alcance|Alcance|Portée|Reichweite|Portata|Дальность|范围",
interval="Delay between uses|Intervalo entre usos|Intervalo entre usos|Délai entre actions|Pause zwischen Aktionen|Pausa tra usi|Задержка|互动间隔",
apick="Items|Itens|Objetos|Objets|Gegenstände|Oggetti|Предметы|物品",
akey="Keycard, reader, door|Keycard, leitor, porta|Keycard, lector, puerta|Carte, lecteur, porte|Karte, Leser, Tür|Tessera, lettore, porta|Карта, считыватель, дверь|卡、读卡器、门",
aother="Everything else|Todo o resto|Todo lo demás|Tout le reste|Alles andere|Tutto il resto|Всё остальное|其他",
instant="No hold time (not items)|Sem segurar (exceto itens)|Sin mantener (salvo objetos)|Sans maintien (hors objets)|Kein Halten (außer Items)|Senza tenere (no oggetti)|Без удержания (кроме предметов)|免长按 (物品除外)",
nolos="Through walls|Através de paredes|A través de paredes|À travers les murs|Durch Wände|Attraverso i muri|Сквозь стены|穿墙互动",
extend="Longer prompt reach|Aumentar alcance do prompt|Ampliar alcance del prompt|Portée étendue|Größere Reichweite|Portata estesa|Увеличить дальность|加长互动距离",
mult="Reach multiplier|Multiplicador de alcance|Multiplicador de alcance|Multiplicateur|Multiplikator|Moltiplicatore|Множитель|距离倍数",
fly="Fly|Voar|Volar|Voler|Fliegen|Volare|Полёт|飞行",
flyspeed="Fly speed|Velocidade de voo|Velocidad de vuelo|Vitesse de vol|Flugtempo|Velocità volo|Скорость полёта|飞行速度",
noclip="Noclip|Noclip|Noclip|Noclip|Noclip|Noclip|Ноклип|穿墙",
ws="Custom walk speed|Velocidade personalizada|Velocidad personalizada|Vitesse de marche|Eigenes Lauftempo|Velocità personale|Своя скорость|自定义移速",
speed="Walk speed|Velocidade|Velocidad|Vitesse|Tempo|Velocità|Скорость|速度",
camera="Camera|Câmera|Cámara|Caméra|Kamera|Telecamera|Камера|相机",
world="World|Mundo|Mundo|Monde|Welt|Mondo|Мир|世界",
fovon="Custom field of view|Campo de visão próprio|Campo de visión propio|Champ de vision|Eigenes Sichtfeld|Campo visivo|Свой угол обзора|自定义视野",
fov="Field of view|Campo de visão|Campo de visión|Champ de vision|Sichtfeld|Campo visivo|Угол обзора|视野",
hud="Game HUD|HUD do jogo|HUD del juego|HUD du jeu|Spiel-HUD|HUD di gioco|Интерфейс игры|游戏HUD",
fullbright="Fullbright|Fullbright|Fullbright|Luminosité max|Volle Helligkeit|Luminosità piena|Полная яркость|全亮",
esp="Enable ESP|Ativar ESP|Activar ESP|Activer ESP|ESP aktivieren|Attiva ESP|Включить ESP|启用透视",
targets="Targets|Alvos|Objetivos|Cibles|Ziele|Bersagli|Цели|目标",
style="ESP style|Estilo do ESP|Estilo del ESP|Style ESP|ESP-Stil|Stile ESP|Стиль ESP|透视样式",
e_ent="Entities|Entidades|Entidades|Entités|Wesen|Entità|Монстры|实体",
e_pick="Items|Itens|Objetos|Objets|Gegenstände|Oggetti|Предметы|物品",
e_lock="Lockers|Armários|Casilleros|Casiers|Spinde|Armadietti|Шкафы|柜子",
e_node="CurrencyNodes|CurrencyNodes|CurrencyNodes|CurrencyNodes|CurrencyNodes|CurrencyNodes|CurrencyNodes|货币点",
e_door="Doors|Portas|Puertas|Portes|Türen|Porte|Двери|门",
e_hazard="Hazards|Perigos|Peligros|Dangers|Gefahren|Pericoli|Опасности|危险",
notify="Notify when entities appear|Avisar quando entidades aparecerem|Avisar cuando aparezcan entidades|Alerter à l’apparition|Bei Erscheinen benachrichtigen|Avvisa quando compaiono|Уведомлять о появлении|实体出现时通知",
notifygone="Notify when entities disappear|Avisar quando entidades sumirem|Avisar cuando desaparezcan|Alerter à la disparition|Bei Verschwinden benachrichtigen|Avvisa quando scompaiono|Уведомлять об исчезновении|实体消失时通知",
names="Model names|Nomes dos modelos|Nombres de modelos|Noms des modèles|Modellnamen|Nomi modelli|Имена моделей|模型名称",
showdist="Distance|Distância|Distancia|Distance|Entfernung|Distanza|Расстояние|距离",
chams="Glow (chams)|Brilho (chams)|Brillo (chams)|Surbrillance|Leuchten|Bagliore|Подсветка|高亮",
boxes="Boxes|Caixas|Cajas|Boîtes|Boxen|Riquadri|Рамки|方框",
tracers="Tracer lines|Linhas guia|Líneas guía|Lignes|Linien|Linee|Трассеры|射线",
arrows="Offscreen arrows|Setas fora da tela|Flechas fuera de pantalla|Flèches hors écran|Pfeile außerhalb|Frecce fuori schermo|Стрелки за экраном|屏外箭头",
maxdist="Max distance (0 = no limit)|Distância máx. (0 = sem limite)|Distancia máx. (0 = sin límite)|Distance max (0 = infinie)|Max. Distanz (0 = endlos)|Distanza max (0 = nessuna)|Макс. дистанция (0 = без)|最大距离 (0=无限)",
textsize="Text size|Tamanho do texto|Tamaño del texto|Taille du texte|Textgröße|Dimensione testo|Размер текста|字体大小",
fill="Glow transparency|Transparência do brilho|Transparencia del brillo|Transparence|Transparenz|Trasparenza|Прозрачность|高亮透明度",
menu="Menu|Menu|Menú|Menu|Menü|Menu|Меню|菜单",
language="Language|Idioma|Idioma|Langue|Sprache|Lingua|Язык|语言",
menukey="Open/close menu key|Tecla do menu|Tecla del menú|Touche du menu|Menütaste|Tasto menu|Клавиша меню|菜单按键",
accent="Accent color|Cor de destaque|Color de acento|Couleur d'accent|Akzentfarbe|Colore accento|Цвет акцента|主题色",
gradient="Color gradient|Degradê de cores|Degradado de colores|Dégradé|Farbverlauf|Sfumatura|Градиент|渐变色",
keylist="Show keybind list|Mostrar lista de teclas|Mostrar lista de teclas|Liste des touches|Tastenliste zeigen|Lista tasti|Список клавиш|显示按键列表",
watermark="Watermark (FPS)|Marca d'água (FPS)|Marca de agua (FPS)|Filigrane (FPS)|Wasserzeichen (FPS)|Filigrana (FPS)|Водяной знак (FPS)|水印 (FPS)",
antiafk="Anti-AFK|Anti-AFK|Anti-AFK|Anti-AFK|Anti-AFK|Anti-AFK|Анти-АФК|防挂机",
unload="Unload script|Fechar script|Cerrar script|Décharger|Skript beenden|Chiudi script|Выгрузить|卸载脚本",
configs="Configs|Configs|Configs|Configs|Configs|Configurazioni|Конфиги|配置",
cfgname="New config name|Nome da nova config|Nombre de nueva config|Nom de la config|Neuer Config-Name|Nome nuova config|Имя конфига|新配置名称",
cfglist="Saved configs|Configs salvas|Configs guardadas|Configs enregistrées|Gespeicherte Configs|Config salvate|Сохранённые|已保存配置",
save="Save|Salvar|Guardar|Sauver|Speichern|Salva|Сохранить|保存",
load="Load|Carregar|Cargar|Charger|Laden|Carica|Загрузить|加载",
delete="Delete|Apagar|Borrar|Supprimer|Löschen|Elimina|Удалить|删除",
refresh="Refresh|Atualizar|Actualizar|Actualiser|Aktualisieren|Aggiorna|Обновить|刷新",
autoload="Load on startup|Carregar ao iniciar|Cargar al iniciar|Charger au démarrage|Beim Start laden|Carica all'avvio|Загружать при старте|启动时加载",
noauto="Disable autoload|Desativar autoload|Quitar autoload|Désactiver auto|Autoload aus|Disattiva autoload|Отключить автозагрузку|关闭自动加载",
autosave="Auto save current|Salvar automaticamente|Guardado automático|Sauvegarde auto|Automatisch speichern|Salvataggio auto|Автосохранение|自动保存",
export="Copy config|Copiar config|Copiar config|Copier config|Config kopieren|Copia config|Копировать|复制配置",
importtxt="Paste config here|Cole a config aqui|Pega la config aquí|Coller la config|Config einfügen|Incolla config|Вставьте конфиг|在此粘贴配置",
import="Import|Importar|Importar|Importer|Importieren|Importa|Импорт|导入",
reset="Reset all|Resetar tudo|Restablecer todo|Tout réinitialiser|Alles zurücksetzen|Reimposta tutto|Сбросить всё|全部重置",
ok="Done: %s|Feito: %s|Hecho: %s|Fait : %s|Fertig: %s|Fatto: %s|Готово: %s|完成: %s",
fail="Failed: %s|Falhou: %s|Falló: %s|Échec : %s|Fehler: %s|Errore: %s|Ошибка: %s|失败: %s",
imethod="Interaction method|Modo de interação|Modo de interacción|Méthode|Methode|Metodo|Способ|互动方式",
odelay="Circle after|Girar depois de|Girar después de|Tourner après|Kreisen nach|Gira dopo|Кружить через|多久后环绕",
oradius="Circle radius|Raio do giro|Radio del giro|Rayon du cercle|Kreisradius|Raggio del giro|Радиус круга|环绕半径",
ospeed="Circle speed|Velocidade do giro|Velocidad del giro|Vitesse du cercle|Kreistempo|Velocità del giro|Скорость круга|环绕速度",
camlook="Look at objective|Olhar para o objetivo|Mirar el objetivo|Regarder l'objectif|Zum Ziel schauen|Guarda l'obiettivo|Смотреть на цель|镜头看向目标",
theme="Theme|Tema|Tema|Thème|Design|Tema|Тема|主题",
themelist="Choose theme|Escolher tema|Elegir tema|Choisir un thème|Design wählen|Scegli tema|Выбрать тему|选择主题",
cmain="Panel color|Cor dos painéis|Color de paneles|Couleur panneaux|Feldfarbe|Colore pannelli|Цвет панелей|面板颜色",
cbg="Background color|Cor do fundo|Color de fondo|Couleur de fond|Hintergrundfarbe|Colore sfondo|Цвет фона|背景颜色",
cout="Outline color|Cor das bordas|Color de bordes|Couleur bordures|Rahmenfarbe|Colore bordi|Цвет рамок|边框颜色",
cfont="Text color|Cor do texto|Color del texto|Couleur du texte|Textfarbe|Colore testo|Цвет текста|文字颜色",
tname="My theme name|Nome do meu tema|Nombre de mi tema|Nom de mon thème|Name meines Designs|Nome del mio tema|Имя моей темы|我的主题名称",
tsave="Save theme|Salvar tema|Guardar tema|Sauver thème|Design speichern|Salva tema|Сохранить тему|保存主题",
tdel="Delete theme|Apagar tema|Borrar tema|Supprimer thème|Design löschen|Elimina tema|Удалить тему|删除主题",
avoidr="Entity avoid distance|Distância para evitar entidades|Distancia para evitar entidades|Distance d'évitement|Ausweichabstand|Distanza di evitamento|Дистанция уклонения|避让距离",
avoidh="Detour height (negative = below)|Altura do desvio (negativo = por baixo)|Altura del desvío (negativo = abajo)|Hauteur du détour (négatif = dessous)|Umweghöhe (negativ = unten)|Altezza deviazione (negativo = sotto)|Высота обхода (минус = снизу)|绕行高度 (负数=下方)",
misc="Misc|Diversos|Varios|Divers|Sonstiges|Varie|Разное|杂项",
notifybox="Notifications|Notificações|Notificaciones|Notifications|Meldungen|Notifiche|Уведомления|通知",
counter="Entity countermeasures|Contramedidas|Contramedidas|Contre-mesures|Gegenmaßnahmen|Contromisure|Контрмеры|实体对策",
utils="Utilities|Utilidades|Utilidades|Utilitaires|Werkzeuge|Utilità|Утилиты|工具",
actions="Actions|Ações|Acciones|Actions|Aktionen|Azioni|Действия|操作",
pressbox="Quick actions|Ações rápidas|Acciones rápidas|Actions rapides|Schnellaktionen|Azioni rapide|Быстрые действия|快捷操作",
freecam="Freecam|Câmera livre|Cámara libre|Caméra libre|Freie Kamera|Camera libera|Свободная камера|自由视角",
floating="Floating buttons|Botões flutuantes|Botones flotantes|Boutons flottants|Schwebende Tasten|Pulsanti mobili|Плавающие кнопки|悬浮按钮",
drop="Drop inventory|Soltar inventário|Soltar inventario|Vider l'inventaire|Inventar ablegen|Svuota inventario|Выбросить инвентарь|丢弃物品栏",
debris="Pull debris|Puxar destroços|Traer escombros|Ramener les débris|Trümmer holen|Recupera detriti|Притянуть обломки|拉取碎片",
amp="Escape Amplifier|Escapar do Amplifier|Escapar del Amplifier|Fuir l'Amplifier|Amplifier entkommen|Fuggi da Amplifier|Сбежать от Amplifier|逃离 Amplifier",
respawn="Reset character|Resetar personagem|Reiniciar personaje|Réinitialiser le perso|Charakter zurücksetzen|Reimposta personaggio|Сбросить персонажа|重置角色",
m_Teleport="Teleport|Teleporte|Teletransporte|Téléportation|Teleport|Teletrasporto|Телепорт|传送",
m_Tween="Tween|Deslizar|Deslizar|Glissement|Gleiten|Scorrimento|Плавно|平移",
m_Front="Front|Frente|Delante|Devant|Vorne|Davanti|Спереди|前",
m_Back="Back|Atrás|Detrás|Derrière|Hinten|Dietro|Сзади|后",
m_Left="Left|Esquerda|Izquierda|Gauche|Links|Sinistra|Слева|左",
m_Right="Right|Direita|Derecha|Droite|Rechts|Destra|Справа|右",
m_Center="Center|Centro|Centro|Centre|Mitte|Centro|Центр|中",
m_Key="Key|Tecla|Tecla|Touche|Taste|Tasto|Клавиша|按键",
m_Prompt="Prompt|Prompt|Prompt|Invite|Prompt|Prompt|Подсказка|提示",
m_Both="Both|Ambos|Ambos|Les deux|Beides|Entrambi|Оба|两者",
paused_slicer="paused: Anti-Slicer|pausado: Anti-Slicer|en pausa: Anti-Slicer|en pause : Anti-Slicer|pausiert: Anti-Slicer|in pausa: Anti-Slicer|пауза: Anti-Slicer|暂停：Anti-Slicer",
paused_by="paused: %s|pausado: %s|en pausa: %s|en pause : %s|pausiert: %s|in pausa: %s|пауза: %s|暂停：%s",
pathing="walking to door|caminhando até a porta|caminando a la puerta|marche vers la porte|laufe zur Tür|cammino verso la porta|идём пешком к двери|步行前往门",
waitdoor="waiting for door|esperando a porta|esperando la puerta|attente de la porte|warte auf Tür|attesa porta|ждём дверь|等待门",
appeared="%s appeared|%s apareceu|%s apareció|%s est apparu|%s erschienen|%s è apparso|%s появился|%s 出现了",
gone="%s disappeared|%s sumiu|%s desapareció|%s a disparu|%s verschwunden|%s è scomparso|%s исчез|%s 消失了",
notfound="%s not found|%s não encontrado|%s no encontrado|%s introuvable|%s nicht gefunden|%s non trovato|%s не найден|未找到 %s",
corron="Anti-Corrupter enabled|Anti-Corrupter ativado|Anti-Corrupter activado|Anti-Corrupter activé|Anti-Corrupter aktiviert|Anti-Corrupter attivo|Anti-Corrupter включён|Anti-Corrupter 已启用",
ampsent="Amplifier escape sent|Fuga do Amplifier enviada|Escape de Amplifier enviado|Fuite envoyée|Flucht gesendet|Fuga inviata|Побег отправлен|已发送逃脱",
freefail="Freecam: could not load the game module|Câmera livre: não carregou o módulo do jogo|Cámara libre: no se cargó el módulo|Caméra libre : module non chargé|Freie Kamera: Modul nicht geladen|Camera libera: modulo non caricato|Свободная камера: модуль не загружен|自由视角：模块加载失败",
freeon="Freecam enabled|Câmera livre ativada|Cámara libre activada|Caméra libre activée|Freie Kamera aktiviert|Camera libera attiva|Свободная камера включена|自由视角已开启",
nocrouch="Could not crouch|Não foi possível agachar|No se pudo agachar|Impossible de s'accroupir|Ducken fehlgeschlagen|Impossibile accovacciarsi|Не удалось присесть|无法蹲下",
invempty="Inventory is empty|Inventário vazio|Inventario vacío|Inventaire vide|Inventar ist leer|Inventario vuoto|Инвентарь пуст|物品栏为空",
dropstart="Dropping %d items|Soltando %d itens|Soltando %d objetos|Abandon de %d objets|Lege %d Items ab|Rilascio %d oggetti|Выбрасываем: %d|正在丢弃 %d 件",
dropdone="Total: %d · Dropped: %d · Failed: %d|Total: %d · Soltos: %d · Falhas: %d|Total: %d · Soltados: %d · Fallos: %d|Total : %d · Lâchés : %d · Échecs : %d|Gesamt: %d · Abgelegt: %d · Fehler: %d|Totale: %d · Rilasciati: %d · Errori: %d|Всего: %d · Выброшено: %d · Ошибок: %d|总数: %d · 已丢弃: %d · 失败: %d",
debrisdone="Moved: %d · Missing: %d · Failed: %d|Movidos: %d · Ausentes: %d · Falhas: %d|Movidos: %d · Ausentes: %d · Fallos: %d|Déplacés : %d · Absents : %d · Échecs : %d|Bewegt: %d · Fehlend: %d · Fehler: %d|Spostati: %d · Mancanti: %d · Errori: %d|Перемещено: %d · Нет: %d · Ошибок: %d|移动: %d · 缺失: %d · 失败: %d",
mobileon="Mobile controls enabled|Controles mobile ativados|Controles móviles activados|Commandes mobiles activées|Mobile Steuerung aktiv|Controlli mobili attivi|Мобильное управление включено|已启用手机控制",
b_menu="MENU|MENU|MENÚ|MENU|MENÜ|MENU|МЕНЮ|菜单",
b_auto="AUTO|AUTO|AUTO|AUTO|AUTO|AUTO|АВТО|自动",
b_noclip="NOCLIP|NOCLIP|NOCLIP|NOCLIP|NOCLIP|NOCLIP|НОКЛИП|穿墙",
b_fly="FLY|VOAR|VOLAR|VOL|FLUG|VOLA|ПОЛЁТ|飞行",
b_esp="ESP|ESP|ESP|ESP|ESP|ESP|ESP|透视",
b_full="LIGHT|LUZ|LUZ|LUMIÈRE|LICHT|LUCE|СВЕТ|全亮",
up="UP|SUBIR|SUBIR|HAUT|HOCH|SU|ВВЕРХ|上升",
down="DOWN|DESCER|BAJAR|BAS|RUNTER|GIÙ|ВНИЗ|下降",
keybinds="Keybinds|Teclas|Teclas|Touches|Tasten|Tasti|Клавиши|按键",
on="ON|LIG|SÍ|OUI|AN|SÌ|ВКЛ|开",
o_Door="Door %s|Porta %s|Puerta %s|Porte %s|Tür %s|Porta %s|Дверь %s|门 %s",
o_Currency="Currency|Moedas|Monedas|Monnaie|Währung|Valuta|Валюта|货币",
o_Code="Code: %s|Código: %s|Código: %s|Code : %s|Code: %s|Codice: %s|Код: %s|密码: %s",
o_Incubator="Incubator|Incubadora|Incubadora|Incubateur|Inkubator|Incubatrice|Инкубатор|孵化器",
o_ZeroTurret="Turret|Torreta|Torreta|Tourelle|Geschütz|Torretta|Турель|炮塔",
o_RunnerZero="Enhanced Zero|Zero Aprimorado|Zero Mejorado|Zero Amélioré|Verstärkter Zero|Zero Potenziato|Усиленный Zero|强化 Zero",
o_CodeDoor="Code Room|Sala do Código|Sala del Código|Salle à code|Coderaum|Stanza del codice|Комната с кодом|密码房",
o_SecurityComputer="Computer|Computador|Computadora|Ordinateur|Computer|Computer|Компьютер|电脑",
o_ExitDoor="Exit Door|Porta de Saída|Puerta de Salida|Porte de sortie|Ausgang|Porta d'uscita|Выход|出口",
o_ExposedWire="Exposed Wire|Fio Exposto|Cable Expuesto|Fil dénudé|Blankes Kabel|Filo scoperto|Оголённый провод|裸露电线",
o_HatchDoor="Hatch Door|Escotilha|Escotilla|Écoutille|Luke|Botola|Люк|舱门",
o_GoalLever="Door Lever|Alavanca da Porta|Palanca de Puerta|Levier de porte|Türhebel|Leva della porta|Рычаг двери|门拉杆",
o_Lever="Lever|Alavanca|Palanca|Levier|Hebel|Leva|Рычаг|拉杆",
antipush="Anti-PushArea|Anti-PushArea|Anti-PushArea|Anti-PushArea|Anti-PushArea|Anti-PushArea|Anti-PushArea|Anti-PushArea",
antiplayerpush="Anti-PlayerPush|Anti-PlayerPush|Anti-PlayerPush|Anti-PlayerPush|Anti-PlayerPush|Anti-PlayerPush|Anti-PlayerPush|Anti-PlayerPush",
third="Third person|Terceira pessoa|Tercera persona|Troisième personne|Dritte Person|Terza persona|Вид от 3-го лица|第三人称",
e_player="Players|Jogadores|Jugadores|Joueurs|Spieler|Giocatori|Игроки|玩家",
anim="Theme animation|Animação do tema|Animación del tema|Animation du thème|Theme-Animation|Animazione tema|Анимация темы|主题动画",
fx="Effect|Efeito|Efecto|Effet|Effekt|Effetto|Эффект|特效",
accent2="Second color|Segunda cor|Segundo color|Seconde couleur|Zweitfarbe|Secondo colore|Второй цвет|第二颜色",
animspeed="Animation speed|Velocidade da animação|Velocidad de animación|Vitesse d'animation|Animationstempo|Velocità animazione|Скорость анимации|动画速度",
m_Off="Off|Desligada|Apagada|Désactivée|Aus|Spenta|Выкл|关闭",
m_Rainbow="Rainbow|Arco-íris|Arcoíris|Arc-en-ciel|Regenbogen|Arcobaleno|Радуга|彩虹",
m_Pulse="Pulse|Pulsar|Pulso|Pulsation|Puls|Pulsazione|Пульс|脉冲",
m_Gradient="Gradient|Degradê|Degradado|Dégradé|Verlauf|Sfumatura|Градиент|渐变",
m_Aurora="Aurora|Aurora|Aurora|Aurore|Polarlicht|Aurora|Сияние|极光",
m_None="None|Nenhum|Ninguno|Aucun|Keiner|Nessuno|Нет|无",
m_Snow="Snow|Neve|Nieve|Neige|Schnee|Neve|Снег|雪",
m_Stars="Stars|Estrelas|Estrellas|Étoiles|Sterne|Stelle|Звёзды|星星",
m_Rain="Rain|Chuva|Lluvia|Pluie|Regen|Pioggia|Дождь|雨",
m_Bubbles="Bubbles|Bolhas|Burbujas|Bulles|Blasen|Bolle|Пузыри|气泡",
m_Embers="Embers|Brasas|Brasas|Braises|Glut|Braci|Искры|火星",
m_Matrix="Matrix|Matrix|Matrix|Matrix|Matrix|Matrix|Матрица|矩阵",
loaded="Loaded. Press %s to toggle the menu.|Carregado. Aperte %s para abrir/fechar.|Cargado. Pulsa %s para abrir/cerrar.|Chargé. Appuyez sur %s.|Geladen. %s öffnet das Menü.|Caricato. Premi %s.|Загружено. Меню: %s.|已加载。按 %s 开关菜单。",
}

local CFG_DIR = CONFIG.Folder .. "/configs"
local HAS_FILES = writefile and readfile and isfile and isfolder and makefolder and listfiles
if HAS_FILES then
    if not isfolder(CONFIG.Folder) then makefolder(CONFIG.Folder) end
    if not isfolder(CFG_DIR) then makefolder(CFG_DIR) end
end
local function readOr(path, default)
    if HAS_FILES and isfile(path) then return readfile(path) end
    return default
end

-- só inicia no subplace permitido
local ALLOWED_PLACE = 110588771464656
if game.PlaceId ~= ALLOWED_PLACE then
    local messages = {
        "This script only works in subplace %s.", "Este script só funciona no subplace %s.",
        "Este script solo funciona en el subplace %s.", "Ce script fonctionne uniquement dans le subplace %s.",
        "Dieses Skript läuft nur im Subplace %s.", "Questo script funziona solo nel subplace %s.",
        "Скрипт работает только в сабплейсе %s.", "此脚本只能在子场景 %s 中运行。",
    }
    local index = tonumber(readOr(CONFIG.Folder .. "/lang.txt", "1")) or 1
    local message = string.format(messages[index] or messages[1], tostring(ALLOWED_PLACE))
    warn("[Merukimon] " .. message)
    pcall(function()
        local lib = loadstring(game:HttpGet(CONFIG.Library))()
        lib:Notify("Merukimon | " .. message, 8)
        task.delay(9, function() lib:Unload() end)
    end)
    return
end

local libSource = game:HttpGet(CONFIG.Library)

-- corrige a lista de teclas da LinoriaLib (sem piscar, sem "None")
local function patch(find, new)
    local pos, count = 1, 0
    while true do
        local i, j = string.find(libSource, find, pos, true)
        if not i then break end
        libSource = libSource:sub(1, i - 1) .. new .. libSource:sub(j + 1)
        pos, count = i + #new, count + 1
    end
    if count == 0 then warn("[Merukimon] patch não aplicado: " .. find) end
end
patch("ContainerLabel.Text = string.format('[%s] %s (%s)', KeyPicker.Value, Info.Text, KeyPicker.Mode);",
    "local has = KeyPicker.Value ~= 'None'; ContainerLabel.Text = (has and ('[' .. KeyPicker.Value .. '] ') or '') .. Info.Text .. (State and (' (' .. (getgenv().__MK_ON or 'ON') .. ')') or '');")
patch("ContainerLabel.Visible = true;", "ContainerLabel.Visible = has or State;")
patch("ContainerLabel.TextColor3 = State and Library.AccentColor or Library.FontColor;", "ContainerLabel.TextColor3 = Library.FontColor;")
patch("Properties.TextColor3 = State and 'AccentColor' or 'FontColor';", "Properties.TextColor3 = 'FontColor';")
patch("Text = Info.Default;", "Text = Info.Default == 'None' and '-' or Info.Default;")
patch("if Input.UserInputType ~= Enum.UserInputType.MouseButton1 then",
    "if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then")
patch("Break = true;", "if Key == 'Backspace' or Key == 'Escape' then Key = 'None' end; Break = true;")
patch("DisplayLabel.Text = Key;", "DisplayLabel.Text = Key == 'None' and '-' or Key;")
patch("if KeyPicker.Mode == 'Toggle' then", "if KeyPicker.Mode == 'Toggle' and not InputService:GetFocusedTextBox() then")

-- toque em toggles, sliders, listas, cores e arraste
patch("Input.UserInputType == Enum.UserInputType.MouseButton1", "__mkPress(Input)")
patch("InputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)", "__mkHeld()")
patch("local nX = math.clamp(gPos + (nMPos - mPos) + Diff, 0, Slider.MaxSize);",
    "local nX = math.clamp((nMPos - Fill.AbsolutePosition.X) / (getgenv().__MK_SCALE or 1), 0, Slider.MaxSize);")
patch("Instance.Size.X.Offset * Instance.AnchorPoint.X", "Instance.AbsoluteSize.X * Instance.AnchorPoint.X")
patch("Instance.Size.Y.Offset * Instance.AnchorPoint.Y", "Instance.AbsoluteSize.Y * Instance.AnchorPoint.Y")
patch("ItemList.Text = (Str == '' and '--' or Str);",
    "ItemList.Text = (Str == '' and '--' or (Info.Format and Info.Format(Str) or Str));")
patch("Text = Value;", "Text = (type(Info) == 'table' and Info.Format) and Info.Format(Value) or Value;")
patch("Text = 'Keybinds';", "Text = getgenv().__MK_KEYBINDS or 'Keybinds';")
libSource = [[
local __UIS = game:GetService("UserInputService")
local __touches = 0
__UIS.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch then __touches += 1 end end)
__UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch then __touches = math.max(__touches - 1, 0) end end)
local function __mkPress(i)
    return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end
local function __mkHeld()
    return __touches > 0 or __UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
end
]] .. libSource

local function Run(langIndex, carry)
    local Library = loadstring(libSource)()
    local Toggles, Options = getgenv().Toggles, getgenv().Options
    local alive, conns = true, {}

    local function tr(key, ...)
        local row = S[key]
        if not row then return key end
        local parts = string.split(row, "|")
        local text = parts[langIndex] or parts[1]
        if select("#", ...) > 0 then return string.format(text, ...) end
        return text
    end
    getgenv().__MK_ON, getgenv().__MK_KEYBINDS = tr("on"), tr("keybinds")
    local function choice(value) return tr("m_" .. value) end
    local function on(id) return alive and Toggles[id] ~= nil and Toggles[id].Value end
    local function val(id) return Options[id] and Options[id].Value end
    local function connect(signal, fn)
        local c = signal:Connect(fn)
        conns[#conns + 1] = c
        return c
    end
    local function loop(interval, fn)
        task.spawn(function()
            while alive do
                local ok, err = pcall(fn)
                if not ok then warn("[Merukimon] " .. tostring(err)) end
                task.wait(interval)
            end
        end)
    end

    --// ---------- helpers do jogo ----------
    local function getChar()
        local c = LP.Character
        return c, (c and c:FindFirstChild("HumanoidRootPart")) :: any, (c and c:FindFirstChildOfClass("Humanoid")) :: any
    end
    local function resolve(path)
        local cur = Workspace
        for part in string.gmatch(path, "[^%.]+") do
            cur = cur and cur:FindFirstChild(part)
        end
        return cur
    end
    local FIXED = {
        ProgressDoor = "ProgressDoor",
        FallbackDoor = "Progress",
        Keycard = "Keycard",
        KeycardReader = "KeycardReader",
    }
    local CURRENCY_NAMES = {
        CurrencyNode = true,
        CurrencyNodeMedium = true,
        CurrencyNodeLarge = true,
    }
    local function isCurrencyName(name) return CURRENCY_NAMES[name] == true end
    local function readValueObject(valueObject)
        if not valueObject or not valueObject:IsA("ValueBase") then return nil end
        local dynamicValueObject: any = valueObject
        local ok, value = pcall(function() return dynamicValueObject.Value end)
        if ok then return value end
        return nil
    end
    local function writeValueObject(valueObject, value)
        if not valueObject or not valueObject:IsA("ValueBase") then return false end
        local dynamicValueObject: any = valueObject
        return pcall(function() dynamicValueObject.Value = value end)
    end
    local function isObject(o) return o:IsA("Model") or o:IsA("BasePart") end
    local function findNamed(name)
        if not name or name == "" then return nil end
        local o = Workspace:FindFirstChild(name, true)
        if o and isObject(o) then return o end
    end
    local function boundsOf(o)
        if o:IsA("Model") then return o:GetBoundingBox() end
        return o.CFrame, o.Size
    end
    local function inPickups(o)
        local f = resolve(CONFIG.Pickups)
        return f ~= nil and o:IsDescendantOf(f)
    end
    local function findDoor() return findNamed(FIXED.ProgressDoor) or findNamed(FIXED.FallbackDoor) end

    -- Objetos rastreados por nome fixo: CurrencyNodes e ProgressDoor.
    local tracked = {}
    local doors = getgenv().__MK_DOORS or { count = 0, ids = {} }
    getgenv().__MK_DOORS = doors
    local function doorNumber(o)
        if not doors.ids[o] then
            doors.count += 1
            doors.ids[o] = doors.count
        end
        return doors.ids[o]
    end
    local function isProgressDoor(o)
        return o.Name == FIXED.ProgressDoor or o.Name == FIXED.FallbackDoor
    end
    local function consider(o)
        if isObject(o) and (isCurrencyName(o.Name) or isProgressDoor(o)) then
            tracked[o] = true
            if isProgressDoor(o) then doorNumber(o) end
        end
    end
    local function rescan()
        table.clear(tracked)
        for _, d in ipairs(Workspace:GetDescendants()) do consider(d) end
    end

    local function setting(name): any
        local st = LP:FindFirstChild("Stats")
        local se = st and st:FindFirstChild("Settings")
        return se and se:FindFirstChild(name)
    end

    --// ---------- interação (mesmo método do KeycardReader) ----------
    local function interactables(model)
        local ps, cds = {}, {}
        local list = model:GetDescendants()
        table.insert(list, model)
        for _, d in ipairs(list) do
            if d:IsA("ProximityPrompt") then ps[#ps + 1] = d
            elseif d:IsA("ClickDetector") then cds[#cds + 1] = d end
        end
        return ps, cds
    end
    local prompts, clicks = {}, {} -- tabelas fortes: as fracas perdiam os prompts no Roblox
    local boost, busy = {}, {}
    local keyBusy = false
    local okVim, VIM = pcall(game.GetService, game, "VirtualInputManager")
    local function register(d)
        if d:IsA("ProximityPrompt") then
            prompts[d] = prompts[d] or { d.HoldDuration, d.MaxActivationDistance, d.RequiresLineOfSight }
        elseif d:IsA("ClickDetector") then
            clicks[d] = true
        end
    end
    local function applyPrompt(p)
        local o = prompts[p]
        if not o then return end
        local reach = on("Extend") and o[2] * val("Mult") or o[2]
        local boosted = boost[p] and boost[p][1] > os.clock()
        if boosted then reach = math.max(reach, boost[p][2]) end
        local hold = (on("Instant") and not inPickups(p)) and 0 or o[1]
        local los = not boosted and not on("NoLOS") and o[3]
        if p.HoldDuration ~= hold then p.HoldDuration = hold end
        if p.MaxActivationDistance ~= reach then p.MaxActivationDistance = reach end
        if p.RequiresLineOfSight ~= los then p.RequiresLineOfSight = los end
    end
    -- "apertar E": fireproximityprompt, tecla do prompt, ou os dois
    local function trigger(p, dist)
        register(p)
        if busy[p] then return end
        busy[p] = true
        boost[p] = { os.clock() + 1.5, (dist or 10) + 3 }
        applyPrompt(p)
        task.spawn(function()
            local ok, err = pcall(function()
                local method = val("InputMode")
                if method ~= "Key" then
                    if fireproximityprompt then
                        fireproximityprompt(p)
                    else
                        p:InputHoldBegin()
                        task.wait(p.HoldDuration + 0.05)
                        p:InputHoldEnd()
                    end
                end
                if method ~= "Prompt" and okVim and not keyBusy and not UIS:GetFocusedTextBox() then
                    keyBusy = true -- uma tecla por vez, para não cortar o hold
                    VIM:SendKeyEvent(true, p.KeyboardKeyCode, false, game)
                    task.wait(p.HoldDuration + 0.08)
                    VIM:SendKeyEvent(false, p.KeyboardKeyCode, false, game)
                    keyBusy = false
                end
            end)
            if not ok then warn("[Merukimon] prompt: " .. tostring(err)) end
            busy[p] = nil
        end)
    end
    local function pulse(ps, cds)
        for _, p in ipairs(ps) do
            if p.Parent and p.Enabled then trigger(p) end
        end
        for _, c in ipairs(cds) do
            if c.Parent and fireclickdetector then pcall(fireclickdetector, c) end
        end
    end

    --// ===================== INTERFACE =====================
    local Window = Library:CreateWindow({ Title = CONFIG.Name .. " | Vessel", Center = true, AutoShow = true, TabPadding = 2 })
    local viewport = Workspace.CurrentCamera.ViewportSize
    local uiScale = Instance.new("UIScale")
    uiScale.Scale = math.clamp(math.min(viewport.X / 570, viewport.Y / 620), 0.5, 1)
    uiScale.Parent = Window.Holder
    getgenv().__MK_SCALE = uiScale.Scale
    local TMain, TPlayer = Window:AddTab(tr("main")), Window:AddTab(tr("player"))
    local TVis, TSet = Window:AddTab(tr("visuals")), Window:AddTab(tr("settings"))
    local TMisc = Window:AddTab(tr("misc"))
    local dropInventory, debrisPickup, pressAmplifierEscape

    local function toggle(box, id, key, default, extra)
        local info = { Text = tr(key), Default = default or false }
        for k, v in pairs(extra or {}) do info[k] = v end
        return box:AddToggle(id, info)
    end
    local function bindable(box, id, key, bindKey)
        return toggle(box, id, key):AddKeyPicker(id .. "Key", { Default = bindKey or "None", SyncToggleState = true, Mode = "Toggle", Text = tr(key) })
    end
    local function slider(box, id, key, default, min, max, rounding, suffix)
        return box:AddSlider(id, { Text = tr(key), Default = default, Min = min, Max = max, Rounding = rounding or 0, Suffix = suffix or "" })
    end
    local function input(box, id, key, default, callback)
        return box:AddInput(id, { Text = tr(key), Default = default, Callback = callback })
    end

    -- Main
    local autoBox = TMain:AddLeftTabbox()
    local A, AP = autoBox:AddTab(tr("automation")), autoBox:AddTab(tr("position"))
    bindable(A, "AutoTP", "autotp")
    A:AddDropdown("Method", { Text = tr("method"), Values = { "Teleport", "Tween" }, Default = 2, Format = choice })
    local teleportWarning = A:AddLabel(" ")
    local function updateTeleportWarning()
        teleportWarning:SetText(val("Method") == "Teleport" and tr("teleportwarn") or " ")
    end
    Options.Method:OnChanged(updateTeleportWarning)
    updateTeleportWarning()
    slider(A, "TweenSpeed", "tweenspeed", 45, 10, 250)
    slider(A, "AvoidRadius", "avoidr", 14, 6, 40)
    slider(A, "DetourHeight", "avoidh", 30, -80, 80)
    toggle(A, "CamLook", "camlook", true)
    toggle(A, "Currency", "currency", true)
    slider(A, "NodeDist", "nodedist", 0, 0, 2000)
    slider(A, "NodeWait", "nodetime", 15, 3, 60, 0, "s")
    slider(A, "OrbitDelay", "odelay", 1.5, 0, 10, 1, "s")
    slider(A, "OrbitRadius", "oradius", 3, 1, 10, 1)
    slider(A, "OrbitSpeed", "ospeed", 6, 1, 20, 1)
    slider(A, "NodeY", "nodey", 1, -5, 10, 1)
    local status = A:AddLabel(tr("status", tr("idle")))
    AP:AddDropdown("Side", { Text = tr("side"), Values = { "Front", "Back", "Left", "Right", "Center" }, Default = "Back", Format = choice })
    slider(AP, "Gap", "dist", 3, 0, 40)
    slider(AP, "HeightOff", "height", 2, -10, 20)

    local safeBox = TMain:AddRightGroupbox(tr("safety"))
    toggle(safeBox, "Evade", "evade", true)
    input(safeBox, "EvadeNames", "evlist", "Prowler, Fiend")
    slider(safeBox, "EvadeRange", "evdist", 25, 0, 300)
    slider(safeBox, "EvadeHeight", "evh", 25, 5, 80)

    local K = TMain:AddRightGroupbox(tr("keycard"))
    toggle(K, "KC", "kc", true)
    slider(K, "CardWait", "kctime", 15, 3, 60, 0, "s")
    slider(K, "ReaderTime", "rtime", 8, 1, 30, 0, "s")
    slider(K, "StandY", "standy", 2, -5, 10)

    local I = TMain:AddLeftGroupbox(tr("interact"))
    bindable(I, "Aura", "aura")
    slider(I, "AuraRange", "range", 12, 4, 60)
    slider(I, "AuraDelay", "interval", 0.22, 0.05, 1, 2, "s")
    toggle(I, "AuraPick", "apick", false)
    toggle(I, "AuraKey", "akey", true)
    toggle(I, "AuraElse", "aother")
    I:AddDropdown("InputMode", { Text = tr("imethod"), Values = { "Key", "Prompt", "Both" }, Default = UIS.TouchEnabled and 3 or 1, Format = choice })

    local P = TMain:AddRightGroupbox(tr("prompts"))
    toggle(P, "Instant", "instant", true)
    toggle(P, "NoLOS", "nolos")
    toggle(P, "Extend", "extend")
    slider(P, "Mult", "mult", 3, 1, 20)

    -- Player
    local M = TPlayer:AddLeftGroupbox(tr("movement"))
    bindable(M, "Fly", "fly", "F")
    slider(M, "FlySpeed", "flyspeed", 60, 10, 300)
    bindable(M, "Noclip", "noclip")
    toggle(M, "WS", "ws")
    slider(M, "WSValue", "speed", 32, 8, 120)

    local C = TPlayer:AddRightGroupbox(tr("camera"))
    toggle(C, "FovOn", "fovon")
    local fovSetting = setting("FieldOfView")
    slider(C, "Fov", "fov", math.clamp(tonumber(readValueObject(fovSetting)) or 70, 30, 120), 30, 120)

    bindable(C, "ThirdPerson", "third", "F8")
    local W = TPlayer:AddRightGroupbox(tr("world"))
    bindable(W, "Fullbright", "fullbright")
    local hudSetting = setting("HudEnabled")
    toggle(W, "Hud", "hud", not hudSetting or readValueObject(hudSetting) ~= false)

    -- Visuals. As cores agora são determinísticas por nome de modelo.
    local CATS = {
        { id = "EspEnt", key = "e_ent", source = "Entities" },
        { id = "EspPlayer", key = "e_player", source = "Players" },
        { id = "EspPick", key = "e_pick", source = "Pickups" },
        { id = "EspLock", key = "e_lock", source = "Lockers" },
        { id = "EspNode", key = "e_node", source = "Currency" },
        { id = "EspDoor", key = "e_door", source = "Doors" },
        { id = "EspWorld", key = "world", source = "World" },
        { id = "EspHazard", key = "e_hazard", source = "Hazards" },
    }
    local E = TVis:AddLeftGroupbox(tr("targets"))
    bindable(E, "Esp", "esp")
    for _, cat in ipairs(CATS) do
        toggle(E, cat.id, cat.key, true)
    end
    local St = TVis:AddRightGroupbox(tr("style"))
    toggle(St, "Names", "names", true)
    toggle(St, "Dist", "showdist", true)
    toggle(St, "Chams", "chams", true)
    toggle(St, "Boxes", "boxes")
    toggle(St, "Tracers", "tracers")
    toggle(St, "Arrows", "arrows", true)
    slider(St, "MaxDist", "maxdist", 500, 0, 3000)
    slider(St, "TextSize", "textsize", 14, 8, 24)
    slider(St, "Fill", "fill", 0.8, 0, 1, 2)

    -- Settings
    local G = TSet:AddLeftGroupbox(tr("menu"))
    G:AddDropdown("Language", { Text = tr("language"), Values = LANGS, Default = langIndex })
    G:AddLabel(tr("menukey")):AddKeyPicker("MenuKey", { Default = "RightShift", NoUI = true, Text = tr("menukey") })
    Library.ToggleKeybind = Options.MenuKey
    toggle(G, "KeyList", "keylist")
    toggle(G, "Watermark", "watermark", true)
    toggle(G, "AntiAFK", "antiafk", true)

    local N = TMain:AddRightGroupbox(tr("notifybox"))
    toggle(N, "Notify", "notify", true)
    toggle(N, "NotifyGone", "notifygone", true)

    local miscEntityBox = TMisc:AddLeftGroupbox(tr("counter"))
    toggle(miscEntityBox, "AntiStalker", "evade", false, { Text = "Anti-Stalker" })
    toggle(miscEntityBox, "AntiGlimpse", "evade", false, { Text = "Anti-Glimpse" })
    toggle(miscEntityBox, "AntiSlicer", "evade", false, { Text = "Anti-Slicer" })
    toggle(miscEntityBox, "AntiCorrupter", "evade", false, { Text = "Anti-Corrupter" })

    bindable(miscEntityBox, "AntiPushArea", "antipush", "F7")
    bindable(miscEntityBox, "AntiPlayerPush", "antiplayerpush", "F6")
    local miscUtilityBox = TMisc:AddLeftGroupbox(tr("utils"))
    toggle(miscUtilityBox, "Freecam", "camera", false, { Text = tr("freecam") })
    toggle(miscUtilityBox, "FloatingPress", "watermark", UIS.TouchEnabled, { Text = tr("floating") })
    miscUtilityBox:AddButton(tr("drop"), function()
        if dropInventory then task.spawn(dropInventory) end
    end)

    local function resetCharacter()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        hum.Health = 0
        hum:ChangeState(Enum.HumanoidStateType.Dead)
    end
    local miscActionBox = TMisc:AddRightGroupbox(tr("actions"))
    miscActionBox:AddButton({ Text = tr("respawn"), DoubleClick = true, Func = resetCharacter })
    miscActionBox:AddButton(tr("debris"), function()
        if debrisPickup then task.spawn(debrisPickup) end
    end)
    miscActionBox:AddButton(tr("amp"), function()
        if pressAmplifierEscape then task.spawn(pressAmplifierEscape) end
    end)

    local function cleanName(name) return (tostring(name or ""):gsub("[^%w_%- ]", "")) end

    -- Sons discretos para cliques e notificações.
    local lastUISoundAt = 0
    local function playUISound(assetId, volume, playbackSpeed)
        pcall(function()
            local sound = Instance.new("Sound")
            sound.SoundId = "rbxassetid://" .. tostring(assetId)
            sound.Volume = volume or 0.16
            sound.PlaybackSpeed = playbackSpeed or 1
            sound.RollOffMode = Enum.RollOffMode.InverseTapered
            sound.Parent = SoundService
            SoundService:PlayLocalSound(sound)
            Debris:AddItem(sound, 3)
        end)
    end
    local function playClickSound()
        local now = os.clock()
        if now - lastUISoundAt < 0.055 then return end
        lastUISoundAt = now
        playUISound(6895079853, 0.10, 1.04)
    end
    local function notify(message, duration)
        playUISound(8486683243, 0.14, 1)
        Library:Notify(message, duration)
    end
    local function hookUISounds()
        local hooked = setmetatable({}, { __mode = "k" })
        local function hook(instance)
            if instance:IsA("GuiButton") and not hooked[instance] then
                hooked[instance] = true
                connect(instance.Activated, playClickSound)
            end
        end
        for _, instance in ipairs(Library.ScreenGui:GetDescendants()) do hook(instance) end
        connect(Library.ScreenGui.DescendantAdded, hook)
        for _, item in pairs(Toggles) do
            if item.OnChanged then item:OnChanged(playClickSound) end
        end
        for _, item in pairs(Options) do
            if item.OnChanged then item:OnChanged(playClickSound) end
        end
    end
    hookUISounds()

    local function attempt(label, fn)
        local ok, err = pcall(fn)
        notify(ok and tr("ok", label) or tr("fail", tostring(err)), 3)
    end
    -- temas: destaque, painéis, fundo, bordas, texto
    local PRESETS = {
        { "Phantom", "0055ff", "1c1c1c", "141414", "323232", "ffffff" },
        { "Midnight", "7d55ff", "17151f", "100e16", "2e2a40", "eeeaff" },
        { "Ocean", "00a8e8", "102027", "0a161b", "21404d", "e0f7ff" },
        { "Emerald", "2ecc71", "14201a", "0d1611", "274033", "eafff2" },
        { "Crimson", "e5383b", "1f1415", "150d0e", "40272a", "fff0f0" },
        { "Sunset", "ff7b00", "221912", "17100b", "453123", "fff3e6" },
        { "Sakura", "ff6fae", "231a20", "181115", "45313d", "ffeef6" },
        { "Gold", "e6b325", "1f1c12", "15130c", "403922", "fff8df" },
        { "Mint", "3dffc5", "1a2120", "111716", "30413e", "effffb" },
        { "Dracula", "bd93f9", "282a36", "21222c", "44475a", "f8f8f2" },
        { "Nord", "88c0d0", "3b4252", "2e3440", "4c566a", "eceff4" },
        { "Gruvbox", "fabd2f", "3c3836", "282828", "504945", "ebdbb2" },
        { "Tokyo Night", "7aa2f7", "24283b", "1a1b26", "414868", "c0caf5" },
        { "Catppuccin", "cba6f7", "1e1e2e", "181825", "45475a", "cdd6f4" },
        { "Monokai", "a6e22e", "2d2e27", "22231e", "49483e", "f8f8f2" },
        { "Matrix", "00ff41", "0b120b", "050805", "163016", "c8ffd0" },
        { "Monochrome", "bdbdbd", "1a1a1a", "0f0f0f", "383838", "ffffff" },
        { "Light", "2563eb", "f4f4f5", "e4e4e7", "c4c4cc", "18181b" },
        { "Amethyst", "9966cc", "1e1826", "140f1a", "3b2f4d", "f3eaff" },
        { "Coffee", "c69c6d", "2a211c", "1d1612", "4a3a30", "f5e9dc" },
        { "Arctic", "0ea5e9", "eef6fb", "dbeaf3", "b6cfdd", "0f2533" },
        { "Blood Moon", "ff2e2e", "180b0b", "0d0505", "3d1414", "ffdede", "Pulse", "Embers", "7a0000" },
        { "Rainbow", "ff0000", "18181c", "101013", "34343c", "ffffff", "Rainbow", "Stars", "00ffff" },
        { "Aurora", "34f5c5", "0f1b22", "091218", "1f3b47", "e6fffa", "Aurora", "Stars", "8b5cf6" },
        { "Neon", "ff00e6", "14101c", "0b0812", "35204a", "ffffff", "Gradient", "None", "00f0ff" },
        { "Synthwave", "ff4fd8", "241734", "170d25", "4b2a6b", "ffe6fb", "Gradient", "Stars", "ffb400" },
        { "Winter", "9fd8ff", "16202b", "0e151d", "2b3f52", "f0f9ff", "Pulse", "Snow", "ffffff" },
        { "Storm", "6c8cff", "171b26", "0f121a", "2d3447", "e8edff", "Pulse", "Rain", "c0d0ff" },
        { "Deep Sea", "00d4c8", "08202a", "04141b", "124050", "dcfffb", "Gradient", "Bubbles", "0066ff" },
        { "Inferno", "ff5a00", "1d100a", "120904", "45210f", "fff0e6", "Gradient", "Embers", "ffd000" },
        { "Hacker", "00ff41", "071007", "020502", "0f3314", "c8ffd0", "Pulse", "Matrix", "008f25" },
        { "Galaxy", "a78bfa", "120f24", "0a0816", "2a2352", "ede9fe", "Gradient", "Stars", "38bdf8" },
    }
    local THEME_IDS = { "Accent", "ThMain", "ThBg", "ThOutline", "ThFont" }
    local THEME_FILE = CONFIG.Folder .. "/themes.json"
    local custom = {}
    pcall(function() custom = HttpService:JSONDecode(readOr(THEME_FILE, "{}")) end)
    local themes, themeNames = {}, {}
    local function rebuildThemes()
        table.clear(themes)
        themeNames = {}
        for _, t in ipairs(PRESETS) do
            themes[t[1]] = { t[2], t[3], t[4], t[5], t[6], t[7], t[8], t[9] }
            themeNames[#themeNames + 1] = t[1]
        end
        for name, colors in pairs(custom) do
            if not themes[name] then themeNames[#themeNames + 1] = name end
            themes[name] = colors
        end
    end
    rebuildThemes()

    local Th = TSet:AddLeftGroupbox(tr("theme"))
    Th:AddDropdown("ThemeList", { Text = tr("themelist"), Values = themeNames, Default = "Phantom", Callback = function(name)
        local colors = themes[name]
        if not colors or not Options.ThemeFx then return end
        for i, id in ipairs(THEME_IDS) do Options[id]:SetValueRGB(Color3.fromHex(colors[i])) end
        Options.ThemeAnim:SetValue(colors[6] or "Off")
        Options.ThemeFx:SetValue(colors[7] or "None")
        Options.ThAccent2:SetValueRGB(Color3.fromHex(colors[8] or colors[1]))
    end })
    for i, id in ipairs(THEME_IDS) do
        local key = ({ "accent", "cmain", "cbg", "cout", "cfont" })[i]
        Th:AddLabel(tr(key)):AddColorPicker(id, { Default = Color3.fromHex(PRESETS[1][i + 1]), Title = tr(key) })
    end
    Th:AddLabel(tr("accent2")):AddColorPicker("ThAccent2", { Default = Color3.fromHex("00f0ff"), Title = tr("accent2") })
    Th:AddDropdown("ThemeAnim", { Text = tr("anim"), Values = { "Off", "Rainbow", "Pulse", "Gradient", "Aurora" }, Default = 1, Format = choice })
    Th:AddDropdown("ThemeFx", { Text = tr("fx"), Values = { "None", "Snow", "Stars", "Rain", "Bubbles", "Embers", "Matrix" }, Default = 1, Format = choice })
    slider(Th, "AnimSpeed", "animspeed", 1, 0.2, 3, 1)
    input(Th, "ThemeName", "tname", "")
    local function storeThemes()
        writefile(THEME_FILE, HttpService:JSONEncode(custom))
        rebuildThemes()
        Options.ThemeList:SetValues(themeNames)
    end
    Th:AddButton(tr("tsave"), function()
        attempt(tr("tsave"), function()
            local name = cleanName(val("ThemeName"))
            assert(name ~= "", tr("tname"))
            for _, t in ipairs(PRESETS) do assert(t[1] ~= name, name) end
            local colors = {}
            for i, id in ipairs(THEME_IDS) do colors[i] = Options[id].Value:ToHex() end
            colors[6], colors[7], colors[8] = val("ThemeAnim"), val("ThemeFx"), Options.ThAccent2.Value:ToHex()
            custom[name] = colors
            storeThemes()
            Options.ThemeList.Value = name
            Options.ThemeList:Display()
        end)
    end):AddButton(tr("tdel"), function()
        attempt(tr("tdel"), function()
            local name = val("ThemeList")
            assert(custom[name], tr("tname"))
            custom[name] = nil
            storeThemes()
            Options.ThemeList:SetValue("Phantom")
            Options.ThemeList:Display()
        end)
    end)

    --// ===================== CONFIGS =====================
    local IGNORE = { ThemeList = true, ThemeName = true, Language = true, CfgName = true, CfgList = true, CfgImport = true, AutoSave = true }
    local defaults

    local function snapshot()
        local data = {}
        for id, t in pairs(Toggles) do
            if not IGNORE[id] then data[id] = { "T", t.Value } end
        end
        for id, o in pairs(Options) do
            if not IGNORE[id] then
                if o.Type == "ColorPicker" then data[id] = { "C", o.Value:ToHex() }
                elseif o.Type == "KeyPicker" then data[id] = { "K", o.Value, o.Mode }
                else data[id] = { "O", o.Value } end
            end
        end
        return data
    end
    local function apply(data)
        -- opções primeiro, toggles depois
        for pass = 1, 2 do
            for id, e in pairs(data) do
                local isToggle = e[1] == "T"
                if (pass == 2) == isToggle and not IGNORE[id] then
                    pcall(function()
                        if isToggle then Toggles[id]:SetValue(e[2])
                        elseif e[1] == "C" then Options[id]:SetValueRGB(Color3.fromHex(e[2]))
                        elseif e[1] == "K" then Options[id]:SetValue({ e[2], e[3] })
                        else Options[id]:SetValue(e[2]) end
                        if Options[id] and Options[id].Type == "Dropdown" then Options[id]:Display() end
                    end)
                end
            end
        end
        rescan()
    end
    local function listConfigs()
        local out = {}
        if HAS_FILES then
            for _, path in ipairs(listfiles(CFG_DIR)) do
                local name = path:match("([^/\\]+)%.json$")
                if name then out[#out + 1] = name end
            end
        end
        table.sort(out)
        return out
    end
    local function cfgPath(name) return CFG_DIR .. "/" .. name .. ".json" end
    local function selected()
        local name = val("CfgList")
        assert(name, tr("cfglist"))
        return name
    end

    local F = TSet:AddRightGroupbox(tr("configs"))
    input(F, "CfgName", "cfgname", "")
    F:AddDropdown("CfgList", { Text = tr("cfglist"), Values = listConfigs(), AllowNull = true })
    local function refresh() Options.CfgList:SetValues(listConfigs()) end
    F:AddButton(tr("save"), function()
        attempt(tr("save"), function()
            local name = cleanName(val("CfgName"))
            if name == "" then name = selected() end
            writefile(cfgPath(name), HttpService:JSONEncode(snapshot()))
            refresh()
            Options.CfgList:SetValue(name)
            Options.CfgList:Display()
        end)
    end):AddButton(tr("load"), function()
        attempt(tr("load"), function() apply(HttpService:JSONDecode(readfile(cfgPath(selected())))) end)
    end)
    F:AddButton(tr("delete"), function()
        attempt(tr("delete"), function()
            delfile(cfgPath(selected()))
            Options.CfgList:SetValue(nil)
            Options.CfgList:Display()
            refresh()
        end)
    end):AddButton(tr("refresh"), refresh)
    F:AddButton(tr("autoload"), function()
        attempt(tr("autoload"), function() writefile(CONFIG.Folder .. "/autoload.txt", selected()) end)
    end):AddButton(tr("noauto"), function()
        attempt(tr("noauto"), function() writefile(CONFIG.Folder .. "/autoload.txt", "") end)
    end)
    toggle(F, "AutoSave", "autosave", readOr(CONFIG.Folder .. "/autosave.txt", "0") == "1")
    F:AddDivider()
    F:AddButton(tr("export"), function()
        attempt(tr("export"), function() setclipboard(HttpService:JSONEncode(snapshot())) end)
    end)
    input(F, "CfgImport", "importtxt", "")
    F:AddButton(tr("import"), function()
        attempt(tr("import"), function() apply(HttpService:JSONDecode(val("CfgImport"))) end)
    end):AddButton(tr("reset"), function() apply(defaults) end)
    F:AddButton(tr("unload"), function() Library:Unload() end)

    --// ===================== AUTO PLAY / ENTITY STATE =====================
    local threat, moving, lastDoor, evadeSpot = false, false, nil, nil
    local skip = {}
    local arrivedAt, doorRetries = 0, 0
    local lookTarget: any = nil
    local activeTween
    local entitiesFolder = resolve(CONFIG.Entities)
    local notifiedEntities = {
        Fiend = true, Prowler = true, Amplifier = true, Gargoyle = true,
        Kraken = true, Stalker = true, Glimpse = true, Guardian = true,
    }
    local stopAutoPlayNames = { SecurityComputer = true, SensorLaser = true, Cyst = true }
    local activeAutoPlayBlocker: Instance? = nil
    local pathWasActive = false
    local antiSlicerPauseUntil = 0
    local antiSlicerNextPulse = 0
    local ANTI_SLICER_PAUSE_DURATION = 1.0
    local ANTI_SLICER_COOLDOWN = 5.0
    local cameraEffects = nil
    local originalFreecam = nil
    local originalFreecamSpeed = nil
    local freecamLoaded = false
    local antiLookRemote = nil
    local dropBusy = false

    local function stopPathMove()
        if not pathWasActive then return end
        local _, hrp, hum = getChar()
        if hrp and hum then hum:MoveTo(hrp.Position) end
        pathWasActive = false
    end

    local function refreshAutoPlayBlocker()
        activeAutoPlayBlocker = nil
        if not entitiesFolder then return end
        for _, child in ipairs(entitiesFolder:GetChildren()) do
            if stopAutoPlayNames[child.Name] then
                activeAutoPlayBlocker = child
                break
            end
        end
    end
    local function runnerZeroPresent()
        return entitiesFolder ~= nil and entitiesFolder:FindFirstChild("RunnerZero") ~= nil
    end
    function Library.MKDataCore()
        local world = Workspace:FindFirstChild("World")
        return world ~= nil and world:FindFirstChild("DataCorePre") ~= nil
    end
    local function updateAntiSlicerPulse()
        local slicerPresent = entitiesFolder ~= nil and entitiesFolder:FindFirstChild("Slicer") ~= nil
        if not on("AntiSlicer") or not slicerPresent then
            antiSlicerPauseUntil = 0
            antiSlicerNextPulse = 0
            return
        end
        local now = os.clock()
        if now >= antiSlicerNextPulse and now >= antiSlicerPauseUntil then
            antiSlicerPauseUntil = now + ANTI_SLICER_PAUSE_DURATION
            antiSlicerNextPulse = now + ANTI_SLICER_COOLDOWN
            if activeTween then pcall(function() activeTween:Cancel() end) end
            stopPathMove()
            moving = false
            lookTarget = nil
        end
    end
    local function antiSlicerIsPaused()
        return on("AntiSlicer") and os.clock() < antiSlicerPauseUntil
    end
    local collectingNode = false
    local function canRun()
        if collectingNode and runnerZeroPresent() then return false end
        return on("AutoTP") and not Library.MKDataCore() and not threat and activeAutoPlayBlocker == nil and not antiSlicerIsPaused()
    end

    -- Anti-Corrupter: remove localmente os MiniCorrupter de Workspace.Minigames.
    local antiCorrupterConnection = nil
    local antiCorrupterBusy = false
    local function removeMiniCorrupter(object)
        if not on("AntiCorrupter") or not object or object.Name ~= "MiniCorrupter" then return end
        if object:IsA("Model") then
            pcall(function() object:Destroy() end)
        end
    end
    local function setAntiCorrupter(enabled)
        if not enabled then
            if antiCorrupterConnection then antiCorrupterConnection:Disconnect(); antiCorrupterConnection = nil end
            return
        end
        if antiCorrupterBusy or antiCorrupterConnection then return end
        antiCorrupterBusy = true
        task.spawn(function()
            local folder = Workspace:FindFirstChild("Minigames") or Workspace:WaitForChild("Minigames", 5)
            if not on("AntiCorrupter") then antiCorrupterBusy = false; return end
            if not folder then
                antiCorrupterBusy = false
                notify("Anti-Corrupter: " .. tr("notfound", "Workspace.Minigames"), 5)
                if Toggles.AntiCorrupter then Toggles.AntiCorrupter:SetValue(false) end
                return
            end
            for _, object in ipairs(folder:GetDescendants()) do removeMiniCorrupter(object) end
            antiCorrupterConnection = folder.DescendantAdded:Connect(function(object)
                if object.Name == "MiniCorrupter" then task.defer(removeMiniCorrupter, object) end
            end)
            antiCorrupterBusy = false
            notify(tr("corron"), 3)
        end)
    end
    Toggles.AntiCorrupter:OnChanged(function() setAntiCorrupter(on("AntiCorrupter")) end)

    local function getCharacterEvent()
        local events = ReplicatedStorage:FindFirstChild("Events")
        local remote = events and events:FindFirstChild("CharacterEvent")
        if not remote then remote = ReplicatedStorage:FindFirstChild("CharacterEvent", true) end
        if remote and remote:IsA("RemoteEvent") then return remote end
        return nil
    end
    pressAmplifierEscape = function()
        local remote = getCharacterEvent()
        if not remote then notify(tr("notfound", "CharacterEvent"), 5); return end
        local ok, err = pcall(function() remote:FireServer("AmplifierTranceEscape") end)
        notify(ok and tr("ampsent") or tr("fail", tostring(err)), 4)
    end

    -- Auto Play sempre habilita o Auto Interact junto.
    Toggles.AutoTP:OnChanged(function()
        if on("AutoTP") and not on("Aura") then
            Toggles.Aura:SetValue(true)
        end
    end)

    -- Anti-Stalker / Anti-Glimpse / Anti-Slicer: cada entidade tem seu próprio toggle.
    local antiLookToggleByEntity = {
        Stalker = "AntiStalker",
        Glimpse = "AntiGlimpse",
        Slicer = "AntiSlicer",
    }
    local function getAntiLookRemote()
        if antiLookRemote and antiLookRemote.Parent then return antiLookRemote end
        local candidate = ReplicatedStorage:FindFirstChild("CharacterEvent", true)
        if candidate and candidate:IsA("RemoteEvent") then
            antiLookRemote = candidate
        else
            antiLookRemote = nil
        end
        return antiLookRemote
    end
    local function forceLookStatus(entity)
        local toggleId = antiLookToggleByEntity[entity.Name]
        if entity.Name == "Stalker" or not toggleId or not on(toggleId) or not entity.Parent then return end
        local remote = getAntiLookRemote()
        if not remote then return end
        local ok, err = pcall(function()
            remote:FireServer("GlimpseLookedAtStatusChange", entity, true)
        end)
        if not ok then warn("[Merukimon] Anti-look " .. entity.Name .. ": " .. tostring(err)) end
    end
    if entitiesFolder then
        connect(entitiesFolder.ChildAdded, function(entity)
            task.delay(0.1, function()
                if alive and entity.Parent then forceLookStatus(entity) end
            end)
        end)
    end
    loop(1, function()
        if not entitiesFolder then return end
        for _, entity in ipairs(entitiesFolder:GetChildren()) do
            forceLookStatus(entity)
        end
    end)

    -- Anti-Stalker alterna o "olhando": 3s ativado, 3s desativado.
    local STALKER_DELAY = 3
    local stalkerLooking, stalkerNext = false, 0
    local function sendStalker(looking)
        local remote = getAntiLookRemote()
        if not remote or not entitiesFolder then return end
        for _, entity in ipairs(entitiesFolder:GetChildren()) do
            if entity.Name == "Stalker" then
                pcall(function() remote:FireServer("GlimpseLookedAtStatusChange", entity, looking) end)
            end
        end
    end
    loop(0.1, function()
        local present = entitiesFolder ~= nil and entitiesFolder:FindFirstChild("Stalker") ~= nil
        if not on("AntiStalker") or not present then
            if stalkerLooking then sendStalker(false) end
            stalkerLooking, stalkerNext = false, 0
        elseif os.clock() >= stalkerNext then
            stalkerLooking = not stalkerLooking
            stalkerNext = os.clock() + STALKER_DELAY
            sendStalker(stalkerLooking)
        end
    end)

    -- Freecam nativa da experiência.
    local function loadFreecamModule()
        if freecamLoaded and cameraEffects then return true end
        local ok, result = pcall(function()
            local ReplicatedFirst = game:GetService("ReplicatedFirst")
            local clientHandler = ReplicatedFirst:WaitForChild("ClientHandler", 10)
            assert(clientHandler, tr("notfound", "ClientHandler"))
            local clientModule = clientHandler:WaitForChild("Client", 10)
            assert(clientModule, tr("notfound", "Client Module"))
            local requireOK, client = pcall(require, clientModule)
            assert(requireOK, tostring(client))
            assert(client and client.CameraEffects, tr("notfound", "CameraEffects"))
            return client.CameraEffects
        end)
        if not ok then
            warn("[Merukimon] Freecam: " .. tostring(result))
            return false
        end
        cameraEffects = result
        originalFreecam = cameraEffects.freeCam
        originalFreecamSpeed = cameraEffects.freeCamSpeed
        freecamLoaded = true
        return true
    end
    local function setFreecam(enabled)
        if enabled then
            if not loadFreecamModule() then
                if Toggles.Freecam then Toggles.Freecam:SetValue(false) end
                notify(tr("freefail"), 5)
                return
            end
            pcall(function()
                cameraEffects.freeCamSpeed = 6
                cameraEffects.freeCam = true
            end)
            notify(tr("freeon"), 2)
        elseif cameraEffects then
            pcall(function() cameraEffects.freeCam = false end)
        end
    end
    Toggles.Freecam:OnChanged(function()
        setFreecam(on("Freecam"))
    end)

    -- Drop Inventory (Press): executa uma vez ao pressionar o botão.
    local function waitUntil(callback, timeout)
        local deadline = os.clock() + timeout
        repeat
            local ok, result = pcall(callback)
            if ok and result then return true end
            if not alive then return false end
            RunService.Heartbeat:Wait()
        until os.clock() >= deadline
        local ok, result = pcall(callback)
        return ok and result == true
    end
    dropInventory = function()
        if dropBusy then return end
        dropBusy = true
        local dropped, failed, total = 0, 0, 0
        local originalCrouch = false
        local crouchValue, zeroGValue
        local client
        local function main()
            local ReplicatedFirst = game:GetService("ReplicatedFirst")
            local ClientHandler = ReplicatedFirst:WaitForChild("ClientHandler", 10)
            assert(ClientHandler, tr("notfound", "ClientHandler"))
            local ClientModule = ClientHandler:WaitForChild("Client", 10)
            assert(ClientModule, tr("notfound", "Client Module"))
            local requireOK, result = pcall(require, ClientModule)
            assert(requireOK, tr("fail", tostring(result)))
            client = result
            assert(type(client.DropItem) == "function", tr("notfound", "DropItem"))

            local character = LP.Character or LP.CharacterAdded:Wait()
            local inventory = LP:WaitForChild("Inventory", 10)
            assert(inventory, tr("notfound", "Inventory"))
            local stats = character:WaitForChild("CharacterStats", 10)
            assert(stats, tr("notfound", "CharacterStats"))
            local equippedItem = stats:WaitForChild("EquippedItem", 10)
            crouchValue = stats:WaitForChild("Crouching", 10)
            zeroGValue = stats:WaitForChild("InZeroG", 10)
            assert(equippedItem and crouchValue and zeroGValue, tr("notfound", "CharacterStats"))

            local remote = ReplicatedStorage:FindFirstChild("CharacterEvent", true)
            assert(remote and remote:IsA("RemoteEvent"), tr("notfound", "CharacterEvent"))
            local initialized = waitUntil(function()
                return client.character == character
                    and client.inventory == inventory
                    and client.equippedItem == equippedItem
            end, 15)
            assert(initialized, tr("notfound", "Client"))

            originalCrouch = readValueObject(crouchValue) == true
            local inZeroG = readValueObject(zeroGValue) == true
            if not inZeroG and not originalCrouch then
                assert(type(client.Crouch) == "function", tr("notfound", "Crouch"))
                client.Crouch()
                local crouched = waitUntil(function()
                    return readValueObject(crouchValue) == true or readValueObject(zeroGValue) == true
                end, 1.5)
                assert(crouched, tr("nocrouch"))
            end

            local items = inventory:GetChildren()
            total = #items
            if total == 0 then
                notify(tr("invempty"), 3)
                return
            end
            notify(tr("dropstart", total), 3)

            for index, item in ipairs(items) do
                if not alive then break end
                if item.Parent ~= inventory then continue end
                if readValueObject(equippedItem) ~= item then
                    remote:FireServer("EquipItem", item)
                    local equipped = waitUntil(function()
                        return readValueObject(equippedItem) == item or item.Parent ~= inventory
                    end, 2)
                    if not equipped or readValueObject(equippedItem) ~= item then
                        failed += 1
                        warn("[Merukimon] Drop Inventory: falha ao equipar " .. item.Name)
                        continue
                    end
                end
                local dropOK, dropError = pcall(function() client.DropItem() end)
                if not dropOK then
                    failed += 1
                    warn("[Merukimon] Drop Inventory: " .. tostring(dropError))
                    continue
                end
                if waitUntil(function() return item.Parent ~= inventory end, 2) then
                    dropped += 1
                else
                    failed += 1
                    warn("[Merukimon] Drop Inventory: descarte não confirmado " .. item.Name)
                end
            end
        end
        local ok, err = xpcall(main, debug.traceback)
        if not originalCrouch and crouchValue and zeroGValue
            and readValueObject(zeroGValue) ~= true and readValueObject(crouchValue) == true
            and client and type(client.Crouch) == "function" then
            pcall(function() client.Crouch() end)
        end
        dropBusy = false
        if not ok then
            notify(tr("fail", tostring(err)), 6)
        else
            notify(tr("dropdone", total, dropped, failed), 6)
        end
    end

    -- Debris Pickup (Press): reposiciona os debris conhecidos na frente do jogador.
    debrisPickup = function()
        local pickupFolder = Workspace:FindFirstChild("Pickups")
        local character = LP.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not pickupFolder or not root then
            notify(tr("notfound", "Pickups / Character"), 5)
            return
        end

        local pickupNames = { "Omniphage Chunk", "Railing", "Grate Fragment" }
        local moved, missing, failed = 0, 0, 0
        local count = #pickupNames
        for index, name in ipairs(pickupNames) do
            local object = pickupFolder:FindFirstChild(name)
            if not object then
                missing += 1
                warn("[Merukimon] Debris Pickup: não encontrado: " .. name)
                continue
            end
            if not object:IsA("Model") and not object:IsA("BasePart") then
                failed += 1
                warn("[Merukimon] Debris Pickup: tipo incompatível: " .. name)
                continue
            end

            local horizontalOffset = (index - (count + 1) / 2) * 3
            local targetPosition = (root.CFrame * CFrame.new(horizontalOffset, 1.5, -6)).Position
            local ok, err = pcall(function()
                if object:IsA("Model") then
                    local originalPivot = object:GetPivot()
                    object:PivotTo(CFrame.new(targetPosition) * originalPivot.Rotation)
                else
                    local rotation = object.CFrame.Rotation
                    object.CFrame = CFrame.new(targetPosition) * rotation
                end
            end)
            if ok then
                moved += 1
            else
                failed += 1
                warn("[Merukimon] Debris Pickup: " .. name .. " - " .. tostring(err))
            end
        end
        notify(tr("debrisdone", moved, missing, failed), 5)
    end

    if entitiesFolder then
        refreshAutoPlayBlocker()
        connect(entitiesFolder.ChildAdded, function(child)
            if stopAutoPlayNames[child.Name] then
                activeAutoPlayBlocker = child
                if activeTween then pcall(function() activeTween:Cancel() end) end
                stopPathMove()
                moving, lastDoor, lookTarget = false, nil, nil
            end
            if notifiedEntities[child.Name] and on("Notify") then
                notify(tr("appeared", child.Name), 5)
            end
        end)
        connect(entitiesFolder.ChildRemoved, function(child)
            if activeAutoPlayBlocker == child then
                activeAutoPlayBlocker = nil
                task.defer(refreshAutoPlayBlocker)
                lastDoor = nil
            end
            if notifiedEntities[child.Name] and on("NotifyGone") then
                notify(tr("gone", child.Name), 5)
            end
        end)
    end
    local function setStatus(key, ...) status:SetText(tr("status", tr(key, ...))) end
    local function still(hrp)
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end
    -- Desvio de entidades no modo Tween: ignora paredes e passa por baixo/cima do mapa.
    local tweenAvoidNames = {
        Glimpse = true, Amplifier = true, Guardian = true, Stalker = true,
        Fiend = true, Prowler = true, RunnerZero = true, CorrupterEgg = true,
    }
    local threatCache, threatCacheAt = {}, 0
    local dodgeCooldown = 0
    local function tweenMode() return val("Method") == "Tween" end

    local function getThreats()
        if os.clock() - threatCacheAt < 0.1 then return threatCache end
        threatCacheAt = os.clock()
        local list, radius = {}, val("AvoidRadius")
        local names = table.clone(tweenAvoidNames)
        for n in string.gmatch(val("EvadeNames"), "[^,]+") do names[n:match("^%s*(.-)%s*$")] = true end
        local function add(object)
            if not names[object.Name] or not isObject(object) then return end
            local cf, size = boundsOf(object)
            -- limita o tamanho: caixas gigantes deixariam tudo "perigoso"
            list[#list + 1] = { p = cf.Position, r = radius + math.min(math.max(size.X, size.Z) / 2, 6) }
        end
        if entitiesFolder then
            for _, child in ipairs(entitiesFolder:GetChildren()) do add(child) end
        end
        local egg = Workspace:FindFirstChild("CorrupterEgg")
        if egg then add(egg) end
        local hazards = Workspace:FindFirstChild("Hazards")
        for _, child in ipairs(hazards and hazards:GetChildren() or {}) do
            if child.Name == "GasLine" then
                local parts = child:GetDescendants()
                table.insert(parts, child)
                for _, part in ipairs(parts) do
                    if part:IsA("BasePart") then
                        -- pontos ao longo da linha, em vez de um círculo enorme
                        local alongX = part.Size.X >= part.Size.Z
                        local length = alongX and part.Size.X or part.Size.Z
                        local axis = alongX and part.CFrame.RightVector or part.CFrame.LookVector
                        local steps = math.max(1, math.ceil(length / 5))
                        for i = 0, steps do
                            list[#list + 1] = { p = part.Position + axis * (length * (i / steps - 0.5)), r = 6 }
                        end
                    end
                end
            end
        end
        -- o terceiro item de Workspace.Hazards também é evitado
        local third = hazards and hazards:GetChildren()[3]
        if third and third.Name ~= "GasLine" then
            local parts = third:GetDescendants()
            table.insert(parts, third)
            for _, part in ipairs(parts) do
                if part:IsA("BasePart") then
                    local alongX = part.Size.X >= part.Size.Z
                    local length = alongX and part.Size.X or part.Size.Z
                    local width = alongX and part.Size.Z or part.Size.X
                    local axis = alongX and part.CFrame.RightVector or part.CFrame.LookVector
                    local r = math.min(width / 2, 8) + 4
                    local steps = math.max(1, math.ceil(length / 5))
                    for i = 0, steps do
                        list[#list + 1] = { p = part.Position + axis * (length * (i / steps - 0.5)), r = r }
                    end
                end
            end
        end
        threatCache = list
        return list
    end

    -- menor folga (distância - raio) entre o trecho a-b e as ameaças; negativo = perigo
    local function clearance(a, b)
        local best, nearest = math.huge, nil
        local ab = b - a
        local len2 = ab:Dot(ab)
        for _, t in ipairs(getThreats()) do
            local k = len2 > 0.001 and math.clamp((t.p - a):Dot(ab) / len2, 0, 1) or 0
            local c = (t.p - (a + ab * k)).Magnitude - t.r
            if c < best then best, nearest = c, t end
        end
        return best, nearest
    end

    -- se o objetivo estiver ocupado, escolhe o ponto mais livre bem perto dele
    local function safeGoal(cf)
        local base = cf.Position
        local best, bestC = base, clearance(base, base)
        if bestC >= 0 then return cf end
        for _, dist in ipairs({ 3, 5 }) do
            for i = 0, 7 do
                local angle = i * math.pi / 4
                local p = base + Vector3.new(math.cos(angle) * dist, 0, math.sin(angle) * dist)
                local c = clearance(p, p)
                if c > bestC + 0.5 then best, bestC = p, c end
            end
        end
        return CFrame.new(best) * cf.Rotation
    end

    local function tweenTravel(cf, hrp)
        local started, waitingSince = os.clock(), nil
        local cruiseY = nil
        while canRun() and tweenMode() and hrp.Parent and os.clock() - started < 90 do
            local dt = RunService.Heartbeat:Wait()
            local goalCF = safeGoal(cf)
            local goal, pos = goalCF.Position, hrp.Position
            if (goal - pos).Magnitude <= 0.6 then
                hrp.CFrame = goalCF
                still(hrp)
                return true
            end
            local target = goal
            local rush = 1
            if clearance(pos, goal) < 0 then
                local offset = math.max(math.abs(val("DetourHeight")), val("AvoidRadius") + 8)
                if not cruiseY then
                    if val("DetourHeight") <= 0 then
                        cruiseY = math.max(math.min(pos.Y, goal.Y) - offset, Workspace.FallenPartsDestroyHeight + 20)
                    else
                        cruiseY = math.max(pos.Y, goal.Y) + offset
                    end
                end
                local flat = Vector3.new(goal.X - pos.X, 0, goal.Z - pos.Z).Magnitude
                local here, near = clearance(pos, pos)
                if math.abs(pos.Y - cruiseY) > 1 and flat > 1.5 then
                    target = Vector3.new(pos.X, cruiseY, pos.Z) -- 1) sai do mapa
                    if here < 0 and near then
                        local away = (pos - near.p) * Vector3.new(1, 0, 1)
                        if away.Magnitude > 0.1 then target += away.Unit * near.r end
                    end
                elseif flat > 1.5 then
                    target = Vector3.new(goal.X, cruiseY, goal.Z) -- 2) atravessa longe delas
                else
                    -- 3) embaixo do objetivo: espera no máximo 3s se tiver entidade em cima
                    if clearance(goal, goal) < 0 then
                        waitingSince = waitingSince or os.clock()
                        if os.clock() - waitingSince < 3 then target = pos end
                    end
                end
                if here < 0 then rush = 3 end
            end
            local delta = target - pos
            if delta.Magnitude > 0.05 then
                local step = math.min(delta.Magnitude, val("TweenSpeed") * rush * math.min(dt, 0.1))
                hrp.CFrame = CFrame.new(pos + delta.Unit * step) * goalCF.Rotation
            end
            still(hrp)
        end
        return false
    end

    -- parado num objetivo e uma entidade chegou: sai de perto e depois volta
    local function dodge(returnCF)
        local _, hrp = getChar()
        if not hrp or not tweenMode() or not on("Evade") or os.clock() < dodgeCooldown then return end
        if clearance(hrp.Position, hrp.Position) >= 0 then return end
        local offset = math.max(math.abs(val("DetourHeight")), val("AvoidRadius") + 8)
        if val("DetourHeight") <= 0 then offset = -offset end
        local hide = returnCF.Position + Vector3.new(0, offset, 0)
        local started = os.clock()
        moving = true
        while canRun() and hrp.Parent and os.clock() - started < 5 do
            local dt = RunService.Heartbeat:Wait()
            local delta = hide - hrp.Position
            if delta.Magnitude > 0.5 then
                local step = math.min(delta.Magnitude, val("TweenSpeed") * 3 * math.min(dt, 0.1))
                hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * step) * returnCF.Rotation
            elseif clearance(returnCF.Position, returnCF.Position) >= 0 then
                break
            end
            still(hrp)
        end
        dodgeCooldown = os.clock() + 6
        if canRun() and hrp.Parent then tweenTravel(returnCF, hrp) end
        moving = true
    end

    -- Leva o HumanoidRootPart ao objetivo; Tween usa Pathfinding + desvios dinâmicos.
    local function travel(cf, doorArrival)
        local _, hrp = getChar()
        if not hrp or not canRun() then return false end
        moving = true
        local success = false
        if val("Method") == "Tween" then
            success = tweenTravel(cf, hrp)
        else
            local t0 = os.clock()
            repeat
                hrp.CFrame = cf
                still(hrp)
                RunService.Heartbeat:Wait()
            until os.clock() - t0 > 0.3 or not canRun() or not hrp.Parent
            success = canRun()
        end
        moving = false
        return success
    end

    local function halfExtent(cf, size, dir)
        return math.abs(dir:Dot(cf.RightVector)) * size.X / 2 + math.abs(dir:Dot(cf.UpVector)) * size.Y / 2 + math.abs(dir:Dot(cf.LookVector)) * size.Z / 2
    end
    local function doorCF(model)
        local cf, size = boundsOf(model)
        local pivot = model:GetPivot()
        local center, up = cf.Position, Vector3.new(0, val("HeightOff"), 0)
        local dirs = { Front = pivot.LookVector, Back = -pivot.LookVector, Right = pivot.RightVector, Left = -pivot.RightVector }
        local dir = dirs[val("Side")]
        if not dir then return CFrame.new(center + up) * (pivot - pivot.Position) end
        local pos = center + dir * (halfExtent(cf, size, dir) + val("Gap")) + up
        return CFrame.lookAt(pos, Vector3.new(center.X, pos.Y, center.Z))
    end

    local function interactLoop(target, timeout, done)
        local t0, hadPrompt = os.clock(), false
        while canRun() and target.Parent and os.clock() - t0 < timeout do
            local _, root = getChar()
            if root then dodge(root.CFrame) end
            local ps, cds = interactables(target)
            local active = 0
            for _, p in ipairs(ps) do if p.Enabled then active += 1 end end
            hadPrompt = hadPrompt or active > 0
            if done and done(hadPrompt, active) then break end
            pulse(ps, cds)
            task.wait(0.22)
        end
    end

    -- um objeto "sumiu" se saiu do Workspace ou não tem mais parte visível nem prompt ativo
    local function nodeExists(node)
        if not node:IsDescendantOf(Workspace) then return false end
        local list = node:GetDescendants()
        table.insert(list, node)
        for _, d in ipairs(list) do
            if d:IsA("BasePart") and d.Transparency < 1 then return true end
            if d:IsA("ProximityPrompt") and d.Enabled then return true end
        end
        return false
    end
    local function touch(target, hrp)
        if not firetouchinterest then return end
        local list = target:GetDescendants()
        table.insert(list, target)
        for _, d in ipairs(list) do
            if d:IsA("BasePart") and d:FindFirstChildWhichIsA("TouchTransmitter") then
                pcall(firetouchinterest, hrp, d, 0)
                pcall(firetouchinterest, hrp, d, 1)
            end
        end
    end
    -- fica no alvo; se não sumir depois de um tempo, passa a girar em volta dele
    local function work(target, goal, timeout, done)
        local t0, nextUse, had = os.clock(), 0, false
        moving = true
        while canRun() and target.Parent and os.clock() - t0 < timeout do
            local _, hrp = getChar()
            if not hrp then break end
            dodge(goal)
            local elapsed = os.clock() - t0
            local orbiting = elapsed - val("OrbitDelay")
            if orbiting < 0 then
                hrp.CFrame = goal
            else
                local center = boundsOf(target).Position
                local angle = orbiting * val("OrbitSpeed")
                -- o raio varia para também passar por dentro do objeto
                local r = val("OrbitRadius") * (0.2 + 0.8 * math.abs(math.cos(angle * 0.37)))
                local pos = center + Vector3.new(math.cos(angle) * r, val("NodeY"), math.sin(angle) * r)
                hrp.CFrame = CFrame.lookAt(pos, Vector3.new(center.X, pos.Y, center.Z))
            end
            still(hrp)
            if os.clock() >= nextUse then
                nextUse = os.clock() + val("AuraDelay")
                local ps, cds = interactables(target)
                local active = 0
                for _, p in ipairs(ps) do if p.Enabled then active += 1 end end
                had = had or active > 0
                if done(had, active) then break end
                touch(target, hrp)
                pulse(ps, cds)
            end
            RunService.Heartbeat:Wait()
        end
        moving = false
    end

    -- retorna false se a keycard não foi pega (tenta de novo)
    local function solveKeycard(door)
        local reader = door:FindFirstChild(FIXED.KeycardReader, true)
        if not reader then return true end
        local folder = resolve(CONFIG.Pickups)
        local card = folder and folder:FindFirstChild(FIXED.Keycard, true)
        if card and isObject(card) and nodeExists(card) then
            local cf = boundsOf(card)
            local char, hrp = getChar()
            local head = char and char:FindFirstChild("Head")
            if not hrp or not head then return false end
            -- alinha a cabeça com a keycard
            local goal = cf * hrp.CFrame:ToObjectSpace(head.CFrame):Inverse()
            lookTarget = card
            if not travel(goal) then return false end
            local got = false
            work(card, goal, val("CardWait"), function(had, active)
                got = not inPickups(card) or not nodeExists(card) or (had and active == 0)
                return got
            end)
            if not got and card.Parent and nodeExists(card) then return false end
        end
        if not canRun() then return false end
        if not reader.Parent then return true end
        lookTarget = reader
        local cf, size = boundsOf(reader)
        local _, hrp = getChar()
        if not hrp then return false end
        local away = (hrp.Position - cf.Position) * Vector3.new(1, 0, 1)
        away = away.Magnitude > 0.1 and away.Unit or Vector3.xAxis
        local pos = cf.Position + away * (halfExtent(cf, size, away) + 3.5) + Vector3.new(0, math.max(1.5, val("StandY")), 0)
        if travel(CFrame.lookAt(pos, Vector3.new(cf.Position.X, pos.Y, cf.Position.Z))) then
            interactLoop(reader, val("ReaderTime"), function(had, active) return had and active == 0 end)
        end
        return true
    end

    local function nearestNode()
        local _, hrp = getChar()
        if not hrp then return nil end
        local best, bestD
        for o in pairs(tracked) do
            if isCurrencyName(o.Name) and nodeExists(o) and (skip[o] or 0) < os.clock() then
                local d = (o:GetPivot().Position - hrp.Position).Magnitude
                if (val("NodeDist") == 0 or d <= val("NodeDist")) and (not bestD or d < bestD) then best, bestD = o, d end
            end
        end
        return best
    end
    local function collect(node)
        local goal = CFrame.new(boundsOf(node).Position + Vector3.new(0, val("NodeY"), 0))
        lookTarget = node
        collectingNode = true
        if not travel(goal) then lookTarget, collectingNode = nil, false; return end
        work(node, goal, val("NodeWait"), function()
            return not on("Currency") or not nodeExists(node)
        end)
        collectingNode = false
        if canRun() and not runnerZeroPresent() and nodeExists(node) then skip[node] = os.clock() + 20 end
        if lookTarget == node then lookTarget = nil end
    end

    -- Recalcula frequentemente o primeiro waypoint; MoveTo respeita as colisões do mapa.
    local nextPathAt = 0
    local function pathStepToDoor(door)
        if os.clock() < nextPathAt then return end
        nextPathAt = os.clock() + 0.55
        local _, hrp, hum = getChar()
        if not (hrp and hum and door and door.Parent) then return end
        local path = game:GetService("PathfindingService"):CreatePath({
            AgentRadius = 2,
            AgentHeight = 5,
            AgentCanJump = true,
            WaypointSpacing = 4,
        })
        local ok = pcall(function() path:ComputeAsync(hrp.Position, doorCF(door).Position) end)
        if not ok or path.Status ~= Enum.PathStatus.Success then return end
        local waypoints = path:GetWaypoints()
        local waypoint = waypoints[math.min(2, #waypoints)] or waypoints[1]
        if waypoint and (waypoint.Position - hrp.Position).Magnitude > 2.5 then
            if waypoint.Action == Enum.PathWaypointAction.Jump then hum.Jump = true end
            hum:MoveTo(waypoint.Position)
        end
    end

    loop(0.15, function()
        refreshAutoPlayBlocker()
        updateAntiSlicerPulse()
        moving, lookTarget = false, nil
        if antiSlicerIsPaused() then
            if activeTween then pcall(function() activeTween:Cancel() end); activeTween = nil end
            stopPathMove()
            setStatus("paused_slicer")
            return
        end
        if not on("AutoTP") then
            stopPathMove()
            lastDoor = nil
            setStatus("idle")
            return
        end
        if Library.MKDataCore() then
            if activeTween then pcall(function() activeTween:Cancel() end) end
            stopPathMove()
            moving = false
            setStatus("paused_by", "DataCorePre")
            return
        end
        if activeAutoPlayBlocker then
            if activeTween then pcall(function() activeTween:Cancel() end) end
            stopPathMove()
            moving = false
            setStatus("paused_by", activeAutoPlayBlocker.Name)
            return
        end
        if threat then
            stopPathMove()
            setStatus("hide")
            return
        end
        if val("Method") ~= "Tween" and runnerZeroPresent() then
            local pathDoor = findDoor()
            if pathDoor then
                pathWasActive = true
                lookTarget = pathDoor
                setStatus("pathing")
                pathStepToDoor(pathDoor)
            else
                stopPathMove()
                setStatus("waitdoor")
            end
            return
        end
        stopPathMove()
        if on("Currency") and not runnerZeroPresent() then
            local node = nearestNode()
            if node then
                lastDoor = nil
                setStatus("node")
                collect(node)
                return
            end
        end
        local door = findDoor()
        if door and door ~= lastDoor then
            setStatus("door")
            lookTarget = door
            if travel(doorCF(door), true) then
                lastDoor = door
                arrivedAt, doorRetries = os.clock(), 0
                task.wait(0.6)
                if on("KC") and not solveKeycard(door) then lastDoor = nil end
                moving = false
            end
        elseif door and os.clock() - arrivedAt > 3 then
            -- a porta continua lá: interage e tenta pelo outro lado / pelo meio
            doorRetries += 1
            setStatus("door")
            lookTarget = door
            pulse(interactables(door))
            local front = doorCF(door)
            local center = boundsOf(door).Position
            local spots = {
                CFrame.new(center.X, front.Position.Y, center.Z) * front.Rotation,
                CFrame.new(center.X * 2 - front.Position.X, front.Position.Y, center.Z * 2 - front.Position.Z) * front.Rotation,
                front,
            }
            if travel(spots[(doorRetries - 1) % 3 + 1]) then
                pulse(interactables(door))
                if on("KC") then solveKeycard(door) end
            end
            moving = false
            arrivedAt = os.clock()
        else
            local _, root = getChar()
            if root then dodge(root.CFrame); moving = false end
        end
    end)

    local camHeld = false
    local function releaseCamera()
        local cam = Workspace.CurrentCamera
        if camHeld and cam then cam.CameraType = Enum.CameraType.Custom end
        camHeld = false
    end
    RunService:BindToRenderStep("MK_CamLook", Enum.RenderPriority.Camera.Value + 10, function()
        local cam = Workspace.CurrentCamera
        local char, hrp = getChar()
        local head: any = char and char:FindFirstChild("Head")
        if not (cam and head and hrp and on("CamLook") and canRun() and lookTarget and lookTarget.Parent) then
            releaseCamera()
            return
        end
        local goal = boundsOf(lookTarget).Position
        local origin = head.Position
        -- dentro do objeto não há direção: recua um pouco a câmera
        if (goal - origin).Magnitude < 2 then
            origin = goal - hrp.CFrame.LookVector * Vector3.new(2.5, 0, 2.5) + Vector3.new(0, 1.5, 0)
        end
        camHeld = true
        cam.CameraType = Enum.CameraType.Scriptable
        cam.CFrame = CFrame.lookAt(origin, goal)
        cam.Focus = CFrame.new(goal)
    end)

    do -- para o Auto Play no mesmo instante em que o DataCorePre surge
        connect(Workspace.DescendantAdded, function(d)
            if d.Name ~= "DataCorePre" or not on("AutoTP") or not Library.MKDataCore() then return end
            if activeTween then pcall(function() activeTween:Cancel() end) end
            stopPathMove()
            moving, lastDoor, lookTarget = false, nil, nil
            setStatus("paused_by", "DataCorePre")
        end)
    end

    local function findThreat(from)
        local folder = resolve(CONFIG.Entities)
        if not folder then return false end
        local names = {}
        for n in string.gmatch(val("EvadeNames"), "[^,]+") do names[n:match("^%s*(.-)%s*$"):lower()] = true end
        local radius = val("EvadeRange")
        for _, d in ipairs(folder:GetDescendants()) do
            if isObject(d) and names[d.Name:lower()] then
                -- No modo Tween, estas entidades são tratadas pelo planejador de rota.
                -- Não devem acionar o esconderijo global, que congelaria o Auto Play.
                if val("Method") == "Tween" and tweenAvoidNames[d.Name] then
                    continue
                end
                if radius == 0 then return true end
                local root = d:IsA("Model") and (d:FindFirstChild("HumanoidRootPart") or d.PrimaryPart)
                local pos = root and root.Position or d:GetPivot().Position
                if (pos - from).Magnitude <= radius then return true end
            end
        end
        return false
    end
    local PROWLER_HEIGHT = 40
    local nextScan, lastNear, anchor = 0, 0, nil
    local hidingFromProwler = false
    connect(RunService.Heartbeat, function()
        local _, hrp = getChar()
        if not hrp then threat = false return end
        local prowler = on("AutoTP") and entitiesFolder ~= nil and entitiesFolder:FindFirstChild("Prowler", true) ~= nil
        if prowler or os.clock() >= nextScan then
            nextScan = os.clock() + 0.05
            -- outras entidades: esconderijo só no teleporte (no Tween o desvio cuida delas)
            local enabled = on("AutoTP") and on("Evade") and val("Method") ~= "Tween"
            local found = prowler or (enabled and findThreat(threat and anchor.Position or hrp.Position))
            if found then
                lastNear = os.clock()
                if not threat or (prowler and not hidingFromProwler) then
                    if not threat then anchor = hrp.CFrame end
                    threat, hidingFromProwler = true, prowler
                    if activeTween then activeTween:Cancel() end
                    local door = findDoor()
                    local base = door and door:GetPivot().Position or hrp.Position
                    evadeSpot = base + Vector3.new(0, prowler and PROWLER_HEIGHT or val("EvadeHeight"), 0)
                end
            elseif threat and (not on("AutoTP") or os.clock() - lastNear > 0.75) then
                threat, hidingFromProwler, lastDoor = false, false, nil
                hrp.CFrame = anchor
                still(hrp)
            end
        end
        -- a fuga é sempre por teleporte, para reagir na hora
        if threat then
            hrp.CFrame = CFrame.new(evadeSpot) * hrp.CFrame.Rotation
            still(hrp)
        end
    end)

    --// ===================== AUTO INTERACT / PROMPTS =====================
    connect(Workspace.DescendantAdded, function(d)
        register(d)
        task.defer(function() if alive and d.Parent then consider(d) end end)
    end)
    connect(Workspace.DescendantRemoving, function(d) tracked[d] = nil end)
    connect(game:GetService("ProximityPromptService").PromptShown, function(p)
        register(p)
        applyPrompt(p)
    end)

    local function restorePrompts()
        for p, o in pairs(prompts) do
            p.HoldDuration, p.MaxActivationDistance, p.RequiresLineOfSight = o[1], o[2], o[3]
        end
    end
    loop(0.3, function()
        for p, o in pairs(prompts) do
            if p:IsDescendantOf(game) then
                applyPrompt(p)
            else
                p.HoldDuration, p.MaxActivationDistance, p.RequiresLineOfSight = o[1], o[2], o[3]
                prompts[p], boost[p], busy[p] = nil, nil, nil
            end
        end
        for c in pairs(clicks) do
            if not c:IsDescendantOf(game) then clicks[c] = nil end
        end
    end)

    local function positionOf(x)
        local par = x.Parent
        if not par then return nil end
        if par:IsA("Attachment") then return par.WorldPosition end
        if par:IsA("PVInstance") then return par:GetPivot().Position end
        local m = par:FindFirstAncestorWhichIsA("PVInstance")
        return m and m:GetPivot().Position
    end
    local function category(x)
        if x:FindFirstAncestor(FIXED.Keycard) or x:FindFirstAncestor(FIXED.KeycardReader)
            or x:FindFirstAncestor(FIXED.ProgressDoor) or x:FindFirstAncestor(FIXED.FallbackDoor) then
            return "AuraKey"
        end
        for currencyName in pairs(CURRENCY_NAMES) do
            if x:FindFirstAncestor(currencyName) then return "AuraPick" end
        end
        return inPickups(x) and "AuraPick" or "AuraElse"
    end
    -- no modo tecla, tira os prompts dos armários para o E não entrar neles
    local removed = {}
    local function restoreLockers()
        for prompt, parent in pairs(removed) do
            if parent:IsDescendantOf(game) then prompt.Parent = parent end
            removed[prompt] = nil
        end
    end
    local function stripLockers()
        if not (on("Aura") and val("InputMode") ~= "Prompt") then restoreLockers() return end
        for _, t in ipairs({ { CONFIG.Lockers, "Locker", "LockerPrompt" }, { CONFIG.Entities, "TendrilLocker", "TendrilPrompt" } }) do
            local folder = resolve(t[1])
            for _, model in ipairs(folder and folder:GetChildren() or {}) do
                if model.Name == t[2] then
                    local holder = model:FindFirstChild("Prompt")
                    local prompt = holder and holder:FindFirstChild(t[3])
                    if prompt then
                        removed[prompt] = holder
                        prompt.Parent = nil
                    end
                end
            end
        end
    end
    local lastUse = {}
    loop(0.05, function()
        stripLockers()
        local _, hrp = getChar()
        if not on("Aura") or not hrp then return end
        local function try(x, fire)
            local pos = positionOf(x)
            if pos and (pos - hrp.Position).Magnitude <= val("AuraRange") and os.clock() - (lastUse[x] or 0) >= val("AuraDelay") and on(category(x)) then
                lastUse[x] = os.clock()
                fire(x, (pos - hrp.Position).Magnitude)
            end
        end
        for p in pairs(prompts) do
            if p.Enabled then try(p, trigger) end
        end
        if fireclickdetector then
            for c in pairs(clicks) do try(c, function(d) fireclickdetector(d) end) end
        end
    end)

    --// ===================== ESP =====================
    local cache = {}
    local espGui = Instance.new("Folder")
    espGui.Name = "MK_ESP"
    espGui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

    local excludedEntityNames = {
        TendrilLocker = true, Tendrill = true, GuardianPropAngry = true,
        SlicerDummy = true, ZeroDummy = true, StalkerEatingModel = true,
        BreakableWall = true, EntityFirePoint = true, SensorLaser = true,
        Behemoth = true, FloatingAcid = true,
    }
    local validDoorEspNames = { CodeDoor = true, ExitDoor = true, HatchDoor = true }

    local function nameColor(name)
        local hash = 0
        for i = 1, #name do hash = (hash * 33 + string.byte(name, i)) % 360 end
        return Color3.fromHSV(hash / 360, 0.78, 1)
    end
    local function valueText(container, childName)
        local v = container and container:FindFirstChild(childName, true)
        local value = readValueObject(v)
        if value == nil then return nil end
        return tostring(value)
    end
    local function currencyAmount(obj)
        local node = obj:FindFirstChild("Node", true)
        local prompt = node and node:FindFirstChild("CurrencyPrompt", true)
        local amount = prompt and prompt:FindFirstChild("Amount", true)
        local value = readValueObject(amount)
        if value == nil then
            amount = obj:FindFirstChild("Amount", true)
            value = readValueObject(amount)
        end
        if value == nil then return nil end
        return tostring(value)
    end
    local function cystPrimary(cyst)
        local body = cyst:FindFirstChild("Body", true)
        local primary = body and body:FindFirstChild("Primary", true)
        if primary and isObject(primary) then return primary end
        return nil
    end
    local function goalLeverIsUnused()
        local world = resolve("World")
        local children = world and world:GetChildren()
        local indexed = children and children[22]
        local stats = indexed and indexed:FindFirstChild("Stats")
        local used = stats and stats:FindFirstChild("Used")
        return tostring(readValueObject(used)) == "Off"
    end
    local function isBiomassName(name)
        return string.lower(tostring(name or "")):sub(1, 7) == "biomass"
    end
    local function addUnique(out, seen, obj)
        if obj and not excludedEntityNames[obj.Name] and not isBiomassName(obj.Name)
            and (isObject(obj) or obj:IsA("Beam")) and not seen[obj] then
            out[#out + 1] = obj
            seen[obj] = true
        end
    end
    local function targetsOf(cat)
        local out, seen = {}, {}
        if cat.source == "Players" then
            for _, other in ipairs(Players:GetPlayers()) do
                if other ~= LP and other.Character then addUnique(out, seen, other.Character) end
            end
        elseif cat.source == "Entities" then
            local folder = resolve(CONFIG.Entities)
            if folder then
                for _, obj in ipairs(folder:GetChildren()) do
                    if not excludedEntityNames[obj.Name] then
                        if obj.Name == "Cyst" then
                            addUnique(out, seen, cystPrimary(obj))
                        else
                            addUnique(out, seen, obj)
                        end
                    end
                end
                local turret = folder:FindFirstChild("ZeroTurret")
                local eye = turret and turret:FindFirstChild("Eye", true)
                local beam = eye and eye:FindFirstChild("Beam", true)
                if beam and beam:IsA("Beam") then addUnique(out, seen, beam) end
            end
        elseif cat.source == "Pickups" then
            local folder = resolve(CONFIG.Pickups)
            if folder then
                for _, obj in ipairs(folder:GetChildren()) do
                    if not isCurrencyName(obj.Name) then addUnique(out, seen, obj) end
                end
            end
        elseif cat.source == "Lockers" then
            local folder = resolve(CONFIG.Lockers)
            if folder then for _, obj in ipairs(folder:GetChildren()) do addUnique(out, seen, obj) end end
        elseif cat.source == "Currency" then
            local folder = resolve(CONFIG.Pickups)
            if folder then
                for _, obj in ipairs(folder:GetDescendants()) do
                    if isCurrencyName(obj.Name) and isObject(obj) then addUnique(out, seen, obj) end
                end
            end
        elseif cat.source == "Doors" then
            local folder = resolve("Doors")
            if folder then
                for _, obj in ipairs(folder:GetDescendants()) do
                    if validDoorEspNames[obj.Name] and isObject(obj) then addUnique(out, seen, obj) end
                end
            end
            for obj in pairs(tracked) do
                if isProgressDoor(obj) and obj.Parent then addUnique(out, seen, obj) end
            end
        elseif cat.source == "World" then
            local folder = resolve("World")
            if folder then
                for _, obj in ipairs(folder:GetChildren()) do
                    if obj.Name == "Lever" then addUnique(out, seen, obj)
                    elseif obj.Name == "GoalLever" and goalLeverIsUnused() then addUnique(out, seen, obj) end
                end
            end
        elseif cat.source == "Hazards" then
            local folder = resolve("Hazards")
            if folder then
                for _, obj in ipairs(folder:GetDescendants()) do
                    if obj.Name == "ExposedWire" and isObject(obj) then addUnique(out, seen, obj) end
                end
            end
        end
        return out
    end
    local function espPosition(obj)
        if obj:IsA("Beam") then
            local a0, a1 = obj.Attachment0, obj.Attachment1
            if a0 and a1 then
                local p0, p1 = a0.WorldPosition, a1.WorldPosition
                return (p0 + p1) / 2, (p1 - p0).Magnitude, p0, p1
            end
            return nil
        elseif obj:IsA("Attachment") then
            return obj.WorldPosition, 0.2
        elseif obj:IsA("Model") then
            local cf, size = obj:GetBoundingBox()
            return cf.Position, size.Y
        elseif obj:IsA("BasePart") then
            return obj.Position, obj.Size.Y
        end
        return nil
    end
    local function espText(obj)
        local owner = obj:IsA("Model") and Players:GetPlayerFromCharacter(obj)
        if owner then return owner.DisplayName end
        local shown = obj.Name
        if obj.Name == "CorrupterEgg" then shown = tr("o_Incubator")
        elseif S["o_" .. obj.Name] then shown = tr("o_" .. obj.Name) end
        if isProgressDoor(obj) then shown = tr("o_Door", tostring(doorNumber(obj))) end
        if isCurrencyName(obj.Name) then
            local amount = currencyAmount(obj)
            if amount then return amount .. "\n" .. tr("o_Currency") end
            return tr("o_Currency")
        end
        if obj.Name == "CodeDoor" then
            local code = valueText(obj, "RequiredCode")
            if code then return tr("o_Code", code) .. "\n" .. tr("o_CodeDoor") end
        end
        return shown
    end
    local function newDrawing(kind)
        if not Drawing then return nil end
        local d = Drawing.new(kind)
        d.Visible = false
        d.Thickness = 1
        return d
    end
    local function createEntry(obj)
        local billboard = Instance.new("BillboardGui")
        billboard.AlwaysOnTop = true
        billboard.Size = UDim2.fromOffset(260, 48)
        billboard.StudsOffsetWorldSpace = Vector3.new(0, 2.5, 0)
        local adornee = obj
        if obj:IsA("Beam") then
            adornee = obj.Attachment0 or obj.Attachment1
        elseif obj:IsA("Model") then
            adornee = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
        end
        billboard.Adornee = adornee
        billboard.Parent = espGui
        local label = Instance.new("TextLabel")
        label.BackgroundTransparency = 1
        label.Size = UDim2.fromScale(1, 1)
        label.Font = Enum.Font.Code
        label.TextStrokeTransparency = 0
        label.TextWrapped = true
        label.TextYAlignment = Enum.TextYAlignment.Center
        label.Parent = billboard
        return {
            bb = billboard,
            label = label,
            box = newDrawing("Square"),
            line = newDrawing("Line"),
            arrow = newDrawing("Triangle"),
            beamLine = obj:IsA("Beam") and newDrawing("Line") or nil,
            isBeam = obj:IsA("Beam"),
        }
    end
    local function destroyEntry(entry)
        entry.bb:Destroy()
        if entry.hl then entry.hl:Destroy() end
        for _, key in ipairs({ "box", "line", "arrow", "beamLine" }) do
            if entry[key] then entry[key]:Remove() end
        end
    end

    -- Atualiza alvos, incluindo Doors, World, Hazards, CurrencyNodes, Cyst e o Beam da Turret.
    loop(0.25, function()
        local cam, seen, list = Workspace.CurrentCamera, {}, {}
        if on("Esp") and cam then
            for _, cat in ipairs(CATS) do
                if on(cat.id) then
                    for _, obj in ipairs(targetsOf(cat)) do
                        local pos, height = espPosition(obj)
                        if pos then
                            local entry = cache[obj] or createEntry(obj)
                            cache[obj], seen[obj] = entry, true
                            entry.cat = cat
                            entry.height = height or 1
                            list[#list + 1] = { e = entry, obj = obj, d = (pos - cam.CFrame.Position).Magnitude }
                        end
                    end
                end
            end
        end
        for obj, entry in pairs(cache) do
            if not seen[obj] then destroyEntry(entry); cache[obj] = nil end
        end
        table.sort(list, function(a, b) return a.d < b.d end)
        local used = 0
        for _, item in ipairs(list) do
            local entry = item.e
            local canHighlight = not entry.isBeam and isObject(item.obj)
            local want = canHighlight and on("Chams") and used < 31 and (val("MaxDist") == 0 or item.d <= val("MaxDist"))
            if want then
                used += 1
                if not entry.hl then
                    entry.hl = Instance.new("Highlight")
                    entry.hl.Adornee, entry.hl.Parent = item.obj, espGui
                    entry.hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                end
                local color = nameColor(item.obj.Name)
                entry.hl.FillColor, entry.hl.OutlineColor, entry.hl.FillTransparency = color, color, val("Fill")
            elseif entry.hl then
                entry.hl:Destroy()
                entry.hl = nil
            end
        end
    end)
    connect(RunService.RenderStepped, function()
        local cam = Workspace.CurrentCamera
        if not cam then return end
        local view = cam.ViewportSize
        for obj, entry in pairs(cache) do
            if obj.Parent then
                local pos, height, beamP0, beamP1 = espPosition(obj)
                if pos then
                    local dist = (pos - cam.CFrame.Position).Magnitude
                    local visible = on("Esp") and (val("MaxDist") == 0 or dist <= val("MaxDist"))
                    local color = nameColor(obj.Name)
                    local screen, onScreen = cam:WorldToViewportPoint(pos)
                    local text = on("Names") and espText(obj) or ""
                    if on("Dist") then text ..= string.format(" [%dm]", math.floor(dist)) end
                    entry.bb.Enabled = visible
                    entry.label.Text, entry.label.TextColor3, entry.label.TextSize = text, color, val("TextSize")
                    if entry.isBeam then
                        local attachment = obj.Attachment0 or obj.Attachment1
                        if attachment then
                            entry.bb.Adornee = attachment
                            entry.bb.StudsOffsetWorldSpace = pos - attachment.WorldPosition + Vector3.new(0, 0.6, 0)
                        end
                        if entry.beamLine and beamP0 and beamP1 then
                            local p0, v0 = cam:WorldToViewportPoint(beamP0)
                            local p1, v1 = cam:WorldToViewportPoint(beamP1)
                            entry.beamLine.Visible = visible and v0 and v1
                            entry.beamLine.From, entry.beamLine.To = Vector2.new(p0.X, p0.Y), Vector2.new(p1.X, p1.Y)
                            entry.beamLine.Color = color
                        end
                    elseif entry.beamLine then
                        entry.beamLine.Visible = false
                    end
                    if entry.box then
                        entry.box.Visible = visible and onScreen and on("Boxes") and not entry.isBeam
                        if entry.box.Visible then
                            local top = cam:WorldToViewportPoint(pos + Vector3.new(0, (height or 1) / 2, 0))
                            local bottom = cam:WorldToViewportPoint(pos - Vector3.new(0, (height or 1) / 2, 0))
                            local h = math.max(math.abs(bottom.Y - top.Y), 4)
                            entry.box.Size = Vector2.new(h * 0.65, h)
                            entry.box.Position = Vector2.new(screen.X - h * 0.325, screen.Y - h / 2)
                            entry.box.Color = color
                        end
                    end
                    if entry.line then
                        entry.line.Visible = visible and onScreen and on("Tracers") and not entry.isBeam
                        entry.line.From = Vector2.new(view.X / 2, view.Y)
                        entry.line.To = Vector2.new(screen.X, screen.Y)
                        entry.line.Color = color
                    end
                    if entry.arrow then
                        entry.arrow.Visible = visible and not onScreen and on("Arrows")
                        if entry.arrow.Visible then
                            local rel = cam.CFrame:PointToObjectSpace(pos)
                            local dir = Vector2.new(rel.X, -rel.Y)
                            dir = dir.Magnitude > 0.001 and dir.Unit or Vector2.new(0, 1)
                            local side = Vector2.new(-dir.Y, dir.X)
                            local tip = view / 2 + dir * math.min(view.X, view.Y) * 0.38
                            entry.arrow.PointA = tip
                            entry.arrow.PointB = tip - dir * 16 + side * 8
                            entry.arrow.PointC = tip - dir * 16 - side * 8
                            entry.arrow.Color = color
                        end
                    end
                else
                    entry.bb.Enabled = false
                    if entry.beamLine then entry.beamLine.Visible = false end
                end
            end
        end
    end)

    --// ===================== PLAYER =====================
    local mobileFlyDirections = { W = false, A = false, S = false, D = false, Up = false, Down = false }
    connect(RunService.RenderStepped, function(dt)
        local _, hrp, hum = getChar()
        local cam = Workspace.CurrentCamera
        if not on("Fly") or not hrp or not hum or not cam then return end
        hum.PlatformStand = true
        local cf, d = cam.CFrame, Vector3.zero
        if not UIS:GetFocusedTextBox() then
            if UIS:IsKeyDown(Enum.KeyCode.W) or mobileFlyDirections.W then d += cf.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) or mobileFlyDirections.S then d -= cf.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) or mobileFlyDirections.D then d += cf.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) or mobileFlyDirections.A then d -= cf.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) or mobileFlyDirections.Up then d += Vector3.yAxis end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.LeftShift) or mobileFlyDirections.Down then d -= Vector3.yAxis end
        end
        if d.Magnitude > 0 then hrp.CFrame += d.Unit * val("FlySpeed") * dt end
        still(hrp)
    end)
    local wasFlying = false
    local collision = {}
    local function restoreCollision()
        for p, v in pairs(collision) do p.CanCollide = v end
        table.clear(collision)
    end
    connect(RunService.Stepped, function()
        local char = LP.Character
        if char and (on("Noclip") or moving) then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then
                    collision[p] = true
                    p.CanCollide = false
                end
            end
        elseif next(collision) then
            restoreCollision()
        end
    end)

    local wsOrig, humOrig
    local function walkTarget()
        local gs = ReplicatedStorage:FindFirstChild("GameSettings")
        if not gs then return nil end
        local v = gs:FindFirstChild("PlayerBaseWalkspeed")
        if v and v:IsA("ValueBase") then
            return function() return readValueObject(v) end, function(x) writeValueObject(v, x) end
        end
        if gs:GetAttribute("PlayerBaseWalkspeed") ~= nil then
            return function() return gs:GetAttribute("PlayerBaseWalkspeed") end, function(x) gs:SetAttribute("PlayerBaseWalkspeed", x) end
        end
    end
    local function restoreWalk()
        local _, set = walkTarget()
        local _, _, hum = getChar()
        if set and wsOrig then set(wsOrig) end
        if hum and humOrig then hum.WalkSpeed = humOrig end
        wsOrig, humOrig = nil, nil
    end
    local fovOrig, hudOrig
    connect(RunService.Heartbeat, function()
        local _, _, hum = getChar()
        if wasFlying and not on("Fly") and hum then hum.PlatformStand = false end
        wasFlying = on("Fly")
        if on("WS") and hum then
            local get, set = walkTarget()
            if get then
                wsOrig = wsOrig or get()
                if get() ~= val("WSValue") then set(val("WSValue")) end
            end
            humOrig = humOrig or hum.WalkSpeed
            hum.WalkSpeed = val("WSValue")
        elseif wsOrig or humOrig then
            restoreWalk()
        end
        local fov = setting("FieldOfView")
        if fov and fov:IsA("ValueBase") then
            local currentFov = readValueObject(fov)
            if on("FovOn") then
                fovOrig = fovOrig or currentFov
                if currentFov ~= val("Fov") then writeValueObject(fov, val("Fov")) end
            elseif fovOrig ~= nil then
                writeValueObject(fov, fovOrig)
                fovOrig = nil
            end
        end
        local hud = setting("HudEnabled")
        if hud and hud:IsA("ValueBase") then
            local currentHud = readValueObject(hud)
            if hudOrig == nil then hudOrig = currentHud end
            if currentHud ~= on("Hud") then writeValueObject(hud, on("Hud")) end
        end
    end)

    -- Fullbright
    local lightOrig, lightConn
    local function dofullbright()
        Light.Ambient = Color3.new(1, 1, 1)
        Light.ColorShift_Bottom = Color3.new(1, 1, 1)
        Light.ColorShift_Top = Color3.new(1, 1, 1)
    end
    local function setFullbright(state)
        if state and not lightConn then
            lightOrig = { Light.Ambient, Light.ColorShift_Bottom, Light.ColorShift_Top }
            dofullbright()
            lightConn = Light.LightingChanged:Connect(dofullbright)
        elseif not state and lightConn then
            lightConn:Disconnect()
            lightConn = nil
            Light.Ambient, Light.ColorShift_Bottom, Light.ColorShift_Top = lightOrig[1], lightOrig[2], lightOrig[3]
        end
    end
    loop(0.1, function() setFullbright(on("Fullbright")) end)

    connect(LP.Idled, function()
        if on("AntiAFK") then
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end
    end)

    --// ===================== ANTI-PUSH / TERCEIRA PESSOA =====================
    ;(function()
        local areas = {}
        local function serverFolder()
            local node = Workspace
            for _, name in ipairs({ "World", "Finale", "BuildingFolder", "Server" }) do
                node = node and node:FindFirstChild(name)
            end
            return node
        end
        local function block(part)
            if part.Name == "PushArea" and part:IsA("BasePart") then
                if areas[part] == nil then areas[part] = part.CanTouch end
                part.CanTouch = false
            end
        end
        local function restoreAreas()
            for part, original in pairs(areas) do
                if part.Parent then part.CanTouch = original end
            end
            table.clear(areas)
        end
        connect(Workspace.DescendantAdded, function(d)
            if on("AntiPushArea") then
                local folder = serverFolder()
                if folder and d:IsDescendantOf(folder) then block(d) end
            end
        end)

        local Client, movement, originalPush
        task.spawn(function()
            local module = game:GetService("ReplicatedFirst"):WaitForChild("ClientHandler", 30)
            module = module and module:WaitForChild("Client", 30)
            if module then
                local ok, result = pcall(require, module)
                if ok then Client = result end
            end
        end)
        local function blockPush() end
        local function restorePush()
            if movement and movement.PushMove == blockPush then movement.PushMove = originalPush end
        end
        loop(0.25, function()
            if on("AntiPushArea") then
                local folder = serverFolder()
                if folder then
                    for _, d in ipairs(folder:GetDescendants()) do block(d) end
                end
            elseif next(areas) then
                restoreAreas()
            end
            if on("AntiPlayerPush") then
                local current = Client and Client.MovementSystem
                if current and type(current.PushMove) == "function" and current.PushMove ~= blockPush then
                    movement, originalPush = current, current.PushMove
                    current.PushMove = blockPush
                end
            else
                restorePush()
            end
        end)

        local parts = {}
        local active, oldType = false, nil
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        local function stopThird()
            if not active then return end
            active = false
            for part, original in pairs(parts) do
                if part.Parent then part.LocalTransparencyModifier = original end
            end
            table.clear(parts)
            local cam = Workspace.CurrentCamera
            if cam and oldType then cam.CameraType = oldType end
        end
        local shown = nil
        RunService:BindToRenderStep("MK_ThirdPerson", Enum.RenderPriority.Last.Value + 1, function()
            local cam = Workspace.CurrentCamera
            local char, root = getChar()
            local usable = on("ThirdPerson") and cam and root and not on("Freecam")
            if usable and Client then
                local ok, can = pcall(function()
                    return Client.AnatomyDetected() and not Client.OutOfBody()
                        and not (Client.CameraEffects and Client.CameraEffects.freeCam)
                end)
                usable = not ok or can
            end
            if not usable then stopThird() return end
            if not active then active, oldType = true, cam.CameraType end
            if char ~= shown or not next(parts) then
                shown = char
                table.clear(parts)
                for _, d in ipairs(char:GetDescendants()) do
                    if d:IsA("BasePart") then parts[d] = d.LocalTransparencyModifier end
                end
            end
            local base = cam.CFrame
            local look = base.LookVector
            local flat = Vector3.new(look.X, 0, look.Z)
            if flat.Magnitude < 0.001 then flat = Vector3.new(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z) end
            flat = flat.Unit
            local focus = root.Position + Vector3.new(0, 1.5, 0)
            local goal = focus - flat * 7.5 + Vector3.new(-flat.Z, 0, flat.X) * 1.25 + Vector3.new(0, 1, 0)
            local aim = base.Position + look * 80
            params.FilterDescendantsInstances = { char }
            local direction = goal - focus
            local hit = Workspace:Raycast(focus, direction, params)
            if hit then goal = focus + direction.Unit * math.max(hit.Distance - 0.35, 0.5) end
            cam.CameraType = Enum.CameraType.Scriptable
            cam.CFrame = CFrame.lookAt(goal, aim)
            cam.Focus = CFrame.new(aim)
            for part in pairs(parts) do part.LocalTransparencyModifier = 0 end
        end)

        conns[#conns + 1] = { Disconnect = function()
            RunService:UnbindFromRenderStep("MK_ThirdPerson")
            stopThird()
            restoreAreas()
            restorePush()
        end }
    end)()

    --// ===================== APARÊNCIA / AUTOSAVE =====================
    function Library.MKAccent()
        local base, mode = val("Accent"), val("ThemeAnim")
        local t = os.clock() * val("AnimSpeed")
        if mode == "Rainbow" then return Color3.fromHSV(t * 0.12 % 1, 0.75, 1) end
        if mode == "Pulse" then return base:Lerp(Color3.new(0, 0, 0), (math.sin(t * 2.5) + 1) * 0.2) end
        if mode == "Gradient" then return base:Lerp(val("ThAccent2"), (math.sin(t * 1.5) + 1) / 2) end
        if mode == "Aurora" then
            local h, s, v = base:ToHSV()
            return Color3.fromHSV((h + math.sin(t * 0.9) * 0.12) % 1, s, v)
        end
        return base
    end

    ;(function() -- partículas dentro da janela e brilho na borda (não bloqueiam toque)
        local holder = Window.Holder
        local stroke = Instance.new("UIStroke")
        stroke.Thickness = 2
        stroke.Parent = holder
        local layer = Instance.new("Frame")
        layer.BackgroundTransparency, layer.Size, layer.ClipsDescendants = 1, UDim2.fromScale(1, 1), true
        layer.ZIndex = 40
        layer.Parent = holder
        -- queda (negativa sobe), largura, altura, balanço, arredondado
        local KINDS = {
            Snow = { 0.09, 4, 4, 0.03, true }, Stars = { 0, 3, 3, 0, true }, Rain = { 0.75, 1, 12, 0, false },
            Bubbles = { -0.12, 8, 8, 0.02, true }, Embers = { -0.18, 3, 3, 0.04, true }, Matrix = { 0.35, 2, 16, 0, false },
        }
        local drops, current = {}, "None"
        local function build(name)
            current = name
            for _, p in ipairs(drops) do p.gui:Destroy() end
            table.clear(drops)
            local kind = KINDS[name]
            if not kind then return end
            for i = 1, UIS.TouchEnabled and 18 or 36 do
                local gui = Instance.new("Frame")
                gui.BorderSizePixel, gui.ZIndex = 0, 40
                gui.Size = UDim2.fromOffset(kind[2], kind[3])
                if kind[5] then
                    local corner = Instance.new("UICorner")
                    corner.CornerRadius = UDim.new(1, 0)
                    corner.Parent = gui
                end
                gui.Parent = layer
                drops[i] = { gui = gui, x = math.random(), y = math.random(), speed = 0.6 + math.random(), phase = math.random() * 6 }
            end
        end
        connect(RunService.RenderStepped, function(dt)
            local mode, name = val("ThemeAnim"), val("ThemeFx")
            stroke.Enabled = mode ~= "Off"
            if not holder.Visible then return end
            if name ~= current then build(name) end
            local color, t = Library.MKAccent(), os.clock() * val("AnimSpeed")
            stroke.Color, stroke.Transparency = color, 0.2 + (math.sin(t * 2) + 1) * 0.25
            local kind = KINDS[current]
            if not kind then return end
            for _, p in ipairs(drops) do
                p.y = (p.y + kind[1] * p.speed * dt * val("AnimSpeed")) % 1
                p.gui.Position = UDim2.fromScale(p.x + math.sin(t + p.phase) * kind[4], p.y)
                p.gui.BackgroundColor3 = color
                p.gui.BackgroundTransparency = current == "Stars" and 0.3 + (math.sin(t * 2 + p.phase) + 1) * 0.35 or 0.55
            end
        end)
    end)()

    local applied = ""
    loop(0.05, function()
        Library.AccentColor = Library.MKAccent()
        Library.AccentColorDark = Library:GetDarkerColor(Library.AccentColor)
        Library.MainColor, Library.BackgroundColor = val("ThMain"), val("ThBg")
        Library.OutlineColor, Library.FontColor = val("ThOutline"), val("ThFont")
        local signature = Library.AccentColor:ToHex() .. val("ThMain"):ToHex()
            .. val("ThBg"):ToHex() .. val("ThOutline"):ToHex() .. val("ThFont"):ToHex()
        if signature ~= applied then
            applied = signature
            Library:UpdateColorsUsingRegistry()
        end
        Library.KeybindFrame.Visible = on("KeyList")
    end)
    -- Watermark com o desenho padrão da Library, no canto inferior esquerdo.
    Library:SetWatermark(CONFIG.Name .. " | ... FPS")
    Library.Watermark.AnchorPoint = Vector2.new(0, 1)
    Library.Watermark.Position = UDim2.new(0, 12, 1, -12)

    -- Painéis flutuantes: groupboxes e botões reais da Library, soltos na tela.
    local function makePanel(title, position, width)
        local box = TMisc:AddRightGroupbox(title)
        local outer = box.Container.Parent.Parent
        local dragInput, dragStart, startPos
        outer.InputBegan:Connect(function(event)
            local isPress = event.UserInputType == Enum.UserInputType.MouseButton1 or event.UserInputType == Enum.UserInputType.Touch
            if isPress and event.Position.Y - outer.AbsolutePosition.Y <= 22 then
                dragInput, dragStart, startPos = event, event.Position, outer.Position
            end
        end)
        connect(UIS.InputChanged, function(event)
            if dragInput and (event.UserInputType == Enum.UserInputType.MouseMovement or event == dragInput) then
                local d = event.Position - dragStart
                outer.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
            end
        end)
        connect(UIS.InputEnded, function(event)
            if event == dragInput then dragInput = nil end
        end)
        -- chamado depois de adicionar os botões (a altura é calculada pela Library)
        local function float()
            outer.Parent = Library.ScreenGui
            outer.Position = position
            outer.Size = UDim2.fromOffset(width, outer.Size.Y.Offset)
            outer.Visible = false
        end
        return box, outer, float
    end
    local function withSound(callback)
        return function()
            playClickSound()
            task.spawn(callback)
        end
    end

    local pressBox, pressPanel, floatPress = makePanel(tr("pressbox"), UDim2.new(0, 16, 0.5, -90), 210)
    pressBox:AddButton(tr("debris"), withSound(function() if debrisPickup then debrisPickup() end end))
    pressBox:AddButton(tr("drop"), withSound(function() if dropInventory then dropInventory() end end))
    pressBox:AddButton(tr("amp"), withSound(function() if pressAmplifierEscape then pressAmplifierEscape() end end))
    pressBox:AddButton({ Text = tr("respawn"), DoubleClick = true, Func = withSound(resetCharacter) })
    floatPress()

    local flyPanel
    if UIS.TouchEnabled then
        local mobileBox, mobilePanel, floatMobile = makePanel("Merukimon", UDim2.new(1, -232, 1, -130), 220)
        mobileBox:AddButton(tr("b_menu"), withSound(function() Library:Toggle() end))
            :AddButton(tr("b_auto"), withSound(function() Toggles.AutoTP:SetValue(not on("AutoTP")) end))
        mobileBox:AddButton(tr("b_noclip"), withSound(function() Toggles.Noclip:SetValue(not on("Noclip")) end))
            :AddButton(tr("b_fly"), withSound(function() Toggles.Fly:SetValue(not on("Fly")) end))
        mobileBox:AddButton(tr("b_esp"), withSound(function() Toggles.Esp:SetValue(not on("Esp")) end))
            :AddButton(tr("b_full"), withSound(function() Toggles.Fullbright:SetValue(not on("Fullbright")) end))
        floatMobile()
        mobilePanel.Visible = true

        local flyBox, flyOuter, floatFly = makePanel(tr("fly"), UDim2.new(0, 12, 1, -200), 180)
        local function hold(button, direction)
            button.Outer.InputBegan:Connect(function(event)
                if event.UserInputType == Enum.UserInputType.Touch or event.UserInputType == Enum.UserInputType.MouseButton1 then mobileFlyDirections[direction] = true end
            end)
            button.Outer.InputEnded:Connect(function(event)
                if event.UserInputType == Enum.UserInputType.Touch or event.UserInputType == Enum.UserInputType.MouseButton1 then mobileFlyDirections[direction] = false end
            end)
        end
        local nothing = function() end
        for _, pair in ipairs({ { tr("up"), "Up", "↑", "W" }, { "←", "A", "→", "D" }, { tr("down"), "Down", "↓", "S" } }) do
            local first = flyBox:AddButton(pair[1], nothing)
            hold(first, pair[2])
            hold(first:AddButton(pair[3], nothing), pair[4])
        end
        floatFly()
        flyPanel = flyOuter
    end

    local frames, lastFrame, fps = 0, os.clock(), 0
    connect(RunService.RenderStepped, function()
        frames += 1
        if os.clock() - lastFrame >= 1 then
            fps, frames, lastFrame = frames, 0, os.clock()
            Library:SetWatermark(string.format("%s | %d FPS", CONFIG.Name, fps))
        end
        Library:SetWatermarkVisibility(on("Watermark"))
        pressPanel.Visible = on("FloatingPress")
        if flyPanel then flyPanel.Visible = on("Fly") end
    end)
    loop(3, function()
        if not HAS_FILES or not defaults then return end
        writefile(CONFIG.Folder .. "/autosave.txt", on("AutoSave") and "1" or "0")
        if on("AutoSave") then writefile(CONFIG.Folder .. "/last.json", HttpService:JSONEncode(snapshot())) end
    end)

    --// ===================== DESCARREGAR / INICIAR =====================
    local function cleanup()
        if not alive then return end
        alive = false
        if activeTween then activeTween:Cancel() end
        for _, c in ipairs(conns) do c:Disconnect() end
        local _, _, hum = getChar()
        if wasFlying and hum then hum.PlatformStand = false end
        RunService:UnbindFromRenderStep("MK_CamLook")
        releaseCamera()
        pcall(restoreLockers)
        pcall(restorePrompts)
        pcall(restoreCollision)
        pcall(restoreWalk)
        pcall(setFullbright, false)
        if antiCorrupterConnection then
            pcall(function() antiCorrupterConnection:Disconnect() end)
            antiCorrupterConnection = nil
        end
        pcall(function()
            if cameraEffects and freecamLoaded then
                cameraEffects.freeCam = originalFreecam
                cameraEffects.freeCamSpeed = originalFreecamSpeed
            end
        end)
        pcall(function()
            local fov, hud = setting("FieldOfView"), setting("HudEnabled")
            if fov and fovOrig ~= nil then writeValueObject(fov, fovOrig) end
            if hud and hudOrig ~= nil then writeValueObject(hud, hudOrig) end
        end)
        for _, e in pairs(cache) do destroyEntry(e) end
        table.clear(cache)
        espGui:Destroy()
    end
    Library:OnUnload(cleanup)
    getgenv().__MK_UNLOAD = function() Library:Unload() end

    for i, d in ipairs(Workspace:GetDescendants()) do
        register(d)
        consider(d)
        if i % 3000 == 0 then task.wait() end
    end

    -- troca de idioma: recria a interface mantendo os valores
    Options.Language:OnChanged(function()
        local newIndex = table.find(LANGS, val("Language"))
        if not newIndex or newIndex == langIndex then return end
        local data = snapshot()
        local autosave = on("AutoSave")
        if HAS_FILES then
            writefile(CONFIG.Folder .. "/lang.txt", tostring(newIndex))
            writefile(CONFIG.Folder .. "/autosave.txt", autosave and "1" or "0")
        end
        task.defer(function()
            Library:Unload()
            task.wait(0.3)
            Run(newIndex, data)
        end)
    end)

    local initial = snapshot()
    if carry then
        apply(carry)
    else
        local name = readOr(CONFIG.Folder .. "/autoload.txt", "")
        local path
        if name ~= "" then path = cfgPath(name)
        elseif on("AutoSave") then path = CONFIG.Folder .. "/last.json" end
        if path and HAS_FILES and isfile(path) then
            pcall(function() apply(HttpService:JSONDecode(readfile(path))) end)
        end
    end
    defaults = initial
    local elapsed = os.clock() - SCRIPT_STARTED
    local menuKey = Options.MenuKey and Options.MenuKey.Value or "-"
    notify(CONFIG.Name .. " | " .. tr("loaded", menuKey) .. string.format(" (%.2fs)", elapsed), 6)
    if UIS.TouchEnabled then
        notify(tr("mobileon"), 6)
    end
end

Run(math.clamp(tonumber(readOr((CONFIG.Folder .. "/lang.txt"), "1")) or 1, 1, #LANGS), nil)