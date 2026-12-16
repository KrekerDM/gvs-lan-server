GVS LAN: ferdig Minecraft-server for 26.1.2 (Java Edition)
Alt spillerne ser på serveren er på norsk.

1. OPPSTART
   1) Kopier hele denne mappen til servermaskinen, for eksempel til C:\GVS_LAN.
      Bruk en sti uten æ, ø og å, ellers kan det hende Java ikke starter.
   2) Høyreklikk på OPEN_FIREWALL.bat og velg «Kjør som administrator».
      Dette trenger du bare å gjøre én gang.
   3) Start START_LAN.bat. Første oppstart tar 1-3 minutter.
      Serveren er klar når ordet Done dukker opp i vinduet.
      Hvis Windows spør om tilgang for Java, tillat begge typer nettverk.
   4) Slå av serveren med kommandoen stop i det samme vinduet, ikke med krysset.
   Java ligger allerede i mappen runtime, så du trenger ikke installere noe.
   Internett trengs heller ikke.

2. SLIK KOMMER SPILLERNE INN
   Spillversjon: Java Edition 26.1.2. Flerspiller - Legg til server - adresse.
   Adressen står i servervinduet ved oppstart (for eksempel 192.168.0.10).
   Første gang åpnes et vindu der spilleren lager et passord på minst 5 tegn.
   Etter det skriver spilleren det samme passordet hver gang.
   Lisens trengs ikke. Derfor kan alle ha standardskins.

3. ADMIN. GJØR DETTE FØR KVELDEN
   Logg inn på serveren med navnet ditt og registrer deg. Skriv så i servervinduet:
      lp user NAVN parent add admin
   Registrer admin-navnene på forhånd: navnet går til den som tar det først.

4. KOMMANDOER I SERVERVINDUET
   authme password NAVN NYTT_PASSORD   spilleren har glemt passordet
   authme unregister NAVN              sletter registreringen, spilleren lager en ny
   kick NAVN    ban NAVN    pardon NAVN  kaste ut, utestenge, slippe inn igjen
   list                                hvem som er på serveren
   stop                                slå av serveren

5. SPILL OVER INTERNETT (playit.gg), HVIS DU VIL
   1) Start START_PLAYIT.bat i stedet for START_LAN.bat.
   2) I vinduet dukker det opp en lenke https://playit.gg/claim/... Åpne den i
      nettleseren og logg inn på playit.gg-kontoen din. Det gjør du bare én gang.
   3) Adressen til vennene dine står på playit.gg. I det lokale nettet kommer
      man inn som vanlig.
   Alle som kjenner adressen, kan komme inn. Slik slipper du bare inn dine egne:
      whitelist add NAVN    for hver spiller
      whitelist on          slår på listen (whitelist off slår den av)

6. SPILLMODUSER. HOPP NED I ET HULL I LOBBYEN
   BedWars    solo fra 3 spillere (2 arenaer med 6), duo fra 4 (12 plasser),
              trio fra 6 (2 arenaer med 18)
   SkyWars    solo fra 4 spillere (2 arenaer), duo fra 6, trio fra 9
   Murder Mystery    6 til 16 spillere (2 arenaer)
   Dueller 1 mot 1   hopp ned i hullet og velg kit
      Vanlig kamp (1.9+):  Sverd, Øks, Bue, Pot, Stridsklubbe, Spyd, Sumo, UHC
      Gammel kamp (1.8):   Sverd, Bue, Pot, Sumo, UHC
   Gammel kamp finnes bare i duellene. I alle andre moduser er kampen vanlig.
   Tilbake til lobbyen: /bw leave, /sw quit, /mm leave. Ut av duellkøen: /queue leave.
   Parkour: stå på platen på smaragdblokken nord i lobbyen, til høyre for duellene.
      Målet er på øya bak GVS LAN-skiltet. Faller du, starter du fra siste sjekkpunkt.

7. TALECHAT, HVIS DU VIL
   Den som vil snakke, trenger modden Simple Voice Chat 2.6.27 for 26.1.2.
   Uten modden kan man spille som vanlig. Talechat over playit.gg er ikke testet.

8. KOPI OG TILBAKESTILLING
   Kopi: slå av serveren og kopier hele mappen.

9. HVIS NOE IKKE VIRKER
   En spiller kommer ikke inn: sjekk at spilleren er på samme nett, at spillversjonen
   er 26.1.2, og at OPEN_FIREWALL.bat ble kjørt som administrator.
   Røde linjer i servervinduet om api, sessionserver eller update betyr bare at
   serveren ikke har internett. Det påvirker ikke spillet.
   For lite minne: serveren tar selv 12, 6 eller 3 GB. Et eget tall kan settes i
   START_LAN.bat med linjen  set "GVS_HEAP=8G"  etter linjen setlocal.

10. PLUGINER SOM IKKE SKAL BYTTES UT MED VANLIGE
   MythicSkywars-...-gvs.jar og murdermystery-2.0.9-gvs.jar er rettet for 26.1.2.
   Den offisielle Murder Mystery 2.1.10 finnes på spigotmc.org og kan brukes i stedet
   for denne kopien, men den er ikke testet med denne mappen.
