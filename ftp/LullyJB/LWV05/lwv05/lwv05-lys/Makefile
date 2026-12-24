SCORES=lwv05 lwv08 lwv43

# define SCORE_BUILD_RULE_template \
# $(1): \
# 	lilypond $(1).ly \
# $(1)-letter: \
# 	lilypond -d letter -o $(1)-letter $(1).ly \
# .PHONY: $(1) \
# .PHONY: $(1)-letter 
# endef

# $(foreach score, $(SCORES), $(eval $(call SCORE_BUILD_RULE_template,$(score))))

lwv05:
	lilypond lwv05.ly 
lwv05-letter:
	lilypond -d letter -o lwv05-letter lwv05.ly
.PHONY: lwv05
.PHONY: lwv05-letter 

lwv08:
	lilypond lwv08.ly
lwv08-letter:
	lilypond -d letter -o lwv08-letter lwv08.ly
.PHONY: lwv08
.PHONY: lwv08-letter 

lwv43:
	lilypond lwv43.ly
lwv43-letter:
	lilypond -d letter -o lwv43-letter lwv43.ly
.PHONY: lwv43
.PHONY: lwv43-letter 
