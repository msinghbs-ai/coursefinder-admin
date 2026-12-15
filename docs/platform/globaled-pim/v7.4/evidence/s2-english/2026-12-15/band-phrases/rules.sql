-- Rule values as recorded: PR-B-UNTETHERING.md, UNIVERSAL-ENGLISH-READER.md and the Pilot spec fixtures. Live values are confirmed by a named read, not assumed.
insert into pipeline.rr values
 ('english.ielts_band_group_patterns', '["{n}\\s+in\\s+each\\s+of\\s+the\\s+(?:two|three|four)\\s+components?\\s+of\\s+"]'),
 ('english.test_band_group_patterns', '["{n}\\s+(?:in|for)\\s+(?:the\\s+|each\\s+of\\s+(?:the\\s+)?)?"]'),
 ('english.band_list_connectors', '["\\s*,\\s*(?:and\\s+)?", "\\s+and\\s+"]'),
 ('english.ielts_label_skip_patterns', '["Life Skills","UKVI General","General Training","One Skill","test","centre","preparation","course"]'),
 ('english.ielts_block_end_names', '["TOEFL","PTE","Pearson","Cambridge","Duolingo","OET","C1 Advanced","CAE"]'),
 ('english.test_block_end_names', '["IELTS","TOEFL","PTE","Pearson","Cambridge","C1 Advanced","CAE","Duolingo","OET","Occupational English"]'),
 ('english.test_label_skip_patterns', '["(?:preparation|course|centre|test centre|Essentials|Core|Home)"]'),
 ('english.block_label_patterns_pte', '["(?:\\mPTE\\M|\\mPearson Test of English\\M)(?:\\s+Academic)?"]'),
 ('english.block_label_patterns_toefl_ibt', '["\\mTOEFL(?:\\s*[-]?\\s*iBT\\M|\\s+Internet[- ]based(?:\\s+Test)?)?"]'),
 ('english.block_label_patterns_oet', '["(?:\\mOET\\M|\\mOccupational English Test\\M)"]');
