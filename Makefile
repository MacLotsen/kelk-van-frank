# de-kelk-van-frank: partijen, geluid en video.
#
#   PDF   zang.ly en ukelele.ly: een partij per PDF, met akkoorden
#   MIDI  de-kelk-van-frank.ly
#   MP4   video.ly: de zangpartij in beeld, zang en ukelele te horen
#
#   make          alles: PDF's, MIDI, MP3, en MP4 als ly2video er is
#   make pdf midi mp3
#   make mp4      de video; heeft het commando ly2video nodig
#   make site     wat maclotsen.com nodig heeft, in bouw/site/
#   make schoon
#
# Eindproducten komen in uitvoer/, tussenbestanden in bouw/.

NAAM := de-kelk-van-frank
UIT  := uitvoer
BOUW := bouw

LILYPOND   ?= lilypond
FLUIDSYNTH ?= fluidsynth
FFMPEG     ?= ffmpeg
SOUNDFONT  ?= /usr/share/sounds/sf2/FluidR3_GM.sf2
# fluidsynth rendert standaard met gain 0.2; dan komt het lied uit op ongeveer
# -31 LUFS, veel zachter dan andere muziek (-14 tot -16).  Met 1.0 is het
# ongeveer 14 dB luider en blijft de piek ruim onder 0 dB.
GAIN       ?= 1.0

LY2VIDEO       ?= ly2video
LY2VIDEO_INC   := $(shell $(LY2VIDEO) --include-path 2>/dev/null)
LY2VIDEO_FLAGS := --stack-systems

.PHONY: all pdf midi mp3 mp4 site schoon
.DELETE_ON_ERROR:

ifneq ($(LY2VIDEO_INC),)
all: pdf midi mp3 mp4
mp4: $(UIT)/$(NAAM).mp4
else
all: pdf midi mp3
	@echo "Geen commando $(LY2VIDEO): de video is overgeslagen."
mp4:
	@echo "Geen commando $(LY2VIDEO). Installeer ly2video (pip install)," >&2
	@echo "of geef het pad op: make mp4 LY2VIDEO=/pad/naar/ly2video" >&2
	@exit 1
endif

PARTIJEN := zang ukelele
pdf:  $(PARTIJEN:%=$(UIT)/$(NAAM)-%.pdf)
midi: $(UIT)/$(NAAM).midi
mp3:  $(UIT)/$(NAAM).mp3

$(UIT) $(BOUW):
	mkdir -p $@


# --- partituur en geluid ---------------------------------------------------

# Een PDF per partij.
$(UIT)/$(NAAM)-%.pdf: %.ly noten.ily | $(UIT) $(BOUW)
	$(LILYPOND) -dno-point-and-click -o $(BOUW)/$* $<
	cp $(BOUW)/$*.pdf $@

# De MIDI uit de volledige partituur; de PDF van die run is de versie met
# uitleg voor het boek en blijft in bouw/.
$(BOUW)/$(NAAM).stamp: $(NAAM).ly noten.ily | $(BOUW)
	$(LILYPOND) -dno-point-and-click -o $(BOUW)/$(NAAM) $(NAAM).ly
	touch $@

$(UIT)/$(NAAM).midi: $(BOUW)/$(NAAM).stamp | $(UIT)
	cp $(BOUW)/$(NAAM).midi $@

# fluidsynth met een vaste soundfont, zodat het overal hetzelfde klinkt.
$(BOUW)/$(NAAM).wav: $(BOUW)/$(NAAM).stamp
	$(FLUIDSYNTH) -ni -g $(GAIN) -F $@ -r 44100 $(SOUNDFONT) $(BOUW)/$(NAAM).midi

$(UIT)/$(NAAM).mp3: $(BOUW)/$(NAAM).wav | $(UIT)
	$(FFMPEG) -y -loglevel error -i $< -codec:a libmp3lame -qscale:a 3 $@


# --- video -----------------------------------------------------------------

# Eén LilyPond-run levert de SVG's, de MIDI en het note-event-log.
$(BOUW)/video.stamp: video.ly zang.ly noten.ily $(LY2VIDEO_INC)/ly2video-events.ily | $(BOUW)
	rm -f $(BOUW)/video*.svg $(BOUW)/video.midi $(BOUW)/video-events.tsv
	$(LILYPOND) -I "$(LY2VIDEO_INC)" \
		-fsvg -dpoint-and-click=note-event \
		-o $(BOUW)/video video.ly
	test -f $(BOUW)/video.midi
	test -f $(BOUW)/video-events.tsv
	touch $@

$(BOUW)/video.wav: $(BOUW)/video.stamp
	$(FLUIDSYNTH) -ni -g $(GAIN) -F $@ -r 44100 $(SOUNDFONT) $(BOUW)/video.midi

$(UIT)/$(NAAM).mp4: $(BOUW)/video.stamp $(BOUW)/video.wav | $(UIT)
	$(LY2VIDEO) \
		--svg '$(BOUW)/video-[0-9]*.svg' \
		--midi $(BOUW)/video.midi \
		--note-events $(BOUW)/video-events.tsv \
		--audio $(BOUW)/video.wav \
		$(LY2VIDEO_FLAGS) \
		-o $@


# --- maclotsen.com -----------------------------------------------------------

# De site toont de partijen als tabbladen en verwacht per partij één HTML met
# een inline <svg> per systeem, plus de mp3 in audio/.
#
# site.ly gaat met -dinclude-settings vóór de partij: LilyPond schrijft dan
# per systeem een PDF, zonder titel.  pdftocairo maakt daar SVG van, met alle
# tekst als paden, zodat de site geen lettertypen nodig heeft.  site-html.py
# zet de systemen in de HTML en geeft de kleuren aan de CSS van de site.
#
# Dit staat in bouw/ en niet in uitvoer/: het is geen download, en de release
# neemt alles uit uitvoer/ mee.
SITE := $(BOUW)/site

site: $(PARTIJEN:%=$(SITE)/$(NAAM)-%.html) $(SITE)/audio/$(NAAM).mp3

$(SITE)/$(NAAM)-%.html: %.ly site.ly noten.ily site-html.py | $(BOUW)
	rm -rf $(BOUW)/systemen/$* && mkdir -p $(BOUW)/systemen/$* $(SITE)
	$(LILYPOND) -E -dseparate-page-formats=pdf -dinclude-settings=site.ly \
		-dno-point-and-click -o $(BOUW)/systemen/$*/systeem $<
	for pdf in $(BOUW)/systemen/$*/systeem-*.pdf; do \
		pdftocairo -svg "$$pdf" "$${pdf%.pdf}.svg"; \
	done
	./site-html.py $@ $$(ls $(BOUW)/systemen/$*/systeem-*.svg | sort -V)

$(SITE)/audio/$(NAAM).mp3: $(UIT)/$(NAAM).mp3
	mkdir -p $(dir $@)
	cp $< $@


schoon:
	rm -rf $(UIT) $(BOUW)
