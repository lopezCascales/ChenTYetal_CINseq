## Information BAM files TAPS+. From Novogene sequencing processing
 # bcd19a25ebed88090e14fa7e488a5b88  T7_1.bam
 # e915796dacb63140fb531f7390815abf  T7_2.bam

T7_1: 503M total reads, only 252M mapped (50% mapping rate) — typical of micronuclei isolation (fragmented, low-quality DNA)
T7_2: 958M total reads, 921M mapped (96% mapping rate) — normal bulk cells, excellent quality

 ls
T7_1.bam  T7_1.bam.bai  T7_2.bam
lopez_cascales@BM-581122AEE16D:~/LABMEMBERS/TSAIYING/TAPs$ samtools view -H T7_1.bam 
@HD	VN:1.4	SO:coordinate
@SQ	SN:1	LN:248956422
@SQ	SN:10	LN:133797422
@SQ	SN:11	LN:135086622
@SQ	SN:12	LN:133275309
@SQ	SN:13	LN:114364328
@SQ	SN:14	LN:107043718
@SQ	SN:15	LN:101991189
@SQ	SN:16	LN:90338345
@SQ	SN:17	LN:83257441
@SQ	SN:18	LN:80373285
@SQ	SN:19	LN:58617616
@SQ	SN:2	LN:242193529
@SQ	SN:20	LN:64444167
@SQ	SN:21	LN:46709983
@SQ	SN:22	LN:50818468
@SQ	SN:3	LN:198295559
@SQ	SN:4	LN:190214555
@SQ	SN:5	LN:181538259
@SQ	SN:6	LN:170805979
@SQ	SN:7	LN:159345973
@SQ	SN:8	LN:145138636
@SQ	SN:9	LN:138394717
@SQ	SN:MT	LN:16569
@SQ	SN:X	LN:156040895
@SQ	SN:Y	LN:57227415
@SQ	SN:KI270728.1	LN:1872759
@SQ	SN:KI270727.1	LN:448248
@SQ	SN:KI270442.1	LN:392061
@SQ	SN:KI270729.1	LN:280839
@SQ	SN:GL000225.1	LN:211173
@SQ	SN:KI270743.1	LN:210658
@SQ	SN:GL000008.2	LN:209709
@SQ	SN:GL000009.2	LN:201709
@SQ	SN:KI270747.1	LN:198735
@SQ	SN:KI270722.1	LN:194050
@SQ	SN:GL000194.1	LN:191469
@SQ	SN:KI270742.1	LN:186739
@SQ	SN:GL000205.2	LN:185591
@SQ	SN:GL000195.1	LN:182896
@SQ	SN:KI270736.1	LN:181920
@SQ	SN:KI270733.1	LN:179772
@SQ	SN:GL000224.1	LN:179693
@SQ	SN:GL000219.1	LN:179198
@SQ	SN:KI270719.1	LN:176845
@SQ	SN:GL000216.2	LN:176608
@SQ	SN:KI270712.1	LN:176043
@SQ	SN:KI270706.1	LN:175055
@SQ	SN:KI270725.1	LN:172810
@SQ	SN:KI270744.1	LN:168472
@SQ	SN:KI270734.1	LN:165050
@SQ	SN:GL000213.1	LN:164239
@SQ	SN:GL000220.1	LN:161802
@SQ	SN:KI270715.1	LN:161471
@SQ	SN:GL000218.1	LN:161147
@SQ	SN:KI270749.1	LN:158759
@SQ	SN:KI270741.1	LN:157432
@SQ	SN:GL000221.1	LN:155397
@SQ	SN:KI270716.1	LN:153799
@SQ	SN:KI270731.1	LN:150754
@SQ	SN:KI270751.1	LN:150742
@SQ	SN:KI270750.1	LN:148850
@SQ	SN:KI270519.1	LN:138126
@SQ	SN:GL000214.1	LN:137718
@SQ	SN:KI270708.1	LN:127682
@SQ	SN:KI270730.1	LN:112551
@SQ	SN:KI270438.1	LN:112505
@SQ	SN:KI270737.1	LN:103838
@SQ	SN:KI270721.1	LN:100316
@SQ	SN:KI270738.1	LN:99375
@SQ	SN:KI270748.1	LN:93321
@SQ	SN:KI270435.1	LN:92983
@SQ	SN:GL000208.1	LN:92689
@SQ	SN:KI270538.1	LN:91309
@SQ	SN:KI270756.1	LN:79590
@SQ	SN:KI270739.1	LN:73985
@SQ	SN:KI270757.1	LN:71251
@SQ	SN:KI270709.1	LN:66860
@SQ	SN:KI270746.1	LN:66486
@SQ	SN:KI270753.1	LN:62944
@SQ	SN:KI270589.1	LN:44474
@SQ	SN:KI270726.1	LN:43739
@SQ	SN:KI270735.1	LN:42811
@SQ	SN:KI270711.1	LN:42210
@SQ	SN:KI270745.1	LN:41891
@SQ	SN:KI270714.1	LN:41717
@SQ	SN:KI270732.1	LN:41543
@SQ	SN:KI270713.1	LN:40745
@SQ	SN:KI270754.1	LN:40191
@SQ	SN:KI270710.1	LN:40176
@SQ	SN:KI270717.1	LN:40062
@SQ	SN:KI270724.1	LN:39555
@SQ	SN:KI270720.1	LN:39050
@SQ	SN:KI270723.1	LN:38115
@SQ	SN:KI270718.1	LN:38054
@SQ	SN:KI270317.1	LN:37690
@SQ	SN:KI270740.1	LN:37240
@SQ	SN:KI270755.1	LN:36723
@SQ	SN:KI270707.1	LN:32032
@SQ	SN:KI270579.1	LN:31033
@SQ	SN:KI270752.1	LN:27745
@SQ	SN:KI270512.1	LN:22689
@SQ	SN:KI270322.1	LN:21476
@SQ	SN:GL000226.1	LN:15008
@SQ	SN:KI270311.1	LN:12399
@SQ	SN:KI270366.1	LN:8320
@SQ	SN:KI270511.1	LN:8127
@SQ	SN:KI270448.1	LN:7992
@SQ	SN:KI270521.1	LN:7642
@SQ	SN:KI270581.1	LN:7046
@SQ	SN:KI270582.1	LN:6504
@SQ	SN:KI270515.1	LN:6361
@SQ	SN:KI270588.1	LN:6158
@SQ	SN:KI270591.1	LN:5796
@SQ	SN:KI270522.1	LN:5674
@SQ	SN:KI270507.1	LN:5353
@SQ	SN:KI270590.1	LN:4685
@SQ	SN:KI270584.1	LN:4513
@SQ	SN:KI270320.1	LN:4416
@SQ	SN:KI270382.1	LN:4215
@SQ	SN:KI270468.1	LN:4055
@SQ	SN:KI270467.1	LN:3920
@SQ	SN:KI270362.1	LN:3530
@SQ	SN:KI270517.1	LN:3253
@SQ	SN:KI270593.1	LN:3041
@SQ	SN:KI270528.1	LN:2983
@SQ	SN:KI270587.1	LN:2969
@SQ	SN:KI270364.1	LN:2855
@SQ	SN:KI270371.1	LN:2805
@SQ	SN:KI270333.1	LN:2699
@SQ	SN:KI270374.1	LN:2656
@SQ	SN:KI270411.1	LN:2646
@SQ	SN:KI270414.1	LN:2489
@SQ	SN:KI270510.1	LN:2415
@SQ	SN:KI270390.1	LN:2387
@SQ	SN:KI270375.1	LN:2378
@SQ	SN:KI270420.1	LN:2321
@SQ	SN:KI270509.1	LN:2318
@SQ	SN:KI270315.1	LN:2276
@SQ	SN:KI270302.1	LN:2274
@SQ	SN:KI270518.1	LN:2186
@SQ	SN:KI270530.1	LN:2168
@SQ	SN:KI270304.1	LN:2165
@SQ	SN:KI270418.1	LN:2145
@SQ	SN:KI270424.1	LN:2140
@SQ	SN:KI270417.1	LN:2043
@SQ	SN:KI270508.1	LN:1951
@SQ	SN:KI270303.1	LN:1942
@SQ	SN:KI270381.1	LN:1930
@SQ	SN:KI270529.1	LN:1899
@SQ	SN:KI270425.1	LN:1884
@SQ	SN:KI270396.1	LN:1880
@SQ	SN:KI270363.1	LN:1803
@SQ	SN:KI270386.1	LN:1788
@SQ	SN:KI270465.1	LN:1774
@SQ	SN:KI270383.1	LN:1750
@SQ	SN:KI270384.1	LN:1658
@SQ	SN:KI270330.1	LN:1652
@SQ	SN:KI270372.1	LN:1650
@SQ	SN:KI270548.1	LN:1599
@SQ	SN:KI270580.1	LN:1553
@SQ	SN:KI270387.1	LN:1537
@SQ	SN:KI270391.1	LN:1484
@SQ	SN:KI270305.1	LN:1472
@SQ	SN:KI270373.1	LN:1451
@SQ	SN:KI270422.1	LN:1445
@SQ	SN:KI270316.1	LN:1444
@SQ	SN:KI270340.1	LN:1428
@SQ	SN:KI270338.1	LN:1428
@SQ	SN:KI270583.1	LN:1400
@SQ	SN:KI270334.1	LN:1368
@SQ	SN:KI270429.1	LN:1361
@SQ	SN:KI270393.1	LN:1308
@SQ	SN:KI270516.1	LN:1300
@SQ	SN:KI270389.1	LN:1298
@SQ	SN:KI270466.1	LN:1233
@SQ	SN:KI270388.1	LN:1216
@SQ	SN:KI270544.1	LN:1202
@SQ	SN:KI270310.1	LN:1201
@SQ	SN:KI270412.1	LN:1179
@SQ	SN:KI270395.1	LN:1143
@SQ	SN:KI270376.1	LN:1136
@SQ	SN:KI270337.1	LN:1121
@SQ	SN:KI270335.1	LN:1048
@SQ	SN:KI270378.1	LN:1048
@SQ	SN:KI270379.1	LN:1045
@SQ	SN:KI270329.1	LN:1040
@SQ	SN:KI270419.1	LN:1029
@SQ	SN:KI270336.1	LN:1026
@SQ	SN:KI270312.1	LN:998
@SQ	SN:KI270539.1	LN:993
@SQ	SN:KI270385.1	LN:990
@SQ	SN:KI270423.1	LN:981
@SQ	SN:KI270392.1	LN:971
@SQ	SN:KI270394.1	LN:970
@RG	ID:T7_1	LB:UnknownLibrary	SM:T7_1
@PG	ID: Hash Table Build	VN: 00.000.000.4.5.4-hv-12	CL: /opt/dragen/4.5.4/bin/dragen -f --build-hash-table true --ht-methylated-combined true --ht-build-rna-hashtable true --ht-methylated-cg=true --enable-cnv true --ht-reference /staging/for_NovoGene/test/genome/hsa/hsa.fa --output-directory /staging/for_NovoGene/test/genome/hsa	DS: digest_type: 1 digest: 0x37F14E14 ref_digest: 0xFE033EB ref_index_digest: 0xD4341C36 hash_digest: 0x8E531E67 pop_alt_liftover_digest: 0x0
@PG	ID: DRAGEN HW build	VN: 18101306
@PG	ID: DRAGEN SW build	VN: 07.031.818.4.5.4	CL: /opt/dragen/4.5.4/bin/dragen -f --ref-dir /staging/for_NovoGene/test/genome/hsa --intermediate-results-dir /staging/for_NovoGene/test/dragen_hsa_taps_20260510/T7_1/tmp --output-directory /staging/for_NovoGene/test/dragen_hsa_taps_20260510/T7_1 --output-file-prefix T7_1 --fastq-list /TJPROJ5/EPI/Projects/TAPS_test/X101FY26012117-Z02-20260507/T7_1/fastq_list_T7_1.csv --fastq-list-sample-id T7_1 --enable-map-align true --enable-map-align-output true --enable-sort true --enable-duplicate-marking true --methylation-conversion illumina --methylation-generate-cytosine-report true --methylation-compress-cx-report true --enable-variant-caller true --enable-sv true --read-trimmers adapter,fixed-len --trim-r1-5prime 10 --trim-r2-5prime 10 --trim-adapter-read1 /staging/for_NovoGene/test/read1_adpter.fa --trim-adapter-read2 /staging/for_NovoGene/test/read2_adpter.fa --enable-cnv true --cnv-enable-self-normalization true	DS: Aligner.align-direction: 4 Aligner.aln-en-mask: 15 Aligner.aln-enable: 1 Aligner.anchored-mapq-coeff: 152 Aligner.backtrace-delay: 8 Aligner.bam-tags-en: 0 Aligner.bed-score-bonus: 0 Aligner.chicken: 0 Aligner.dedup-min-qual: 15 Aligner.disable-lfsr: 0 Aligner.en-alt-hap-aln: 1 Aligner.en-chimeric-aln: 1 Aligner.exon-jump-en: 1 Aligner.filt-clip1-pair: 20 Aligner.filt-clip1-unpr: -5 Aligner.filt-clip2-pair: 5 Aligner.filt-clip2-unpr: -10 Aligner.filt-min-qual: 0 Aligner.fix-overlap-mapq: 0 Aligner.gap-ext-pen: 1 Aligner.gap-open-pen: 6 Aligner.global: 0 Aligner.hard-clip-tags: 1 Aligner.hard-clips: 6 Aligner.hw-mapq-max: 250 Aligner.leftalign-mode: 2 Aligner.mapq-coeff: 152 Aligner.mapq-floor-1snp: 0 Aligner.mapq-max: 60 Aligner.mapq-min-len: 50 Aligner.mapq-strict-sjs: 0 Aligner.match-23-score: 1 Aligner.match-meth-score: 0 Aligner.match-score: 1 Aligner.max-pairs-coeff: 4 Aligner.max-pairs-const: 64 Aligner.max-rescues: 1023 Aligner.max-stitch-olap: 48 Aligner.min-overhang: 6 Aligner.min-overhang-ann: 3 Aligner.min-score-coeff: 0.0 Aligner.mismatch-pen: 4 Aligner.no-align-score: -8388608 Aligner.no-ambig-strand: 0 Aligner.no-noncan-motifs: 0 Aligner.no-unclip-score: 1 Aligner.no-unpaired: 0 Aligner.paired-mate-info: 1 Aligner.pe-max-penalty: 255 Aligner.pe-orientation: 0 Aligner.pe-sample-max-insert: 65535 Aligner.pop-alt-padding: 64 Aligner.primary-5p: 0 Aligner.resc-ifpair-len: 48 Aligner.resc-nopair-len: 0 Aligner.rescue-ceil-factor: 3 Aligner.rescue-hifreq: 0 Aligner.rescue-kmer-len: 32 Aligner.rescue-max-snps: 7 Aligner.rna-max-insert: 4000000 Aligner.rna-pair-pen-rat: 5.71875 Aligner.sample-mapq0: 1 Aligner.sec-aligns: 0 Aligner.sec-aligns-hard: 0 Aligner.sec-phred-delta: 0 Aligner.sec-score-delta: 0 Aligner.split-alt-min-ext: 20 Aligner.split-local-dist: 4294967295 Aligner.split-secondary: 0 Aligner.supp-aligns: 3 Aligner.supp-as-sec: 0 Aligner.sw-all: 0 Aligner.sw-burst-diffs: 1 Aligner.sw-early-max: 1024 Aligner.sw-extra-intvl: 1 Aligner.tlen-5p-to-5p: 0 Aligner.unclip-score: 5 Aligner.xs-pair-penalty: 25 Mapper.ann-sj-max-indel: 10 Mapper.burp-delay-log2: 18 Mapper.burp-qwords-log2: 16 Mapper.chain-diam-lim: 8 Mapper.chain-rad-lim: 5 Mapper.dark-base: 2 Mapper.edit-chain-limit: 29 Mapper.edit-mode: 0 Mapper.edit-read-len: 100 Mapper.edit-seed-num: 6 Mapper.filt-good-qual: 0 Mapper.filter-len-ratio: 4 Mapper.intvl-max-hits: 16 Mapper.intvl-min-chains: 8 Mapper.intvl-sample-hits: 16 Mapper.intvl-seed-length: 60 Mapper.intvl-seed-longer: 8 Mapper.intvl-target-hits: 32 Mapper.map-orientations: 0 Mapper.max-dram-reqs: 0 Mapper.max-hifreq-hits: 16 Mapper.max-intron-bases: 200000 Mapper.max-lowq-bases: 4294967295 Mapper.max-lowq-ratio: 4294967295 Mapper.max-seed-chains: 511 Mapper.max-seed-freq: 16 Mapper.max-splice-gap: 150 Mapper.max-splice-olap: 16 Mapper.min-intron-bases: 20 Mapper.n-base-qual: 2 Mapper.reduce-seed-ext: 0 Mapper.rna-filt-ratio: 25 Mapper.rna-max-covg-gap: 150 Mapper.rna-max-recurs: 65536 Mapper.rna-span-log-min: 13 Mapper.seed-max-age: 31 Mapper.seed-old-age: 9 Mapper.splice-olap-adj: 4 Mapper.stats-source-sel: 0 Mapper.trace-mode: 0 Mapper.trace-offset: 0 Mapper.trace-read-id: 0 append-read-index-to-name: false assert-valid-cigar: false bam2dbam-threads: 12 binner-use-odirect: true c2s_aligner_packet_size: 524288 c2s_aligner_pool_size: 64 c2s_decomp_packet_size: 1048576 c2s_decomp_pool_size: 64 c2s_graph_packet_size: 65536 c2s_graph_pool_size: 512 c2s_hmm_packet_size: 4096 c2s_hmm_pool_size: 128 c2s_smw_packet_size: 4096 c2s_smw_pool_size: 128 c2s_zip_block_size: 65536 c2s_zip_pool_size: 256 cnv-enable-self-normalization: true combine-samples-by-name: false credentials-1:  credentials-2:  credentials-3:  dbam2bam_threads: 8 debug: 0 disable_reg_validation: 0 distinct-dbam-input-format: true dump-hang-diag-first: true dump-map-align-registers: 0 dump_config: 0 dump_registers: 0 dupmark-version: hash echo_aligner_log: 0 echo_general_log: 0 echo_mapper_log: 0 enable-auto-multifile: true enable-cnv: true enable-deterministic-sort: true enable-duplicate-marking: true enable-gis: false enable-hang-diag: true enable-hla: false enable-http-server: false enable-map-align: true enable-map-align-output: true enable-mrd: false enable-positional-collapsing: false enable-pstack: true enable-public-bitstream: false enable-rna-quantification: false enable-sampling: true enable-single-cell-rna: false enable-sort: true enable-spin: false enable-sv: true enable-umi-stat-estimator: false enable-variant-caller: true enable-variant-deduplication: false enable-vcf-indexing: true enable-watchdog: true enable-write-input-dbam: false evict_all_intermediate_results: false fastq-list: /TJPROJ5/EPI/Projects/TAPS_test/X101FY26012117-Z02-20260507/T7_1/fastq_list_T7_1.csv fastq-list-sample-id: T7_1 fastq-n-quality: 2 fastq-offset: 33 fastq2dbam_ratio: 2 fastq_block_size: 1048576 fastq_pool_size: 4 fastqc-adapter-file: adapter_sequences.fasta fastqc-granularity: 7 fastqc-only: false filter-flags-from-output: 0 force:  gc-metrics-cover-percent: 75 gc-metrics-enable: false gc-metrics-num-bins: 5 gc-metrics-only-covered: false gc-metrics-window-size: 100 generate-en-tags: false generate-xq-tags: true generate-zs-tags: false gis-annotate-tso-bed-in:  gis-annotate-tso-cnv: false gis-annotate-tso-cnv-in:  gis-annotate-tso-genes: false gis-genome-abcn: false gis-hmm-Z: 19 gis-input-dialect: bam gis-input-list:  gis-is-tumor: true gis-max-noise-frac: 0.03 gis-min-align-quality: 30 gis-min-coverage-hrd: 1 gis-min-coverage-snp: 40 gis-min-coverage-tso: 1 gis-min-phred-score: 30 gis-nev: 15 gis-pon: /opt/dragen/4.5.4/resources/guli_apps/PhenoHRD/pon.json.gz gis-print-lb: true gis-print-lr: true gis-print-vaf: true gis-probes: /opt/dragen/4.5.4/resources/guli_apps/PhenoHRD/Probes.vcf.gz gis-qc-maxBAlleleNoise: 0.08 gis-qc-maxBAlleleRatio: 0.85 gis-qc-min50x: 50 gis-qc-mode: illumina gis-threads: 8 ht-anchor-bin-bits: 0 ht-cost-coeff-seed-freq: 0.5 ht-cost-coeff-seed-len: 1 ht-cost-penalty: 0 ht-cost-penalty-incr: 0.69999999999999996 ht-crc-extended: 0 ht-crc-primary: 0 ht-dump-int-params: 0 ht-ext-rec-cost: 4 ht-ext-table-alloc: 0 ht-max-dec-factor: 1 ht-max-ext-incr: 12 ht-max-ext-seed-len: 0 ht-max-seed-freq: 16 ht-max-seed-freq-len: 98 ht-max-table-chunks: 0 ht-mem-limit: 0GB ht-methylated-combined: false ht-min-repair-prob: 0.20000000000000001 ht-override-size-check: 0 ht-pri-max-seed-freq: 0 ht-rand-hit-extend: 8 ht-rand-hit-hifreq: 1 ht-ref-seed-interval: 1 ht-repair-strategy: 0 ht-size: 0GB ht-soft-seed-freq-cap: 12 ht-target-seed-freq: 4 ht-test-only: 0 ht-write-hash-bin: 0 http-server-port: 7993 ignore-version-check: false input-qname-suffix-delimiter: / intermediate-results-dir: /staging/for_NovoGene/test/dragen_hsa_taps_20260510/T7_1/tmp linkedreads-correction-table1: linkedreads_corrections_1.txt linkedreads-correction-table2: linkedreads_corrections_2.txt linkedreads-correction-table3: linkedreads_corrections_3.txt linkedreads-enable: false logfile_prefix: /opt/edico/logs/ mapper_cigar: 0 max_bin_size: 943718400 max_ios_inflight: 1024 methylation-compress-cx-report: true methylation-conversion: illumina methylation-generate-cytosine-report: true min-predicted-output-gb: 200 mrd-blocklist:  mrd-counts: true mrd-disregard-mnv: true mrd-disregard-repeats:  mrd-fac-alpha: 1.05 mrd-filter-discordant-strands: true mrd-germline-filter: true mrd-include-noise-probes: true mrd-iothreads: 16 mrd-left-ignore: 3 mrd-max-alpha: 1 mrd-max-coverage: 100 mrd-max-dist: 5000 mrd-max-missmatch: 3 mrd-min-align-quality: 60 mrd-min-alpha: 5e-06 mrd-min-average-phred: 20 mrd-min-cov-frac: 0.333333 mrd-min-coverage: 10 mrd-min-dist: 150 mrd-min-indel-epsilon: 3e-06 mrd-min-mnv-epsilon: 5e-07 mrd-min-phred-quality: 60 mrd-min-snv-epsilon: 1e-05 mrd-min-transition-epsilon: 3e-06 mrd-min-xq: 200 mrd-noise-margin: 0 mrd-noise-probes-file:  mrd-p-germline: 0.01 mrd-pgermline: 0.05 mrd-poisson-filter: automatic mrd-probe-factor: 20 mrd-probe-min-frac-informative: 0.9 mrd-probes-file:  mrd-repeat-db:  mrd-restrict-to-autosome: true mrd-right-ignore: 3 mrd-safe-indel-poisson-rate: 1 mrd-safe-paired-reject-rate: 0.5 mrd-safe-phred-reject-rate: 0.057 mrd-safe-strand-reject-rate: 0.0048 mrd-same-trinucleotide: true mrd-score-threshold: 4 mrd-stats-mode: production mrd-variant-types: snv multiplier: 1 no-reset: false output-directory: /staging/for_NovoGene/test/dragen_hsa_taps_20260510/T7_1 output-file-prefix: T7_1 output-format: bam pair-by-name: true pair-suffix-delimiter: / partition-on-compression-bottleneck: false pe-stats-sample-size: 2000000 preserve-map-align-order: false read-trimmers: adapter,fixed-len recordset-memory: 1073741824 ref-dir: /staging/for_NovoGene/test/genome/hsa reg_errors_are_warnings: 0 repeat-genotype-enable: false repeat-genotype-min-anchor-mapq: 60 repeat-genotype-min-baseq: 20 repeat-genotype-min-score: 0.90000000000000002 repeat-genotype-read-depth: 0 repeat-genotype-read-length: 0 repeat-genotype-region-extension-length: 1000 repeat-genotype-skip-unaligned: true repeat-genotype-specs:  rna-cv-min-expression: 0 rna-gf-blast-pairs:  rna-library-type: A rna-mapping-metrics-exclude-chrm: false rna-repeat-genes:  rna-repeat-intervals:  rna_aligner_buffer_size: 50331648 rna_aligner_buffers: 0 rrna-filter-enable: false rrna-filter-mode: 3 rrna-filter-score-bonus-coeff: 0.025000000000000001 rrna-filter-score-bonus-const: 2 s2c_dbam_block_size: 65536 s2c_dbam_pool_size: 32 s2c_decomp_block_size: 262144 s2c_decomp_pool_size: 64 s2c_graph_block_size: 16384 s2c_graph_pool_size: 256 s2c_hmm_block_size: 16384 s2c_hmm_pool_size: 8192 s2c_phase1_packet_size: 16384 s2c_phase2_packet_size: 16384 s2c_smw_block_size: 16384 s2c_smw_pool_size: 2048 s2c_zip_block_size: 65536 s2c_zip_pool_size: 256 soft-read-trimmers: polyg sort_buffer_size: 1048576 stop-at-read: 0 strip-input-qname-suffixes: true sv-filtered-contigs: *_random chrUn_* *_alt HLA-* GL*  trim-adapter-read1: /staging/for_NovoGene/test/read1_adpter.fa trim-adapter-read2: /staging/for_NovoGene/test/read2_adpter.fa trim-disable-mapping: false trim-filter-dummy-len: 10 trim-filter-set-flag: true trim-polya-min-trim: 20 trim-polyg-early-exit-threshold: -500 trim-polyg-g-score-r1-3prime: 15 trim-polyg-g-score-r1-5prime: 0 trim-polyg-g-score-r2-3prime: 15 trim-polyg-g-score-r2-5prime: 0 trim-polyg-kmer-len: 25 trim-polyg-kmer-non-g: 2 trim-polyg-min-trim-r1-3prime: 6 trim-polyg-min-trim-r1-5prime: 6 trim-polyg-min-trim-r2-3prime: 6 trim-polyg-min-trim-r2-5prime: 6 trim-polyx-bases-r1-3prime:  trim-polyx-bases-r1-5prime:  trim-polyx-bases-r2-3prime:  trim-polyx-bases-r2-5prime:  trim-polyx-min-trim-r1-3prime: 20 trim-polyx-min-trim-r1-5prime: 20 trim-polyx-min-trim-r2-3prime: 20 trim-polyx-min-trim-r2-5prime: 20 trim-r1-5prime: 10 trim-r2-5prime: 10 tumor-normal-has-umi: both umi-base-representation-min-ratio: 0.5 umi-correction-scheme: lookup umi-correction-table: umi_correction_table.txt.gz umi-emit-multiplicity: both umi-enable: false umi-enable-contextual-corrections: true umi-enable-probability-model-merging: false umi-enable-shift-corrections: true umi-enable-trimming: true umi-end-mask-length: 0 umi-generate-bam-tags: true umi-generate-error-rate-bam-tags: false umi-masked-base-qual: 1 umi-max-base-quality: 63 umi-max-collision-rate: 1000 umi-max-read-error-rate: 1 umi-mem-throttle-gb: 30 umi-min-consensus-base-quality: 0 umi-min-input-base-quality: 0 umi-min-map-quality: 0 umi-min-reads-per-region: 4096 umi-min-supporting-reads: 1 umi-padding: A umi-preserve-input-tags: true umi-probability-merging-duplex-merging-thres: 1 umi-probability-merging-max-transition-ratio: 100000000 umi-probability-merging-min-isize-freq: 0.001 umi-probability-merging-seq-error: 0.001 umi-probability-merging-simplex-fuzzy-merging-thres: 1 umi-probability-merging-simplex-merging-thres: 1 umi-r1-length: 0 umi-random-merge-factor: 2 umi-read-minority-min-ratio: 0.5 umi-soft-clip-ratio: 0.5 umi-source: qname umi-start-mask-length: 0 umi-stat-estimation-max-fragment-count: 10 umi-stat-estimation-max-fragment-size: 1000 umi-stat-estimation-max-interval-number: 10 umi-stat-estimation-min-probability-unique-fragment: 0.998 umi-stat-estimation-umi-jumping-estimation-method: simplex umi-trim-allowed-mismatches: 1 umi-verbose-metrics: false use-mock-config: false vc-active-only: false vc-decoy-contigs: NC_007605 hs37d5 chrUn_KN707*v1_decoy chrUn_JTFH0100*v1_decoy KN707*.1 JTFH0100*.1 chrEBV CMV HBV HCV* HIV* KSHV HTLV* MCV SV40 HPV*  vc-emit-zero-coverage-intervals: true vc-enable-basecall-filter: false vc-enable-deterministic-run: true vc-enable-hw-hmm: true vc-enable-hw-hmm-dump-receiver-data: false vc-enable-hw-hmm-dump-sender-data: false vc-enable-hw-hmm-dump-worker-data: false vc-enable-hw-smw: true vc-enable-hw-smw-dump-receiver-data: false vc-enable-hw-smw-dump-sender-data: false vc-enable-hw-smw-dump-worker-data: false vc-hw-hmm-timeout: 100000 vc-instruction-set: avx2 vc-limit-genomecov-output: false vc-max-alternate-alleles: 6 vc-max-haps-per-job: 2 vc-sw-cell-width: 16 vc-sw-mode: 0 vd-output-match-log: false watchdog-active-timeout: 600 watchdog-dump-processes: true; watchdog-exit-on-hang: true watchdog-freemem-threshold: 2GB watchdog-idle-timeout: 600 watchdog-max-threads: 8388608 watchdog-poll-interval: 1 watchdog-resources-monitored: THREADS IO MEMORY  num-engines: -1  Aligner.HardClipTags: 1  Aligner.HardClips: 6  Aligner.align-direction: 4  Aligner.aln-en-mask: 15  Aligner.aln-enable: 1  Aligner.aln-min-score: 22  Aligner.backtrace-delay: 8  Aligner.bam-tags-en: 0  Aligner.bed-base-div64: 24421148  Aligner.bed-score-bonus: 0  Aligner.chicken: 0  Aligner.clip-pe-overhang: 0  Aligner.dedup-min-qual: 15  Aligner.disable-lfsr: 0  Aligner.double-clip-pen: 10  Aligner.en-alt-hap-aln: 1  Aligner.en-chimeric-aln: 1  Aligner.en-convex-gaps: 1  Aligner.exon-jump-en: 1  Aligner.filt-clip1-pair: 20  Aligner.filt-clip1-unpr: 18446744073709551611  Aligner.filt-clip2-pair: 5  Aligner.filt-clip2-unpr: 18446744073709551606  Aligner.filt-min-qual: 0  Aligner.fix-overlap-mapq: 0  Aligner.frag-min-score: 14  Aligner.gap-ext-pen: 1  Aligner.gap-open-pen: 6  Aligner.give-pair-score: 0  Aligner.global: 0  Aligner.gumbel-limit: 0  Aligner.haps-base-alloc: 0  Aligner.haps-base-div64: 24421148  Aligner.haps-flags: 0  Aligner.haps-levels: 0  Aligner.hard-clip-tags: 1  Aligner.hard-clips: 6  Aligner.heap-base-div64: 0  Aligner.hw-mapq-max: 250  Aligner.idx-base-div64: 23681112  Aligner.indep-insert-len: 0  Aligner.intr-ann-bonus: 0  Aligner.intr-motif0-pen: 0  Aligner.intr-motif12-pen: 0  Aligner.intr-motif34-pen: 0  Aligner.intr-motif56-pen: 0  Aligner.leftalign-mode: 2  Aligner.link-effort: 0  Aligner.link-fc-x-range: 0  Aligner.link-fc-y-range: 0  Aligner.link-pattern: 0  Aligner.link-radii: 0  Aligner.link-reset: 0  Aligner.link-settings: 0  Aligner.mapq-coeff-scaled: 38912  Aligner.mapq-floor-1snp: 0  Aligner.mapq-min-len: 50  Aligner.mapq-strict-sjs: 0  Aligner.match-23-score: 1  Aligner.match-meth-score: 0  Aligner.match-n-score: 31  Aligner.match-score: 1  Aligner.mate-sep-inv-pen: 8  Aligner.mate-sep-pen-coeff: 95  Aligner.mate-sep-pen-const: 18  Aligner.max-pairs-coeff: 4  Aligner.max-pairs-const: 64  Aligner.max-rescues: 1023  Aligner.max-stitch-olap: 48  Aligner.methyl-aln-mode: 12  Aligner.min-overhang: 6  Aligner.min-overhang-ann: 3  Aligner.min-score-coeff: 0  Aligner.mismatch-pen: 4  Aligner.no-align-score: 18446744073701163008  Aligner.no-ambig-strand: 0  Aligner.no-noncan-motifs: 0  Aligner.no-unclip-score: 1  Aligner.no-unpaired: 0  Aligner.pair-range-log2: 28  Aligner.paired-mate-info: 1  Aligner.pe-max-penalty: 255  Aligner.pop-alt-padding: 64  Aligner.primary-5p: 0  Aligner.ref-base-div64: 0  Aligner.resc-ifpair-len: 48  Aligner.resc-nopair-len: 0  Aligner.rescue-hifreq: 0  Aligner.rescue-kmer-len: 32  Aligner.rescue-max-snps: 7  Aligner.rna-max-insert: 4000000  Aligner.rna-pair-pen-rat: 366  Aligner.rrna-bonus-coeff: 0  Aligner.rrna-bonus-const: 0  Aligner.rrna-mode: 0  Aligner.rrna-ref-id: 0  Aligner.sample-mapq0: 1  Aligner.sec-aligns: 0  Aligner.sec-aligns-hard: 0  Aligner.sec-phred-delta: 0  Aligner.sec-score-delta: 0  Aligner.seed-len-inv: 195  Aligner.split-alt-min-ext: 20  Aligner.split-diffs-amp: 12  Aligner.split-inv-pen: 4  Aligner.split-local-dist: 4294967295  Aligner.split-log2-coeff: 14  Aligner.split-max-pen: 36  Aligner.split-olap-ignore: 16  Aligner.split-open-pen: 8  Aligner.split-secondary: 0  Aligner.steer-delta: 12  Aligner.stitch-skip-bias: 0  Aligner.supp-aligns: 3  Aligner.supp-as-sec: 0  Aligner.supp-min-score-adj: 8  Aligner.sw-all: 0  Aligner.sw-burst-diffs: 1  Aligner.sw-early-max: 1024  Aligner.sw-extra-intvl: 1  Aligner.tlen-5p-to-5p: 0  Aligner.unclip-score: 5  Aligner.unpaired-pen: 206  Aligner.wells-base-div64: 0  Aligner.xs-pair-penalty: 25  Mapper.adapter-detect-0: 2284439564 0  Mapper.adapter-detect-1: 2809932556 0  Mapper.adapter-detect-10: 0 0  Mapper.adapter-detect-11: 0 0  Mapper.adapter-detect-12: 0 0  Mapper.adapter-detect-13: 0 0  Mapper.adapter-detect-14: 0 0  Mapper.adapter-detect-15: 0 0  Mapper.adapter-detect-2: 3533599244 0  Mapper.adapter-detect-3: 870182156 0  Mapper.adapter-detect-4: 0 0  Mapper.adapter-detect-5: 0 0  Mapper.adapter-detect-6: 0 0  Mapper.adapter-detect-7: 0 0  Mapper.adapter-detect-8: 0 0  Mapper.adapter-detect-9: 0 0  Mapper.adapter-min-trim: 4  Mapper.adapter-trim-r1-3p-s0-p0: 2284439586  Mapper.adapter-trim-r1-3p-s0-p1: 1561032977  Mapper.adapter-trim-r1-3p-s0-p2: 1144  Mapper.adapter-trim-r1-3p-s0-p3: 0  Mapper.adapter-trim-r1-3p-s1-p0: 0  Mapper.adapter-trim-r1-3p-s1-p1: 0  Mapper.adapter-trim-r1-3p-s1-p2: 0  Mapper.adapter-trim-r1-3p-s1-p3: 0  Mapper.adapter-trim-r1-3p-s2-p0: 0  Mapper.adapter-trim-r1-3p-s2-p1: 0  Mapper.adapter-trim-r1-3p-s2-p2: 0  Mapper.adapter-trim-r1-3p-s2-p3: 0  Mapper.adapter-trim-r1-3p-s3-p0: 0  Mapper.adapter-trim-r1-3p-s3-p1: 0  Mapper.adapter-trim-r1-3p-s3-p2: 0  Mapper.adapter-trim-r1-3p-s3-p3: 0  Mapper.adapter-trim-r1-3p-s4-p0: 0  Mapper.adapter-trim-r1-3p-s4-p1: 0  Mapper.adapter-trim-r1-3p-s4-p2: 0  Mapper.adapter-trim-r1-3p-s4-p3: 0  Mapper.adapter-trim-r1-3p-s5-p0: 0  Mapper.adapter-trim-r1-3p-s5-p1: 0  Mapper.adapter-trim-r1-3p-s5-p2: 0  Mapper.adapter-trim-r1-3p-s5-p3: 0  Mapper.adapter-trim-r1-3p-s6-p0: 0  Mapper.adapter-trim-r1-3p-s6-p1: 0  Mapper.adapter-trim-r1-3p-s6-p2: 0  Mapper.adapter-trim-r1-3p-s6-p3: 0  Mapper.adapter-trim-r1-3p-s7-p0: 0  Mapper.adapter-trim-r1-3p-s7-p1: 0  Mapper.adapter-trim-r1-3p-s7-p2: 0  Mapper.adapter-trim-r1-3p-s7-p3: 0  Mapper.adapter-trim-r1-5p-s0-p0: 0  Mapper.adapter-trim-r1-5p-s0-p1: 0  Mapper.adapter-trim-r1-5p-s0-p2: 0  Mapper.adapter-trim-r1-5p-s0-p3: 0  Mapper.adapter-trim-r1-5p-s1-p0: 0  Mapper.adapter-trim-r1-5p-s1-p1: 0  Mapper.adapter-trim-r1-5p-s1-p2: 0  Mapper.adapter-trim-r1-5p-s1-p3: 0  Mapper.adapter-trim-r1-5p-s2-p0: 0  Mapper.adapter-trim-r1-5p-s2-p1: 0  Mapper.adapter-trim-r1-5p-s2-p2: 0  Mapper.adapter-trim-r1-5p-s2-p3: 0  Mapper.adapter-trim-r1-5p-s3-p0: 0  Mapper.adapter-trim-r1-5p-s3-p1: 0  Mapper.adapter-trim-r1-5p-s3-p2: 0  Mapper.adapter-trim-r1-5p-s3-p3: 0  Mapper.adapter-trim-r1-5p-s4-p0: 0  Mapper.adapter-trim-r1-5p-s4-p1: 0  Mapper.adapter-trim-r1-5p-s4-p2: 0  Mapper.adapter-trim-r1-5p-s4-p3: 0  Mapper.adapter-trim-r1-5p-s5-p0: 0  Mapper.adapter-trim-r1-5p-s5-p1: 0  Mapper.adapter-trim-r1-5p-s5-p2: 0  Mapper.adapter-trim-r1-5p-s5-p3: 0  Mapper.adapter-trim-r1-5p-s6-p0: 0  Mapper.adapter-trim-r1-5p-s6-p1: 0  Mapper.adapter-trim-r1-5p-s6-p2: 0  Mapper.adapter-trim-r1-5p-s6-p3: 0  Mapper.adapter-trim-r1-5p-s7-p0: 0  Mapper.adapter-trim-r1-5p-s7-p1: 0  Mapper.adapter-trim-r1-5p-s7-p2: 0  Mapper.adapter-trim-r1-5p-s7-p3: 0  Mapper.adapter-trim-r2-3p-s0-p0: 2284439585  Mapper.adapter-trim-r2-3p-s0-p1: 2158554745  Mapper.adapter-trim-r2-3p-s0-p2: 952  Mapper.adapter-trim-r2-3p-s0-p3: 0  Mapper.adapter-trim-r2-3p-s1-p0: 0  Mapper.adapter-trim-r2-3p-s1-p1: 0  Mapper.adapter-trim-r2-3p-s1-p2: 0  Mapper.adapter-trim-r2-3p-s1-p3: 0  Mapper.adapter-trim-r2-3p-s2-p0: 0  Mapper.adapter-trim-r2-3p-s2-p1: 0  Mapper.adapter-trim-r2-3p-s2-p2: 0  Mapper.adapter-trim-r2-3p-s2-p3: 0  Mapper.adapter-trim-r2-3p-s3-p0: 0  Mapper.adapter-trim-r2-3p-s3-p1: 0  Mapper.adapter-trim-r2-3p-s3-p2: 0  Mapper.adapter-trim-r2-3p-s3-p3: 0  Mapper.adapter-trim-r2-3p-s4-p0: 0  Mapper.adapter-trim-r2-3p-s4-p1: 0  Mapper.adapter-trim-r2-3p-s4-p2: 0  Mapper.adapter-trim-r2-3p-s4-p3: 0  Mapper.adapter-trim-r2-3p-s5-p0: 0  Mapper.adapter-trim-r2-3p-s5-p1: 0  Mapper.adapter-trim-r2-3p-s5-p2: 0  Mapper.adapter-trim-r2-3p-s5-p3: 0  Mapper.adapter-trim-r2-3p-s6-p0: 0  Mapper.adapter-trim-r2-3p-s6-p1: 0  Mapper.adapter-trim-r2-3p-s6-p2: 0  Mapper.adapter-trim-r2-3p-s6-p3: 0  Mapper.adapter-trim-r2-3p-s7-p0: 0  Mapper.adapter-trim-r2-3p-s7-p1: 0  Mapper.adapter-trim-r2-3p-s7-p2: 0  Mapper.adapter-trim-r2-3p-s7-p3: 0  Mapper.adapter-trim-r2-5p-s0-p0: 0  Mapper.adapter-trim-r2-5p-s0-p1: 0  Mapper.adapter-trim-r2-5p-s0-p2: 0  Mapper.adapter-trim-r2-5p-s0-p3: 0  Mapper.adapter-trim-r2-5p-s1-p0: 0  Mapper.adapter-trim-r2-5p-s1-p1: 0  Mapper.adapter-trim-r2-5p-s1-p2: 0  Mapper.adapter-trim-r2-5p-s1-p3: 0  Mapper.adapter-trim-r2-5p-s2-p0: 0  Mapper.adapter-trim-r2-5p-s2-p1: 0  Mapper.adapter-trim-r2-5p-s2-p2: 0  Mapper.adapter-trim-r2-5p-s2-p3: 0  Mapper.adapter-trim-r2-5p-s3-p0: 0  Mapper.adapter-trim-r2-5p-s3-p1: 0  Mapper.adapter-trim-r2-5p-s3-p2: 0  Mapper.adapter-trim-r2-5p-s3-p3: 0  Mapper.adapter-trim-r2-5p-s4-p0: 0  Mapper.adapter-trim-r2-5p-s4-p1: 0  Mapper.adapter-trim-r2-5p-s4-p2: 0  Mapper.adapter-trim-r2-5p-s4-p3: 0  Mapper.adapter-trim-r2-5p-s5-p0: 0  Mapper.adapter-trim-r2-5p-s5-p1: 0  Mapper.adapter-trim-r2-5p-s5-p2: 0  Mapper.adapter-trim-r2-5p-s5-p3: 0  Mapper.adapter-trim-r2-5p-s6-p0: 0  Mapper.adapter-trim-r2-5p-s6-p1: 0  Mapper.adapter-trim-r2-5p-s6-p2: 0  Mapper.adapter-trim-r2-5p-s6-p3: 0  Mapper.adapter-trim-r2-5p-s7-p0: 0  Mapper.adapter-trim-r2-5p-s7-p1: 0  Mapper.adapter-trim-r2-5p-s7-p2: 0  Mapper.adapter-trim-r2-5p-s7-p3: 0  Mapper.alt-aware: 0  Mapper.ann-sj-max-indel: 10  Mapper.burp-delay-log2: 18  Mapper.burp-qwords-log2: 16  Mapper.chain-diam-lim: 8  Mapper.chain-filt-ratio: 1024  Mapper.chain-rad-lim: 5  Mapper.pri-crc-poly: 2C991CE6A8DD55  Mapper.sec-crc-poly: 1524CA66E8D39  Mapper.cut-bases: 655370  Mapper.dark-base: 2  Mapper.edit-chain-limit: 29  Mapper.edit-mode: 0  Mapper.edit-pattern: 3  Mapper.edit-period: 15  Mapper.edit-seeds-limit: 12  Mapper.enable-anchors: 0  Mapper.enable-ann-sjs: 0  Mapper.extab-base-div64: 443851548  Mapper.filt-good-qual: 0  Mapper.filter-dummy-len: 10  Mapper.intvl-max-hits: 16  Mapper.intvl-min-chains: 8  Mapper.intvl-sample-hits: 16  Mapper.intvl-seed-length: 60  Mapper.intvl-seed-longer: 8  Mapper.intvl-target-hits: 32  Mapper.map-orientations: 0  Mapper.max-dram-reqs: 0  Mapper.max-hifreq-hits: 16  Mapper.max-intron-bases: 200000  Mapper.max-lowq-bases: 4294967295  Mapper.max-lowq-ratio: 4294967295  Mapper.max-read-len: 4294967295  Mapper.max-seed-chains: 511  Mapper.max-seed-freq: 16  Mapper.max-splice-gap: 150  Mapper.max-splice-olap: 16  Mapper.methyl-map-mode: 5  Mapper.min-intron-bases: 20  Mapper.min-read-len: 1310740  Mapper.min-trim-bases: 0  Mapper.n-base-qual: 2  Mapper.polyg-early-exit: 4294966796  Mapper.polyg-g-score: 251662080  Mapper.polyg-kmer-len: 25  Mapper.polyg-kmer-non-g: 2  Mapper.polyg-min-trim: 101058054  Mapper.polyx-min-trim: 0  Mapper.polyx-trim-bases: 0  Mapper.pos-bin-gran-sel: 7  Mapper.pri-crc-bits: 54  Mapper.pri-seed-bases: 21  Mapper.qual-cutoff: 4294967295  Mapper.read-edge-seeds: 0  Mapper.reduce-seed-ext: 0  Mapper.ref-alt-seed: 2552436629  Mapper.ref-seed-interval: 19  Mapper.rna-filt-ratio: 25  Mapper.rna-max-covg-gap: 150  Mapper.rna-max-recurs: 65536  Mapper.rna-mode: 0  Mapper.rna-span-log-min: 13  Mapper.sec-crc-bits: 49  Mapper.seed-max-age: 31  Mapper.seed-old-age: 9  Mapper.seed-pattern: 1  Mapper.seed-pattern1: 0  Mapper.seed-pattern2: 0  Mapper.seed-pattern3: 0  Mapper.seed-period: 2  Mapper.seed-slen-thresh: 0  Mapper.sjs-base-div64: 24421148  Mapper.splice-olap-adj: 4  Mapper.stats-source-sel: 0  Mapper.table-base-div64: 24421148  Mapper.table-size-64ths: 50  Mapper.trace-mode: 0  Mapper.trace-offset: 0  Mapper.trace-read-id: 0  Mapper.trim-flags: 256  Mapper.trim-steps: 4294963459  Mapper.trim-steps-soft: 2 
@PG	ID:samtools	PN:samtools	PP: DRAGEN SW build	VN:1.13	CL:samtools view -H T7_1.bam


############################################################################

samtools view -H T7_2.bam 
@HD	VN:1.4	SO:coordinate
@SQ	SN:1	LN:248956422
@SQ	SN:10	LN:133797422
@SQ	SN:11	LN:135086622
@SQ	SN:12	LN:133275309
@SQ	SN:13	LN:114364328
@SQ	SN:14	LN:107043718
@SQ	SN:15	LN:101991189
@SQ	SN:16	LN:90338345
@SQ	SN:17	LN:83257441
@SQ	SN:18	LN:80373285
@SQ	SN:19	LN:58617616
@SQ	SN:2	LN:242193529
@SQ	SN:20	LN:64444167
@SQ	SN:21	LN:46709983
@SQ	SN:22	LN:50818468
@SQ	SN:3	LN:198295559
@SQ	SN:4	LN:190214555
@SQ	SN:5	LN:181538259
@SQ	SN:6	LN:170805979
@SQ	SN:7	LN:159345973
@SQ	SN:8	LN:145138636
@SQ	SN:9	LN:138394717
@SQ	SN:MT	LN:16569
@SQ	SN:X	LN:156040895
@SQ	SN:Y	LN:57227415
@SQ	SN:KI270728.1	LN:1872759
@SQ	SN:KI270727.1	LN:448248
@SQ	SN:KI270442.1	LN:392061
@SQ	SN:KI270729.1	LN:280839
@SQ	SN:GL000225.1	LN:211173
@SQ	SN:KI270743.1	LN:210658
@SQ	SN:GL000008.2	LN:209709
@SQ	SN:GL000009.2	LN:201709
@SQ	SN:KI270747.1	LN:198735
@SQ	SN:KI270722.1	LN:194050
@SQ	SN:GL000194.1	LN:191469
@SQ	SN:KI270742.1	LN:186739
@SQ	SN:GL000205.2	LN:185591
@SQ	SN:GL000195.1	LN:182896
@SQ	SN:KI270736.1	LN:181920
@SQ	SN:KI270733.1	LN:179772
@SQ	SN:GL000224.1	LN:179693
@SQ	SN:GL000219.1	LN:179198
@SQ	SN:KI270719.1	LN:176845
@SQ	SN:GL000216.2	LN:176608
@SQ	SN:KI270712.1	LN:176043
@SQ	SN:KI270706.1	LN:175055
@SQ	SN:KI270725.1	LN:172810
@SQ	SN:KI270744.1	LN:168472
@SQ	SN:KI270734.1	LN:165050
@SQ	SN:GL000213.1	LN:164239
@SQ	SN:GL000220.1	LN:161802
@SQ	SN:KI270715.1	LN:161471
@SQ	SN:GL000218.1	LN:161147
@SQ	SN:KI270749.1	LN:158759
@SQ	SN:KI270741.1	LN:157432
@SQ	SN:GL000221.1	LN:155397
@SQ	SN:KI270716.1	LN:153799
@SQ	SN:KI270731.1	LN:150754
@SQ	SN:KI270751.1	LN:150742
@SQ	SN:KI270750.1	LN:148850
@SQ	SN:KI270519.1	LN:138126
@SQ	SN:GL000214.1	LN:137718
@SQ	SN:KI270708.1	LN:127682
@SQ	SN:KI270730.1	LN:112551
@SQ	SN:KI270438.1	LN:112505
@SQ	SN:KI270737.1	LN:103838
@SQ	SN:KI270721.1	LN:100316
@SQ	SN:KI270738.1	LN:99375
@SQ	SN:KI270748.1	LN:93321
@SQ	SN:KI270435.1	LN:92983
@SQ	SN:GL000208.1	LN:92689
@SQ	SN:KI270538.1	LN:91309
@SQ	SN:KI270756.1	LN:79590
@SQ	SN:KI270739.1	LN:73985
@SQ	SN:KI270757.1	LN:71251
@SQ	SN:KI270709.1	LN:66860
@SQ	SN:KI270746.1	LN:66486
@SQ	SN:KI270753.1	LN:62944
@SQ	SN:KI270589.1	LN:44474
@SQ	SN:KI270726.1	LN:43739
@SQ	SN:KI270735.1	LN:42811
@SQ	SN:KI270711.1	LN:42210
@SQ	SN:KI270745.1	LN:41891
@SQ	SN:KI270714.1	LN:41717
@SQ	SN:KI270732.1	LN:41543
@SQ	SN:KI270713.1	LN:40745
@SQ	SN:KI270754.1	LN:40191
@SQ	SN:KI270710.1	LN:40176
@SQ	SN:KI270717.1	LN:40062
@SQ	SN:KI270724.1	LN:39555
@SQ	SN:KI270720.1	LN:39050
@SQ	SN:KI270723.1	LN:38115
@SQ	SN:KI270718.1	LN:38054
@SQ	SN:KI270317.1	LN:37690
@SQ	SN:KI270740.1	LN:37240
@SQ	SN:KI270755.1	LN:36723
@SQ	SN:KI270707.1	LN:32032
@SQ	SN:KI270579.1	LN:31033
@SQ	SN:KI270752.1	LN:27745
@SQ	SN:KI270512.1	LN:22689
@SQ	SN:KI270322.1	LN:21476
@SQ	SN:GL000226.1	LN:15008
@SQ	SN:KI270311.1	LN:12399
@SQ	SN:KI270366.1	LN:8320
@SQ	SN:KI270511.1	LN:8127
@SQ	SN:KI270448.1	LN:7992
@SQ	SN:KI270521.1	LN:7642
@SQ	SN:KI270581.1	LN:7046
@SQ	SN:KI270582.1	LN:6504
@SQ	SN:KI270515.1	LN:6361
@SQ	SN:KI270588.1	LN:6158
@SQ	SN:KI270591.1	LN:5796
@SQ	SN:KI270522.1	LN:5674
@SQ	SN:KI270507.1	LN:5353
@SQ	SN:KI270590.1	LN:4685
@SQ	SN:KI270584.1	LN:4513
@SQ	SN:KI270320.1	LN:4416
@SQ	SN:KI270382.1	LN:4215
@SQ	SN:KI270468.1	LN:4055
@SQ	SN:KI270467.1	LN:3920
@SQ	SN:KI270362.1	LN:3530
@SQ	SN:KI270517.1	LN:3253
@SQ	SN:KI270593.1	LN:3041
@SQ	SN:KI270528.1	LN:2983
@SQ	SN:KI270587.1	LN:2969
@SQ	SN:KI270364.1	LN:2855
@SQ	SN:KI270371.1	LN:2805
@SQ	SN:KI270333.1	LN:2699
@SQ	SN:KI270374.1	LN:2656
@SQ	SN:KI270411.1	LN:2646
@SQ	SN:KI270414.1	LN:2489
@SQ	SN:KI270510.1	LN:2415
@SQ	SN:KI270390.1	LN:2387
@SQ	SN:KI270375.1	LN:2378
@SQ	SN:KI270420.1	LN:2321
@SQ	SN:KI270509.1	LN:2318
@SQ	SN:KI270315.1	LN:2276
@SQ	SN:KI270302.1	LN:2274
@SQ	SN:KI270518.1	LN:2186
@SQ	SN:KI270530.1	LN:2168
@SQ	SN:KI270304.1	LN:2165
@SQ	SN:KI270418.1	LN:2145
@SQ	SN:KI270424.1	LN:2140
@SQ	SN:KI270417.1	LN:2043
@SQ	SN:KI270508.1	LN:1951
@SQ	SN:KI270303.1	LN:1942
@SQ	SN:KI270381.1	LN:1930
@SQ	SN:KI270529.1	LN:1899
@SQ	SN:KI270425.1	LN:1884
@SQ	SN:KI270396.1	LN:1880
@SQ	SN:KI270363.1	LN:1803
@SQ	SN:KI270386.1	LN:1788
@SQ	SN:KI270465.1	LN:1774
@SQ	SN:KI270383.1	LN:1750
@SQ	SN:KI270384.1	LN:1658
@SQ	SN:KI270330.1	LN:1652
@SQ	SN:KI270372.1	LN:1650
@SQ	SN:KI270548.1	LN:1599
@SQ	SN:KI270580.1	LN:1553
@SQ	SN:KI270387.1	LN:1537
@SQ	SN:KI270391.1	LN:1484
@SQ	SN:KI270305.1	LN:1472
@SQ	SN:KI270373.1	LN:1451
@SQ	SN:KI270422.1	LN:1445
@SQ	SN:KI270316.1	LN:1444
@SQ	SN:KI270340.1	LN:1428
@SQ	SN:KI270338.1	LN:1428
@SQ	SN:KI270583.1	LN:1400
@SQ	SN:KI270334.1	LN:1368
@SQ	SN:KI270429.1	LN:1361
@SQ	SN:KI270393.1	LN:1308
@SQ	SN:KI270516.1	LN:1300
@SQ	SN:KI270389.1	LN:1298
@SQ	SN:KI270466.1	LN:1233
@SQ	SN:KI270388.1	LN:1216
@SQ	SN:KI270544.1	LN:1202
@SQ	SN:KI270310.1	LN:1201
@SQ	SN:KI270412.1	LN:1179
@SQ	SN:KI270395.1	LN:1143
@SQ	SN:KI270376.1	LN:1136
@SQ	SN:KI270337.1	LN:1121
@SQ	SN:KI270335.1	LN:1048
@SQ	SN:KI270378.1	LN:1048
@SQ	SN:KI270379.1	LN:1045
@SQ	SN:KI270329.1	LN:1040
@SQ	SN:KI270419.1	LN:1029
@SQ	SN:KI270336.1	LN:1026
@SQ	SN:KI270312.1	LN:998
@SQ	SN:KI270539.1	LN:993
@SQ	SN:KI270385.1	LN:990
@SQ	SN:KI270423.1	LN:981
@SQ	SN:KI270392.1	LN:971
@SQ	SN:KI270394.1	LN:970
@RG	ID:T7_2	LB:UnknownLibrary	SM:T7_2
@PG	ID: Hash Table Build	VN: 00.000.000.4.5.4-hv-12	CL: /opt/dragen/4.5.4/bin/dragen -f --build-hash-table true --ht-methylated-combined true --ht-build-rna-hashtable true --ht-methylated-cg=true --enable-cnv true --ht-reference /staging/for_NovoGene/test/genome/hsa/hsa.fa --output-directory /staging/for_NovoGene/test/genome/hsa	DS: digest_type: 1 digest: 0x37F14E14 ref_digest: 0xFE033EB ref_index_digest: 0xD4341C36 hash_digest: 0x8E531E67 pop_alt_liftover_digest: 0x0
@PG	ID: DRAGEN HW build	VN: 18101306
@PG	ID: DRAGEN SW build	VN: 07.031.818.4.5.4	CL: /opt/dragen/4.5.4/bin/dragen -f --ref-dir /staging/for_NovoGene/test/genome/hsa --intermediate-results-dir /staging/for_NovoGene/test/dragen_hsa_taps_20260510/T7_2/tmp --output-directory /staging/for_NovoGene/test/dragen_hsa_taps_20260510/T7_2 --output-file-prefix T7_2 --fastq-list /TJPROJ5/EPI/Projects/TAPS_test/X101FY26012117-Z02-20260507/T7_2/fastq_list_T7_2.csv --fastq-list-sample-id T7_2 --enable-map-align true --enable-map-align-output true --enable-sort true --enable-duplicate-marking true --methylation-conversion illumina --methylation-generate-cytosine-report true --methylation-compress-cx-report true --enable-variant-caller true --enable-sv true --read-trimmers adapter,fixed-len --trim-r1-5prime 10 --trim-r2-5prime 10 --trim-adapter-read1 /staging/for_NovoGene/test/read1_adpter.fa --trim-adapter-read2 /staging/for_NovoGene/test/read2_adpter.fa --enable-cnv true --cnv-enable-self-normalization true	DS: Aligner.align-direction: 4 Aligner.aln-en-mask: 15 Aligner.aln-enable: 1 Aligner.anchored-mapq-coeff: 152 Aligner.backtrace-delay: 8 Aligner.bam-tags-en: 0 Aligner.bed-score-bonus: 0 Aligner.chicken: 0 Aligner.dedup-min-qual: 15 Aligner.disable-lfsr: 0 Aligner.en-alt-hap-aln: 1 Aligner.en-chimeric-aln: 1 Aligner.exon-jump-en: 1 Aligner.filt-clip1-pair: 20 Aligner.filt-clip1-unpr: -5 Aligner.filt-clip2-pair: 5 Aligner.filt-clip2-unpr: -10 Aligner.filt-min-qual: 0 Aligner.fix-overlap-mapq: 0 Aligner.gap-ext-pen: 1 Aligner.gap-open-pen: 6 Aligner.global: 0 Aligner.hard-clip-tags: 1 Aligner.hard-clips: 6 Aligner.hw-mapq-max: 250 Aligner.leftalign-mode: 2 Aligner.mapq-coeff: 152 Aligner.mapq-floor-1snp: 0 Aligner.mapq-max: 60 Aligner.mapq-min-len: 50 Aligner.mapq-strict-sjs: 0 Aligner.match-23-score: 1 Aligner.match-meth-score: 0 Aligner.match-score: 1 Aligner.max-pairs-coeff: 4 Aligner.max-pairs-const: 64 Aligner.max-rescues: 1023 Aligner.max-stitch-olap: 48 Aligner.min-overhang: 6 Aligner.min-overhang-ann: 3 Aligner.min-score-coeff: 0.0 Aligner.mismatch-pen: 4 Aligner.no-align-score: -8388608 Aligner.no-ambig-strand: 0 Aligner.no-noncan-motifs: 0 Aligner.no-unclip-score: 1 Aligner.no-unpaired: 0 Aligner.paired-mate-info: 1 Aligner.pe-max-penalty: 255 Aligner.pe-orientation: 0 Aligner.pe-sample-max-insert: 65535 Aligner.pop-alt-padding: 64 Aligner.primary-5p: 0 Aligner.resc-ifpair-len: 48 Aligner.resc-nopair-len: 0 Aligner.rescue-ceil-factor: 3 Aligner.rescue-hifreq: 0 Aligner.rescue-kmer-len: 32 Aligner.rescue-max-snps: 7 Aligner.rna-max-insert: 4000000 Aligner.rna-pair-pen-rat: 5.71875 Aligner.sample-mapq0: 1 Aligner.sec-aligns: 0 Aligner.sec-aligns-hard: 0 Aligner.sec-phred-delta: 0 Aligner.sec-score-delta: 0 Aligner.split-alt-min-ext: 20 Aligner.split-local-dist: 4294967295 Aligner.split-secondary: 0 Aligner.supp-aligns: 3 Aligner.supp-as-sec: 0 Aligner.sw-all: 0 Aligner.sw-burst-diffs: 1 Aligner.sw-early-max: 1024 Aligner.sw-extra-intvl: 1 Aligner.tlen-5p-to-5p: 0 Aligner.unclip-score: 5 Aligner.xs-pair-penalty: 25 Mapper.ann-sj-max-indel: 10 Mapper.burp-delay-log2: 18 Mapper.burp-qwords-log2: 16 Mapper.chain-diam-lim: 8 Mapper.chain-rad-lim: 5 Mapper.dark-base: 2 Mapper.edit-chain-limit: 29 Mapper.edit-mode: 0 Mapper.edit-read-len: 100 Mapper.edit-seed-num: 6 Mapper.filt-good-qual: 0 Mapper.filter-len-ratio: 4 Mapper.intvl-max-hits: 16 Mapper.intvl-min-chains: 8 Mapper.intvl-sample-hits: 16 Mapper.intvl-seed-length: 60 Mapper.intvl-seed-longer: 8 Mapper.intvl-target-hits: 32 Mapper.map-orientations: 0 Mapper.max-dram-reqs: 0 Mapper.max-hifreq-hits: 16 Mapper.max-intron-bases: 200000 Mapper.max-lowq-bases: 4294967295 Mapper.max-lowq-ratio: 4294967295 Mapper.max-seed-chains: 511 Mapper.max-seed-freq: 16 Mapper.max-splice-gap: 150 Mapper.max-splice-olap: 16 Mapper.min-intron-bases: 20 Mapper.n-base-qual: 2 Mapper.reduce-seed-ext: 0 Mapper.rna-filt-ratio: 25 Mapper.rna-max-covg-gap: 150 Mapper.rna-max-recurs: 65536 Mapper.rna-span-log-min: 13 Mapper.seed-max-age: 31 Mapper.seed-old-age: 9 Mapper.splice-olap-adj: 4 Mapper.stats-source-sel: 0 Mapper.trace-mode: 0 Mapper.trace-offset: 0 Mapper.trace-read-id: 0 append-read-index-to-name: false assert-valid-cigar: false bam2dbam-threads: 12 binner-use-odirect: true c2s_aligner_packet_size: 524288 c2s_aligner_pool_size: 64 c2s_decomp_packet_size: 1048576 c2s_decomp_pool_size: 64 c2s_graph_packet_size: 65536 c2s_graph_pool_size: 512 c2s_hmm_packet_size: 4096 c2s_hmm_pool_size: 128 c2s_smw_packet_size: 4096 c2s_smw_pool_size: 128 c2s_zip_block_size: 65536 c2s_zip_pool_size: 256 cnv-enable-self-normalization: true combine-samples-by-name: false credentials-1:  credentials-2:  credentials-3:  dbam2bam_threads: 8 debug: 0 disable_reg_validation: 0 distinct-dbam-input-format: true dump-hang-diag-first: true dump-map-align-registers: 0 dump_config: 0 dump_registers: 0 dupmark-version: hash echo_aligner_log: 0 echo_general_log: 0 echo_mapper_log: 0 enable-auto-multifile: true enable-cnv: true enable-deterministic-sort: true enable-duplicate-marking: true enable-gis: false enable-hang-diag: true enable-hla: false enable-http-server: false enable-map-align: true enable-map-align-output: true enable-mrd: false enable-positional-collapsing: false enable-pstack: true enable-public-bitstream: false enable-rna-quantification: false enable-sampling: true enable-single-cell-rna: false enable-sort: true enable-spin: false enable-sv: true enable-umi-stat-estimator: false enable-variant-caller: true enable-variant-deduplication: false enable-vcf-indexing: true enable-watchdog: true enable-write-input-dbam: false evict_all_intermediate_results: false fastq-list: /TJPROJ5/EPI/Projects/TAPS_test/X101FY26012117-Z02-20260507/T7_2/fastq_list_T7_2.csv fastq-list-sample-id: T7_2 fastq-n-quality: 2 fastq-offset: 33 fastq2dbam_ratio: 2 fastq_block_size: 1048576 fastq_pool_size: 4 fastqc-adapter-file: adapter_sequences.fasta fastqc-granularity: 7 fastqc-only: false filter-flags-from-output: 0 force:  gc-metrics-cover-percent: 75 gc-metrics-enable: false gc-metrics-num-bins: 5 gc-metrics-only-covered: false gc-metrics-window-size: 100 generate-en-tags: false generate-xq-tags: true generate-zs-tags: false gis-annotate-tso-bed-in:  gis-annotate-tso-cnv: false gis-annotate-tso-cnv-in:  gis-annotate-tso-genes: false gis-genome-abcn: false gis-hmm-Z: 19 gis-input-dialect: bam gis-input-list:  gis-is-tumor: true gis-max-noise-frac: 0.03 gis-min-align-quality: 30 gis-min-coverage-hrd: 1 gis-min-coverage-snp: 40 gis-min-coverage-tso: 1 gis-min-phred-score: 30 gis-nev: 15 gis-pon: /opt/dragen/4.5.4/resources/guli_apps/PhenoHRD/pon.json.gz gis-print-lb: true gis-print-lr: true gis-print-vaf: true gis-probes: /opt/dragen/4.5.4/resources/guli_apps/PhenoHRD/Probes.vcf.gz gis-qc-maxBAlleleNoise: 0.08 gis-qc-maxBAlleleRatio: 0.85 gis-qc-min50x: 50 gis-qc-mode: illumina gis-threads: 8 ht-anchor-bin-bits: 0 ht-cost-coeff-seed-freq: 0.5 ht-cost-coeff-seed-len: 1 ht-cost-penalty: 0 ht-cost-penalty-incr: 0.69999999999999996 ht-crc-extended: 0 ht-crc-primary: 0 ht-dump-int-params: 0 ht-ext-rec-cost: 4 ht-ext-table-alloc: 0 ht-max-dec-factor: 1 ht-max-ext-incr: 12 ht-max-ext-seed-len: 0 ht-max-seed-freq: 16 ht-max-seed-freq-len: 98 ht-max-table-chunks: 0 ht-mem-limit: 0GB ht-methylated-combined: false ht-min-repair-prob: 0.20000000000000001 ht-override-size-check: 0 ht-pri-max-seed-freq: 0 ht-rand-hit-extend: 8 ht-rand-hit-hifreq: 1 ht-ref-seed-interval: 1 ht-repair-strategy: 0 ht-size: 0GB ht-soft-seed-freq-cap: 12 ht-target-seed-freq: 4 ht-test-only: 0 ht-write-hash-bin: 0 http-server-port: 7993 ignore-version-check: false input-qname-suffix-delimiter: / intermediate-results-dir: /staging/for_NovoGene/test/dragen_hsa_taps_20260510/T7_2/tmp linkedreads-correction-table1: linkedreads_corrections_1.txt linkedreads-correction-table2: linkedreads_corrections_2.txt linkedreads-correction-table3: linkedreads_corrections_3.txt linkedreads-enable: false logfile_prefix: /opt/edico/logs/ mapper_cigar: 0 max_bin_size: 943718400 max_ios_inflight: 1024 methylation-compress-cx-report: true methylation-conversion: illumina methylation-generate-cytosine-report: true min-predicted-output-gb: 200 mrd-blocklist:  mrd-counts: true mrd-disregard-mnv: true mrd-disregard-repeats:  mrd-fac-alpha: 1.05 mrd-filter-discordant-strands: true mrd-germline-filter: true mrd-include-noise-probes: true mrd-iothreads: 16 mrd-left-ignore: 3 mrd-max-alpha: 1 mrd-max-coverage: 100 mrd-max-dist: 5000 mrd-max-missmatch: 3 mrd-min-align-quality: 60 mrd-min-alpha: 5e-06 mrd-min-average-phred: 20 mrd-min-cov-frac: 0.333333 mrd-min-coverage: 10 mrd-min-dist: 150 mrd-min-indel-epsilon: 3e-06 mrd-min-mnv-epsilon: 5e-07 mrd-min-phred-quality: 60 mrd-min-snv-epsilon: 1e-05 mrd-min-transition-epsilon: 3e-06 mrd-min-xq: 200 mrd-noise-margin: 0 mrd-noise-probes-file:  mrd-p-germline: 0.01 mrd-pgermline: 0.05 mrd-poisson-filter: automatic mrd-probe-factor: 20 mrd-probe-min-frac-informative: 0.9 mrd-probes-file:  mrd-repeat-db:  mrd-restrict-to-autosome: true mrd-right-ignore: 3 mrd-safe-indel-poisson-rate: 1 mrd-safe-paired-reject-rate: 0.5 mrd-safe-phred-reject-rate: 0.057 mrd-safe-strand-reject-rate: 0.0048 mrd-same-trinucleotide: true mrd-score-threshold: 4 mrd-stats-mode: production mrd-variant-types: snv multiplier: 1 no-reset: false output-directory: /staging/for_NovoGene/test/dragen_hsa_taps_20260510/T7_2 output-file-prefix: T7_2 output-format: bam pair-by-name: true pair-suffix-delimiter: / partition-on-compression-bottleneck: false pe-stats-sample-size: 2000000 preserve-map-align-order: false read-trimmers: adapter,fixed-len recordset-memory: 1073741824 ref-dir: /staging/for_NovoGene/test/genome/hsa reg_errors_are_warnings: 0 repeat-genotype-enable: false repeat-genotype-min-anchor-mapq: 60 repeat-genotype-min-baseq: 20 repeat-genotype-min-score: 0.90000000000000002 repeat-genotype-read-depth: 0 repeat-genotype-read-length: 0 repeat-genotype-region-extension-length: 1000 repeat-genotype-skip-unaligned: true repeat-genotype-specs:  rna-cv-min-expression: 0 rna-gf-blast-pairs:  rna-library-type: A rna-mapping-metrics-exclude-chrm: false rna-repeat-genes:  rna-repeat-intervals:  rna_aligner_buffer_size: 50331648 rna_aligner_buffers: 0 rrna-filter-enable: false rrna-filter-mode: 3 rrna-filter-score-bonus-coeff: 0.025000000000000001 rrna-filter-score-bonus-const: 2 s2c_dbam_block_size: 65536 s2c_dbam_pool_size: 32 s2c_decomp_block_size: 262144 s2c_decomp_pool_size: 64 s2c_graph_block_size: 16384 s2c_graph_pool_size: 256 s2c_hmm_block_size: 16384 s2c_hmm_pool_size: 8192 s2c_phase1_packet_size: 16384 s2c_phase2_packet_size: 16384 s2c_smw_block_size: 16384 s2c_smw_pool_size: 2048 s2c_zip_block_size: 65536 s2c_zip_pool_size: 256 soft-read-trimmers: polyg sort_buffer_size: 1048576 stop-at-read: 0 strip-input-qname-suffixes: true sv-filtered-contigs: *_random chrUn_* *_alt HLA-* GL*  trim-adapter-read1: /staging/for_NovoGene/test/read1_adpter.fa trim-adapter-read2: /staging/for_NovoGene/test/read2_adpter.fa trim-disable-mapping: false trim-filter-dummy-len: 10 trim-filter-set-flag: true trim-polya-min-trim: 20 trim-polyg-early-exit-threshold: -500 trim-polyg-g-score-r1-3prime: 15 trim-polyg-g-score-r1-5prime: 0 trim-polyg-g-score-r2-3prime: 15 trim-polyg-g-score-r2-5prime: 0 trim-polyg-kmer-len: 25 trim-polyg-kmer-non-g: 2 trim-polyg-min-trim-r1-3prime: 6 trim-polyg-min-trim-r1-5prime: 6 trim-polyg-min-trim-r2-3prime: 6 trim-polyg-min-trim-r2-5prime: 6 trim-polyx-bases-r1-3prime:  trim-polyx-bases-r1-5prime:  trim-polyx-bases-r2-3prime:  trim-polyx-bases-r2-5prime:  trim-polyx-min-trim-r1-3prime: 20 trim-polyx-min-trim-r1-5prime: 20 trim-polyx-min-trim-r2-3prime: 20 trim-polyx-min-trim-r2-5prime: 20 trim-r1-5prime: 10 trim-r2-5prime: 10 tumor-normal-has-umi: both umi-base-representation-min-ratio: 0.5 umi-correction-scheme: lookup umi-correction-table: umi_correction_table.txt.gz umi-emit-multiplicity: both umi-enable: false umi-enable-contextual-corrections: true umi-enable-probability-model-merging: false umi-enable-shift-corrections: true umi-enable-trimming: true umi-end-mask-length: 0 umi-generate-bam-tags: true umi-generate-error-rate-bam-tags: false umi-masked-base-qual: 1 umi-max-base-quality: 63 umi-max-collision-rate: 1000 umi-max-read-error-rate: 1 umi-mem-throttle-gb: 30 umi-min-consensus-base-quality: 0 umi-min-input-base-quality: 0 umi-min-map-quality: 0 umi-min-reads-per-region: 4096 umi-min-supporting-reads: 1 umi-padding: A umi-preserve-input-tags: true umi-probability-merging-duplex-merging-thres: 1 umi-probability-merging-max-transition-ratio: 100000000 umi-probability-merging-min-isize-freq: 0.001 umi-probability-merging-seq-error: 0.001 umi-probability-merging-simplex-fuzzy-merging-thres: 1 umi-probability-merging-simplex-merging-thres: 1 umi-r1-length: 0 umi-random-merge-factor: 2 umi-read-minority-min-ratio: 0.5 umi-soft-clip-ratio: 0.5 umi-source: qname umi-start-mask-length: 0 umi-stat-estimation-max-fragment-count: 10 umi-stat-estimation-max-fragment-size: 1000 umi-stat-estimation-max-interval-number: 10 umi-stat-estimation-min-probability-unique-fragment: 0.998 umi-stat-estimation-umi-jumping-estimation-method: simplex umi-trim-allowed-mismatches: 1 umi-verbose-metrics: false use-mock-config: false vc-active-only: false vc-decoy-contigs: NC_007605 hs37d5 chrUn_KN707*v1_decoy chrUn_JTFH0100*v1_decoy KN707*.1 JTFH0100*.1 chrEBV CMV HBV HCV* HIV* KSHV HTLV* MCV SV40 HPV*  vc-emit-zero-coverage-intervals: true vc-enable-basecall-filter: false vc-enable-deterministic-run: true vc-enable-hw-hmm: true vc-enable-hw-hmm-dump-receiver-data: false vc-enable-hw-hmm-dump-sender-data: false vc-enable-hw-hmm-dump-worker-data: false vc-enable-hw-smw: true vc-enable-hw-smw-dump-receiver-data: false vc-enable-hw-smw-dump-sender-data: false vc-enable-hw-smw-dump-worker-data: false vc-hw-hmm-timeout: 100000 vc-instruction-set: avx2 vc-limit-genomecov-output: false vc-max-alternate-alleles: 6 vc-max-haps-per-job: 2 vc-sw-cell-width: 16 vc-sw-mode: 0 vd-output-match-log: false watchdog-active-timeout: 600 watchdog-dump-processes: true; watchdog-exit-on-hang: true watchdog-freemem-threshold: 2GB watchdog-idle-timeout: 600 watchdog-max-threads: 8388608 watchdog-poll-interval: 1 watchdog-resources-monitored: THREADS IO MEMORY  num-engines: -1  Aligner.HardClipTags: 1  Aligner.HardClips: 6  Aligner.align-direction: 4  Aligner.aln-en-mask: 15  Aligner.aln-enable: 1  Aligner.aln-min-score: 22  Aligner.backtrace-delay: 8  Aligner.bam-tags-en: 0  Aligner.bed-base-div64: 24421148  Aligner.bed-score-bonus: 0  Aligner.chicken: 0  Aligner.clip-pe-overhang: 0  Aligner.dedup-min-qual: 15  Aligner.disable-lfsr: 0  Aligner.double-clip-pen: 10  Aligner.en-alt-hap-aln: 1  Aligner.en-chimeric-aln: 1  Aligner.en-convex-gaps: 1  Aligner.exon-jump-en: 1  Aligner.filt-clip1-pair: 20  Aligner.filt-clip1-unpr: 18446744073709551611  Aligner.filt-clip2-pair: 5  Aligner.filt-clip2-unpr: 18446744073709551606  Aligner.filt-min-qual: 0  Aligner.fix-overlap-mapq: 0  Aligner.frag-min-score: 14  Aligner.gap-ext-pen: 1  Aligner.gap-open-pen: 6  Aligner.give-pair-score: 0  Aligner.global: 0  Aligner.gumbel-limit: 0  Aligner.haps-base-alloc: 0  Aligner.haps-base-div64: 24421148  Aligner.haps-flags: 0  Aligner.haps-levels: 0  Aligner.hard-clip-tags: 1  Aligner.hard-clips: 6  Aligner.heap-base-div64: 0  Aligner.hw-mapq-max: 250  Aligner.idx-base-div64: 23681112  Aligner.indep-insert-len: 0  Aligner.intr-ann-bonus: 0  Aligner.intr-motif0-pen: 0  Aligner.intr-motif12-pen: 0  Aligner.intr-motif34-pen: 0  Aligner.intr-motif56-pen: 0  Aligner.leftalign-mode: 2  Aligner.link-effort: 0  Aligner.link-fc-x-range: 0  Aligner.link-fc-y-range: 0  Aligner.link-pattern: 0  Aligner.link-radii: 0  Aligner.link-reset: 0  Aligner.link-settings: 0  Aligner.mapq-coeff-scaled: 38912  Aligner.mapq-floor-1snp: 0  Aligner.mapq-min-len: 50  Aligner.mapq-strict-sjs: 0  Aligner.match-23-score: 1  Aligner.match-meth-score: 0  Aligner.match-n-score: 31  Aligner.match-score: 1  Aligner.mate-sep-inv-pen: 8  Aligner.mate-sep-pen-coeff: 95  Aligner.mate-sep-pen-const: 18  Aligner.max-pairs-coeff: 4  Aligner.max-pairs-const: 64  Aligner.max-rescues: 1023  Aligner.max-stitch-olap: 48  Aligner.methyl-aln-mode: 12  Aligner.min-overhang: 6  Aligner.min-overhang-ann: 3  Aligner.min-score-coeff: 0  Aligner.mismatch-pen: 4  Aligner.no-align-score: 18446744073701163008  Aligner.no-ambig-strand: 0  Aligner.no-noncan-motifs: 0  Aligner.no-unclip-score: 1  Aligner.no-unpaired: 0  Aligner.pair-range-log2: 28  Aligner.paired-mate-info: 1  Aligner.pe-max-penalty: 255  Aligner.pop-alt-padding: 64  Aligner.primary-5p: 0  Aligner.ref-base-div64: 0  Aligner.resc-ifpair-len: 48  Aligner.resc-nopair-len: 0  Aligner.rescue-hifreq: 0  Aligner.rescue-kmer-len: 32  Aligner.rescue-max-snps: 7  Aligner.rna-max-insert: 4000000  Aligner.rna-pair-pen-rat: 366  Aligner.rrna-bonus-coeff: 0  Aligner.rrna-bonus-const: 0  Aligner.rrna-mode: 0  Aligner.rrna-ref-id: 0  Aligner.sample-mapq0: 1  Aligner.sec-aligns: 0  Aligner.sec-aligns-hard: 0  Aligner.sec-phred-delta: 0  Aligner.sec-score-delta: 0  Aligner.seed-len-inv: 195  Aligner.split-alt-min-ext: 20  Aligner.split-diffs-amp: 12  Aligner.split-inv-pen: 4  Aligner.split-local-dist: 4294967295  Aligner.split-log2-coeff: 14  Aligner.split-max-pen: 36  Aligner.split-olap-ignore: 16  Aligner.split-open-pen: 8  Aligner.split-secondary: 0  Aligner.steer-delta: 12  Aligner.stitch-skip-bias: 0  Aligner.supp-aligns: 3  Aligner.supp-as-sec: 0  Aligner.supp-min-score-adj: 8  Aligner.sw-all: 0  Aligner.sw-burst-diffs: 1  Aligner.sw-early-max: 1024  Aligner.sw-extra-intvl: 1  Aligner.tlen-5p-to-5p: 0  Aligner.unclip-score: 5  Aligner.unpaired-pen: 206  Aligner.wells-base-div64: 0  Aligner.xs-pair-penalty: 25  Mapper.adapter-detect-0: 2284439564 0  Mapper.adapter-detect-1: 2809932556 0  Mapper.adapter-detect-10: 0 0  Mapper.adapter-detect-11: 0 0  Mapper.adapter-detect-12: 0 0  Mapper.adapter-detect-13: 0 0  Mapper.adapter-detect-14: 0 0  Mapper.adapter-detect-15: 0 0  Mapper.adapter-detect-2: 3533599244 0  Mapper.adapter-detect-3: 870182156 0  Mapper.adapter-detect-4: 0 0  Mapper.adapter-detect-5: 0 0  Mapper.adapter-detect-6: 0 0  Mapper.adapter-detect-7: 0 0  Mapper.adapter-detect-8: 0 0  Mapper.adapter-detect-9: 0 0  Mapper.adapter-min-trim: 4  Mapper.adapter-trim-r1-3p-s0-p0: 2284439586  Mapper.adapter-trim-r1-3p-s0-p1: 1561032977  Mapper.adapter-trim-r1-3p-s0-p2: 1144  Mapper.adapter-trim-r1-3p-s0-p3: 0  Mapper.adapter-trim-r1-3p-s1-p0: 0  Mapper.adapter-trim-r1-3p-s1-p1: 0  Mapper.adapter-trim-r1-3p-s1-p2: 0  Mapper.adapter-trim-r1-3p-s1-p3: 0  Mapper.adapter-trim-r1-3p-s2-p0: 0  Mapper.adapter-trim-r1-3p-s2-p1: 0  Mapper.adapter-trim-r1-3p-s2-p2: 0  Mapper.adapter-trim-r1-3p-s2-p3: 0  Mapper.adapter-trim-r1-3p-s3-p0: 0  Mapper.adapter-trim-r1-3p-s3-p1: 0  Mapper.adapter-trim-r1-3p-s3-p2: 0  Mapper.adapter-trim-r1-3p-s3-p3: 0  Mapper.adapter-trim-r1-3p-s4-p0: 0  Mapper.adapter-trim-r1-3p-s4-p1: 0  Mapper.adapter-trim-r1-3p-s4-p2: 0  Mapper.adapter-trim-r1-3p-s4-p3: 0  Mapper.adapter-trim-r1-3p-s5-p0: 0  Mapper.adapter-trim-r1-3p-s5-p1: 0  Mapper.adapter-trim-r1-3p-s5-p2: 0  Mapper.adapter-trim-r1-3p-s5-p3: 0  Mapper.adapter-trim-r1-3p-s6-p0: 0  Mapper.adapter-trim-r1-3p-s6-p1: 0  Mapper.adapter-trim-r1-3p-s6-p2: 0  Mapper.adapter-trim-r1-3p-s6-p3: 0  Mapper.adapter-trim-r1-3p-s7-p0: 0  Mapper.adapter-trim-r1-3p-s7-p1: 0  Mapper.adapter-trim-r1-3p-s7-p2: 0  Mapper.adapter-trim-r1-3p-s7-p3: 0  Mapper.adapter-trim-r1-5p-s0-p0: 0  Mapper.adapter-trim-r1-5p-s0-p1: 0  Mapper.adapter-trim-r1-5p-s0-p2: 0  Mapper.adapter-trim-r1-5p-s0-p3: 0  Mapper.adapter-trim-r1-5p-s1-p0: 0  Mapper.adapter-trim-r1-5p-s1-p1: 0  Mapper.adapter-trim-r1-5p-s1-p2: 0  Mapper.adapter-trim-r1-5p-s1-p3: 0  Mapper.adapter-trim-r1-5p-s2-p0: 0  Mapper.adapter-trim-r1-5p-s2-p1: 0  Mapper.adapter-trim-r1-5p-s2-p2: 0  Mapper.adapter-trim-r1-5p-s2-p3: 0  Mapper.adapter-trim-r1-5p-s3-p0: 0  Mapper.adapter-trim-r1-5p-s3-p1: 0  Mapper.adapter-trim-r1-5p-s3-p2: 0  Mapper.adapter-trim-r1-5p-s3-p3: 0  Mapper.adapter-trim-r1-5p-s4-p0: 0  Mapper.adapter-trim-r1-5p-s4-p1: 0  Mapper.adapter-trim-r1-5p-s4-p2: 0  Mapper.adapter-trim-r1-5p-s4-p3: 0  Mapper.adapter-trim-r1-5p-s5-p0: 0  Mapper.adapter-trim-r1-5p-s5-p1: 0  Mapper.adapter-trim-r1-5p-s5-p2: 0  Mapper.adapter-trim-r1-5p-s5-p3: 0  Mapper.adapter-trim-r1-5p-s6-p0: 0  Mapper.adapter-trim-r1-5p-s6-p1: 0  Mapper.adapter-trim-r1-5p-s6-p2: 0  Mapper.adapter-trim-r1-5p-s6-p3: 0  Mapper.adapter-trim-r1-5p-s7-p0: 0  Mapper.adapter-trim-r1-5p-s7-p1: 0  Mapper.adapter-trim-r1-5p-s7-p2: 0  Mapper.adapter-trim-r1-5p-s7-p3: 0  Mapper.adapter-trim-r2-3p-s0-p0: 2284439585  Mapper.adapter-trim-r2-3p-s0-p1: 2158554745  Mapper.adapter-trim-r2-3p-s0-p2: 952  Mapper.adapter-trim-r2-3p-s0-p3: 0  Mapper.adapter-trim-r2-3p-s1-p0: 0  Mapper.adapter-trim-r2-3p-s1-p1: 0  Mapper.adapter-trim-r2-3p-s1-p2: 0  Mapper.adapter-trim-r2-3p-s1-p3: 0  Mapper.adapter-trim-r2-3p-s2-p0: 0  Mapper.adapter-trim-r2-3p-s2-p1: 0  Mapper.adapter-trim-r2-3p-s2-p2: 0  Mapper.adapter-trim-r2-3p-s2-p3: 0  Mapper.adapter-trim-r2-3p-s3-p0: 0  Mapper.adapter-trim-r2-3p-s3-p1: 0  Mapper.adapter-trim-r2-3p-s3-p2: 0  Mapper.adapter-trim-r2-3p-s3-p3: 0  Mapper.adapter-trim-r2-3p-s4-p0: 0  Mapper.adapter-trim-r2-3p-s4-p1: 0  Mapper.adapter-trim-r2-3p-s4-p2: 0  Mapper.adapter-trim-r2-3p-s4-p3: 0  Mapper.adapter-trim-r2-3p-s5-p0: 0  Mapper.adapter-trim-r2-3p-s5-p1: 0  Mapper.adapter-trim-r2-3p-s5-p2: 0  Mapper.adapter-trim-r2-3p-s5-p3: 0  Mapper.adapter-trim-r2-3p-s6-p0: 0  Mapper.adapter-trim-r2-3p-s6-p1: 0  Mapper.adapter-trim-r2-3p-s6-p2: 0  Mapper.adapter-trim-r2-3p-s6-p3: 0  Mapper.adapter-trim-r2-3p-s7-p0: 0  Mapper.adapter-trim-r2-3p-s7-p1: 0  Mapper.adapter-trim-r2-3p-s7-p2: 0  Mapper.adapter-trim-r2-3p-s7-p3: 0  Mapper.adapter-trim-r2-5p-s0-p0: 0  Mapper.adapter-trim-r2-5p-s0-p1: 0  Mapper.adapter-trim-r2-5p-s0-p2: 0  Mapper.adapter-trim-r2-5p-s0-p3: 0  Mapper.adapter-trim-r2-5p-s1-p0: 0  Mapper.adapter-trim-r2-5p-s1-p1: 0  Mapper.adapter-trim-r2-5p-s1-p2: 0  Mapper.adapter-trim-r2-5p-s1-p3: 0  Mapper.adapter-trim-r2-5p-s2-p0: 0  Mapper.adapter-trim-r2-5p-s2-p1: 0  Mapper.adapter-trim-r2-5p-s2-p2: 0  Mapper.adapter-trim-r2-5p-s2-p3: 0  Mapper.adapter-trim-r2-5p-s3-p0: 0  Mapper.adapter-trim-r2-5p-s3-p1: 0  Mapper.adapter-trim-r2-5p-s3-p2: 0  Mapper.adapter-trim-r2-5p-s3-p3: 0  Mapper.adapter-trim-r2-5p-s4-p0: 0  Mapper.adapter-trim-r2-5p-s4-p1: 0  Mapper.adapter-trim-r2-5p-s4-p2: 0  Mapper.adapter-trim-r2-5p-s4-p3: 0  Mapper.adapter-trim-r2-5p-s5-p0: 0  Mapper.adapter-trim-r2-5p-s5-p1: 0  Mapper.adapter-trim-r2-5p-s5-p2: 0  Mapper.adapter-trim-r2-5p-s5-p3: 0  Mapper.adapter-trim-r2-5p-s6-p0: 0  Mapper.adapter-trim-r2-5p-s6-p1: 0  Mapper.adapter-trim-r2-5p-s6-p2: 0  Mapper.adapter-trim-r2-5p-s6-p3: 0  Mapper.adapter-trim-r2-5p-s7-p0: 0  Mapper.adapter-trim-r2-5p-s7-p1: 0  Mapper.adapter-trim-r2-5p-s7-p2: 0  Mapper.adapter-trim-r2-5p-s7-p3: 0  Mapper.alt-aware: 0  Mapper.ann-sj-max-indel: 10  Mapper.burp-delay-log2: 18  Mapper.burp-qwords-log2: 16  Mapper.chain-diam-lim: 8  Mapper.chain-filt-ratio: 1024  Mapper.chain-rad-lim: 5  Mapper.pri-crc-poly: 2C991CE6A8DD55  Mapper.sec-crc-poly: 1524CA66E8D39  Mapper.cut-bases: 655370  Mapper.dark-base: 2  Mapper.edit-chain-limit: 29  Mapper.edit-mode: 0  Mapper.edit-pattern: 3  Mapper.edit-period: 15  Mapper.edit-seeds-limit: 12  Mapper.enable-anchors: 0  Mapper.enable-ann-sjs: 0  Mapper.extab-base-div64: 443851548  Mapper.filt-good-qual: 0  Mapper.filter-dummy-len: 10  Mapper.intvl-max-hits: 16  Mapper.intvl-min-chains: 8  Mapper.intvl-sample-hits: 16  Mapper.intvl-seed-length: 60  Mapper.intvl-seed-longer: 8  Mapper.intvl-target-hits: 32  Mapper.map-orientations: 0  Mapper.max-dram-reqs: 0  Mapper.max-hifreq-hits: 16  Mapper.max-intron-bases: 200000  Mapper.max-lowq-bases: 4294967295  Mapper.max-lowq-ratio: 4294967295  Mapper.max-read-len: 4294967295  Mapper.max-seed-chains: 511  Mapper.max-seed-freq: 16  Mapper.max-splice-gap: 150  Mapper.max-splice-olap: 16  Mapper.methyl-map-mode: 5  Mapper.min-intron-bases: 20  Mapper.min-read-len: 1310740  Mapper.min-trim-bases: 0  Mapper.n-base-qual: 2  Mapper.polyg-early-exit: 4294966796  Mapper.polyg-g-score: 251662080  Mapper.polyg-kmer-len: 25  Mapper.polyg-kmer-non-g: 2  Mapper.polyg-min-trim: 101058054  Mapper.polyx-min-trim: 0  Mapper.polyx-trim-bases: 0  Mapper.pos-bin-gran-sel: 7  Mapper.pri-crc-bits: 54  Mapper.pri-seed-bases: 21  Mapper.qual-cutoff: 4294967295  Mapper.read-edge-seeds: 0  Mapper.reduce-seed-ext: 0  Mapper.ref-alt-seed: 2552436629  Mapper.ref-seed-interval: 19  Mapper.rna-filt-ratio: 25  Mapper.rna-max-covg-gap: 150  Mapper.rna-max-recurs: 65536  Mapper.rna-mode: 0  Mapper.rna-span-log-min: 13  Mapper.sec-crc-bits: 49  Mapper.seed-max-age: 31  Mapper.seed-old-age: 9  Mapper.seed-pattern: 1  Mapper.seed-pattern1: 0  Mapper.seed-pattern2: 0  Mapper.seed-pattern3: 0  Mapper.seed-period: 2  Mapper.seed-slen-thresh: 0  Mapper.sjs-base-div64: 24421148  Mapper.splice-olap-adj: 4  Mapper.stats-source-sel: 0  Mapper.table-base-div64: 24421148  Mapper.table-size-64ths: 50  Mapper.trace-mode: 0  Mapper.trace-offset: 0  Mapper.trace-read-id: 0  Mapper.trim-flags: 256  Mapper.trim-steps: 4294963459  Mapper.trim-steps-soft: 2 
@PG	ID:samtools	PN:samtools	PP: DRAGEN SW build	VN:1.13	CL:samtools view -H T7_2.bam


######################################################################################################################################################################

Valores que buscar:
Métrica           	Minimum acceptable  	Good Quality samples
% Mapped reads     	>85%			>95%
% duplicates		<30%			<20%
Depth Coverage 		>10x			>30x
% mapping genome 	>80%			>90%


# Estadísticas generales de alineamiento
samtools flagstat T7_1.bam
502816682 + 106496 in total (QC-passed reads + QC-failed reads)
485939558 + 106496 primary
0 + 0 secondary
16877124 + 0 supplementary
153735876 + 697 duplicates
144368021 + 697 primary duplicates
252886577 + 0 mapped (50.29% : 0.00%)
236009453 + 0 primary mapped (48.57% : 0.00%)
485939558 + 106496 paired in sequencing
242957114 + 65913 read1
242982444 + 40583 read2
224483394 + 0 properly paired (46.20% : 0.00%)
232551804 + 0 with itself and mate mapped
3457649 + 0 singletons (0.71% : 0.00%)
1323166 + 0 with mate mapped to a different chr
1102199 + 0 with mate mapped to a different chr (mapQ>=5)

samtools flagstat T7_2.bam
957833067 + 46996 in total (QC-passed reads + QC-failed reads)
951281520 + 46996 primary
0 + 0 secondary
6551547 + 0 supplementary
232777987 + 1031 duplicates
231351503 + 1031 primary duplicates
920863098 + 0 mapped (96.14% : 0.00%)
914311551 + 0 primary mapped (96.11% : 0.00%)
951281520 + 46996 paired in sequencing
475637156 + 27102 read1
475644364 + 19894 read2
905617368 + 0 properly paired (95.20% : 0.00%)
912045522 + 0 with itself and mate mapped
2266029 + 0 singletons (0.24% : 0.00%)
1463492 + 0 with mate mapped to a different chr
1220319 + 0 with mate mapped to a different chr (mapQ>=5)

# Estadísticas de cobertura
samtools coverage T7_1.bam -o T7_1_coverage.txt
samtools coverage T7_2.bam -o T7_2_coverage.txt

# Distribución de profundidad (puede tardar)
samtools depth -a T7_1.bam | awk '{sum+=$3; count++} END {print "Mean depth:", sum/count}' 
Mean depth: 3,87873

samtools depth -a T7_2.bam | awk '{sum+=$3; count++} END {print "Mean depth:", sum/count}'
Mean depth: 29,8504

pip install multiqc
multiqc ~/LABMEMBERS/TSAIYING/TAPs/ -o multiqc_report/
########################################################################################################################################################################

bash# 1. Descomprimir
gunzip Homo_sapiens.GRCh38.dna_sm.primary_assembly.fa.gz

# 2. Indexar con samtools
samtools faidx Homo_sapiens.GRCh38.dna_sm.primary_assembly.fa

bwa index Homo_sapiens.GRCh38.dna_sm.primary_assembly.fa

\[bwa_index] Pack FASTA... 11.99 sec
[bwa_index] Construct BWT for the packed sequence...
[BWTIncCreate] textLength=6199501436, availableWord=448219384
[BWTIncConstructFromPacked] 10 iterations done. 99999996 characters processed.
[BWTIncConstructFromPacked] 20 iterations done. 199999996 characters processed.
[BWTIncConstructFromPacked] 30 iterations done. 299999996 characters processed.
[BWTIncConstructFromPacked] 40 iterations done. 399999996 characters processed.
[BWTIncConstructFromPacked] 50 iterations done. 499999996 characters processed.
[BWTIncConstructFromPacked] 60 iterations done. 599999996 characters processed.
[BWTIncConstructFromPacked] 70 iterations done. 699999996 characters processed.
[BWTIncConstructFromPacked] 80 iterations done. 799999996 characters processed.
[BWTIncConstructFromPacked] 90 iterations done. 899999996 characters processed.
[BWTIncConstructFromPacked] 100 iterations done. 999999996 characters processed.
[BWTIncConstructFromPacked] 110 iterations done. 1099999996 characters processed.
[BWTIncConstructFromPacked] 120 iterations done. 1199999996 characters processed.
.
[BWTIncConstructFromPacked] 680 iterations done. 6183866396 characters processed.
[bwt_gen] Finished constructing BWT in 688 iterations.
[bwa_index] 1570.94 seconds elapse.
[bwa_index] Update BWT... 11.44 sec
[bwa_index] Pack forward-only FASTA... 8.02 sec
[bwa_index] Construct SA from BWT and Occ... 
[main] Version: 0.7.17-r1188
[main] CMD: bwa index Homo_sapiens.GRCh38.dna_sm.primary_assembly.fa
[main] Real time: 2415.740 sec; CPU: 2414.147 sec


Luego actualiza la variable en el script:
bash

FASTA=~/LABMEMBERS/TSAIYING/TAPs/Homo_sapiens.GRCh38.dna_sm.primary_assembly.fa

# dna (sin mask):
ATCGATCGATCGATCG

# dna_sm (soft-masked):
ATCGatcgatcGATCG   ← lower letter = repetitive regions

# dna_rm (hard-masked):
ATCGNNNNNNNNATCG   ← Ns = repetitive regions


--ht-reference /staging/for_NovoGene/test/genome/hsa/hsa.fa
--ref-dir /staging/for_NovoGene/test/genome/hsa

#######################################################################################################################################################################

#!/bin/bash
#
# TAPS Methylation Pipeline — rastair from BAMs pre-processed by DRAGEN
# Samples: T7_1 = MNO912S5 (micronuclei) | T7_2 = nonMN1112S6 (non-micronuclei)
#
# Requirements:
#   - samtools >= 1.13
#   - rastair v0.8.2 (Docker or native)
#   - GRCh38 reference: Homo_sapiens.GRCh38.dna_sm.primary_assembly.fa, and index Homo_sapiens.GRCh38.dna_sm.primary_assembly.fa.fai
#   - Input BAMs in: ~/LABMEMBERS/TSAIYING/TAPs/
#
# NOTA: Los BAMs de DRAGEN tienen duplicados MARCADOS (no eliminados).
#       Filtramos con samtools view para excluirlos antes de rastair.
# NOTE: DRAGEN’s BAM files contain MARKED duplicates (not removed).
#       We filter them out using ‘samtools view’ before running Rastair.

set -euo pipefail

##############################################
# VARIABLES — ajusta estas rutas
##############################################
WORKDIR=~/LABMEMBERS/TSAIYING/TAPs
OUTDIR=${WORKDIR}/rastair_output
FASTA=~/LABMEMBERS/TSAIYING/TAPs/Homo_sapiens.GRCh38.dna_sm.primary_assembly.fa
CPUS=16
MAPQ=20

SAMPLES=("T7_1" "T7_2")

mkdir -p ${OUTDIR}

##############################################
# PASO 1: Filtrar BAMs (excluir duplicados,
#         suplementarios y no-pareados)
# Flags:
#   -f 3      = ambas reads del par mapeadas
#   -F 1024   = excluir duplicados ópticos/PCR
#   -F 2048   = excluir supplementary alignments
#   -q ${MAPQ} = MAPQ mínimo
##############################################
echo "=== PASO 1: Filtrando BAMs ==="

for SAMPLE in "${SAMPLES[@]}"; do
    echo "  Filtrando ${SAMPLE}..."
    samtools view \
        -b \
        -f 3 \
        -F 1024 \
        -F 2048 \
        -q ${MAPQ} \
        --threads ${CPUS} \
        -o ${OUTDIR}/${SAMPLE}_filtered.bam \
        ${WORKDIR}/${SAMPLE}.bam

    samtools index -@ ${CPUS} ${OUTDIR}/${SAMPLE}_filtered.bam
    echo "  ${SAMPLE} filtrado OK."
done

##############################################
# PASO 2: mbias analysis
# Determina el perfil de bias posicional
# Inspeccionar output antes del Paso 3
##############################################
echo ""
echo "=== PASO 2: mbias analysis ==="

for SAMPLE in "${SAMPLES[@]}"; do
    echo "  mbias para ${SAMPLE}..."
    rastair mbias \
        --threads ${CPUS} \
        --fasta-file ${FASTA} \
        ${OUTDIR}/${SAMPLE}_filtered.bam \
        > ${OUTDIR}/${SAMPLE}_mbias.txt
    echo "  mbias de ${SAMPLE} guardado en: ${OUTDIR}/${SAMPLE}_mbias.txt"
done

echo ""
echo ">>> PAUSA RECOMENDADA: revisa los archivos mbias.txt antes de continuar."
echo ">>> Los parámetros --nOT y --nOB del Paso 3 deben ajustarse según esos perfiles."
echo ">>> Valores por defecto sugeridos por Watchmaker para TAPS: --nOT 0,0,20,0 --nOB 0,0,20,0"
echo ""


# Ver el mbias de cada muestra
cat rastair_output/T7_1_mbias.txt
#pos	type	unmod	mod	beta
0	OT/1	157049	135419	0.46302
0	OT/2	173136	133390	0.43517
0	OB/1	263066	89105	0.25302
0	OB/2	231465	96492	0.29422
1	OT/1	159243	141376	0.47028
1	OT/2	167760	133023	0.44226
1	OB/1	199054	107640	0.35097
1	OB/2	175815	110358	0.38563
2	OT/1	160294	138528	0.46358
2	OT/2	173693	133595	0.43476
2	OB/1	181007	113549	0.38549
2	OB/2	175717	110448	0.38596
3	OT/1	162952	138121	0.45876
3	OT/2	175266	131130	0.42798
3	OB/1	185566	119476	0.39167
3	OB/2	178456	114292	0.39041
4	OT/1	165690	134515	0.44808
4	OT/2	174344	128914	0.42510
4	OB/1	189001	126745	0.40141
4	OB/2	186055	124444	0.40079
5	OT/1	168143	134830	0.44502
5	OT/2	179241	132582	0.42518
5	OB/1	183709	124674	0.40428
5	OB/2	183941	121125	0.39705
6	OT/1	169782	134918	0.44279
6	OT/2	177209	130668	0.42442
6	OB/1	190036	125854	0.39841
6	OB/2	184950	120335	0.39417
7	OT/1	171941	134285	0.43852
7	OT/2	179209	131819	0.42382
7	OB/1	187476	126798	0.40346
7	OB/2	187824	122338	0.39443
8	OT/1	172592	132919	0.43507
8	OT/2	180972	132155	0.42205
8	OB/1	188465	127978	0.40443
8	OB/2	191804	125607	0.39572
9	OT/1	172720	131979	0.43315
9	OT/2	179707	131015	0.42165
9	OB/1	190874	129988	0.40512
9	OB/2	192079	126979	0.39798
10	OT/1	172999	131427	0.43172
10	OT/2	179791	130301	0.42020
10	OB/1	188063	128013	0.40501
10	OB/2	189797	126400	0.39975
11	OT/1	173699	131432	0.43074
11	OT/2	180933	129741	0.41761
11	OB/1	187791	126998	0.40344
11	OB/2	189070	123636	0.39537
12	OT/1	174973	131743	0.42953
12	OT/2	179473	128095	0.41648
12	OB/1	187017	124767	0.40017
12	OB/2	186681	119752	0.39079
13	OT/1	174204	130929	0.42909
13	OT/2	179885	129768	0.41908
13	OB/1	183711	123893	0.40277
13	OB/2	185379	118385	0.38973
14	OT/1	176337	131203	0.42662
14	OT/2	181784	129700	0.41639
14	OB/1	186252	123951	0.39958
14	OB/2	186412	118926	0.38949
15	OT/1	174085	131057	0.42950
15	OT/2	180472	130716	0.42005
15	OB/1	187352	127859	0.40563
15	OB/2	188821	123735	0.39588
16	OT/1	175101	129004	0.42421
16	OT/2	180077	129386	0.41810
16	OB/1	185659	126885	0.40597
16	OB/2	186343	120352	0.39242
17	OT/1	175620	129179	0.42382
17	OT/2	182441	131382	0.41865
17	OB/1	184748	124879	0.40332
17	OB/2	185794	118426	0.38928
18	OT/1	175441	128343	0.42248
18	OT/2	182073	130281	0.41709
18	OB/1	186399	126294	0.40389
18	OB/2	185931	118577	0.38941
19	OT/1	177199	129569	0.42237
19	OT/2	182824	130263	0.41606
19	OB/1	187472	128365	0.40643
19	OB/2	188021	123801	0.39702
20	OT/1	177426	130659	0.42410
20	OT/2	181811	129161	0.41535
20	OB/1	189466	129813	0.40658
20	OB/2	192004	128227	0.40042
21	OT/1	177179	130942	0.42497
21	OT/2	181562	128976	0.41533
21	OB/1	187005	129353	0.40888
21	OB/2	189454	127309	0.40191
22	OT/1	177230	129662	0.42250
22	OT/2	182847	129544	0.41469
22	OB/1	186136	127286	0.40612
22	OB/2	188567	125938	0.40043
23	OT/1	176381	129226	0.42285
23	OT/2	183055	129987	0.41524
23	OB/1	185719	128384	0.40873
23	OB/2	187889	125229	0.39994
24	OT/1	177548	128261	0.41942
24	OT/2	183071	129903	0.41506
24	OB/1	185431	126738	0.40599
24	OB/2	184984	121513	0.39646
25	OT/1	178356	128877	0.41948
25	OT/2	181861	128478	0.41399
25	OB/1	184901	126379	0.40600
25	OB/2	185366	120491	0.39395
26	OT/1	178581	130167	0.42160
26	OT/2	183049	128062	0.41163
26	OB/1	184387	125234	0.40448
26	OB/2	186453	123364	0.39818
27	OT/1	178874	130617	0.42204
27	OT/2	182427	128762	0.41377
27	OB/1	184359	125936	0.40586
27	OB/2	186892	124915	0.40062
28	OT/1	179373	130144	0.42047
28	OT/2	182286	127114	0.41084
28	OB/1	185298	127436	0.40749
28	OB/2	189068	127036	0.40188
29	OT/1	178947	130932	0.42253
29	OT/2	183128	128142	0.41167
29	OB/1	184816	126894	0.40709
29	OB/2	188021	126915	0.40299
30	OT/1	180474	131151	0.42086
30	OT/2	184122	128527	0.41109
30	OB/1	184136	127158	0.40848
30	OB/2	187459	125547	0.40110
31	OT/1	179203	129232	0.41899
31	OT/2	184141	129584	0.41305
31	OB/1	185562	127938	0.40810
31	OB/2	187759	126683	0.40288
32	OT/1	180398	130423	0.41961
32	OT/2	183562	128949	0.41262
32	OB/1	184509	127571	0.40878
32	OB/2	186825	124855	0.40059
33	OT/1	179463	130992	0.42194
33	OT/2	183840	129271	0.41286
33	OB/1	184612	126018	0.40569
33	OB/2	186218	124481	0.40065
34	OT/1	180431	131012	0.42066
34	OT/2	184101	129438	0.41283
34	OB/1	184883	128310	0.40968
34	OB/2	186925	126590	0.40378
35	OT/1	180255	131169	0.42119
35	OT/2	184333	128800	0.41133
35	OB/1	184580	127188	0.40796
35	OB/2	186433	126630	0.40449
36	OT/1	180900	131251	0.42047
36	OT/2	184769	129643	0.41233
36	OB/1	184817	128837	0.41076
36	OB/2	187336	127371	0.40473
37	OT/1	180525	130325	0.41925
37	OT/2	185816	129535	0.41076
37	OB/1	187131	131184	0.41212
37	OB/2	190428	130820	0.40722
38	OT/1	182391	131975	0.41981
38	OT/2	186278	128887	0.40895
38	OB/1	186059	130500	0.41225
38	OB/2	188189	126678	0.40232
39	OT/1	180875	129885	0.41796
39	OT/2	184904	130086	0.41298
39	OB/1	185872	130235	0.41200
39	OB/2	188635	129018	0.40616
40	OT/1	180476	128858	0.41657
40	OT/2	185374	129378	0.41105
40	OB/1	184650	128881	0.41106
40	OB/2	185938	125481	0.40293
41	OT/1	180913	129490	0.41717
41	OT/2	185613	128977	0.40998
41	OB/1	184335	130398	0.41431
41	OB/2	185623	126467	0.40523
42	OT/1	181117	129719	0.41732
42	OT/2	185732	129676	0.41114
42	OB/1	185701	131239	0.41408
42	OB/2	186249	128129	0.40756
43	OT/1	182597	131039	0.41781
43	OT/2	185300	129053	0.41054
43	OB/1	186254	131731	0.41427
43	OB/2	187300	129037	0.40791
44	OT/1	181724	129911	0.41687
44	OT/2	185552	129245	0.41057
44	OB/1	186130	131460	0.41393
44	OB/2	187900	129146	0.40734
45	OT/1	180316	129660	0.41829
45	OT/2	185210	129332	0.41118
45	OB/1	184433	130927	0.41517
45	OB/2	186695	127529	0.40585
46	OT/1	180921	129287	0.41678
46	OT/2	185091	129067	0.41083
46	OB/1	184377	131139	0.41563
46	OB/2	186052	128637	0.40878
47	OT/1	180806	129655	0.41762
47	OT/2	185341	129019	0.41042
47	OB/1	184981	130904	0.41440
47	OB/2	185616	127745	0.40766
48	OT/1	179504	128855	0.41787
48	OT/2	185391	128793	0.40993
48	OB/1	185436	133948	0.41939
48	OB/2	189746	133694	0.41335
49	OT/1	180492	128164	0.41523
49	OT/2	183982	127957	0.41020
49	OB/1	184122	130705	0.41516
49	OB/2	186071	127752	0.40708
50	OT/1	180678	129304	0.41713
50	OT/2	183998	126922	0.40821
50	OB/1	182287	129858	0.41602
50	OB/2	184409	126055	0.40602
51	OT/1	181383	129999	0.41749
51	OT/2	183764	126883	0.40845
51	OB/1	183159	132191	0.41919
51	OB/2	185365	130777	0.41367
52	OT/1	181260	130478	0.41855
52	OT/2	184609	127613	0.40873
52	OB/1	182911	132040	0.41924
52	OB/2	186457	131543	0.41366
53	OT/1	181675	129647	0.41644
53	OT/2	184568	126852	0.40733
53	OB/1	185414	135609	0.42243
53	OB/2	190348	137324	0.41909
54	OT/1	180635	129275	0.41714
54	OT/2	184482	128098	0.40981
54	OB/1	183534	132708	0.41964
54	OB/2	186669	131803	0.41386
55	OT/1	179913	129120	0.41782
55	OT/2	183654	127853	0.41043
55	OB/1	181678	132237	0.42125
55	OB/2	185483	129236	0.41064
56	OT/1	180860	129832	0.41788
56	OT/2	184394	127229	0.40828
56	OB/1	181081	131072	0.41990
56	OB/2	183174	127807	0.41098
57	OT/1	180343	129197	0.41738
57	OT/2	182333	126279	0.40918
57	OB/1	182029	132312	0.42092
57	OB/2	186299	131771	0.41428
58	OT/1	182157	129959	0.41638
58	OT/2	182831	125897	0.40779
58	OB/1	179986	131272	0.42175
58	OB/2	185037	131138	0.41476
59	OT/1	182129	131368	0.41904
59	OT/2	183495	126130	0.40736
59	OB/1	180577	129796	0.41819
59	OB/2	184597	129639	0.41255
60	OT/1	181581	130254	0.41770
60	OT/2	183234	126143	0.40773
60	OB/1	180340	130548	0.41992
60	OB/2	184269	130185	0.41400
61	OT/1	181511	130727	0.41868
61	OT/2	182501	126205	0.40882
61	OB/1	179282	130924	0.42206
61	OB/2	184347	130552	0.41458
62	OT/1	181007	129790	0.41760
62	OT/2	183147	126979	0.40944
62	OB/1	178932	130715	0.42214
62	OB/2	183536	130029	0.41468
63	OT/1	179833	129921	0.41943
63	OT/2	183407	126921	0.40899
63	OB/1	179389	131449	0.42289
63	OB/2	183607	129910	0.41436
64	OT/1	180985	129490	0.41707
64	OT/2	182675	125565	0.40736
64	OB/1	179446	131328	0.42258
64	OB/2	183417	128402	0.41178
65	OT/1	179260	128861	0.41822
65	OT/2	181169	125560	0.40935
65	OB/1	177464	127759	0.41858
65	OB/2	180522	126210	0.41147
66	OT/1	179711	129173	0.41819
66	OT/2	180690	125274	0.40944
66	OB/1	176584	128272	0.42076
66	OB/2	179933	126260	0.41235
67	OT/1	179656	128472	0.41694
67	OT/2	182126	125800	0.40854
67	OB/1	176650	129364	0.42274
67	OB/2	181182	127826	0.41367
68	OT/1	179516	129196	0.41850
68	OT/2	182683	125810	0.40782
68	OB/1	177266	130267	0.42359
68	OB/2	181504	128509	0.41453
69	OT/1	178779	128715	0.41859
69	OT/2	181304	125515	0.40908
69	OB/1	177748	131568	0.42535
69	OB/2	181468	128259	0.41410
70	OT/1	178036	127741	0.41776
70	OT/2	181075	125047	0.40849
70	OB/1	176168	129925	0.42446
70	OB/2	179110	125968	0.41290
71	OT/1	178144	127481	0.41712
71	OT/2	180812	125323	0.40937
71	OB/1	175518	129413	0.42440
71	OB/2	177798	125765	0.41430
72	OT/1	176582	126052	0.41652
72	OT/2	180527	124303	0.40778
72	OB/1	175062	129059	0.42437
72	OB/2	177133	123602	0.41100
73	OT/1	176327	125675	0.41614
73	OT/2	180282	123243	0.40604
73	OB/1	173110	128346	0.42575
73	OB/2	175349	123512	0.41328
74	OT/1	177119	125082	0.41390
74	OT/2	179252	122935	0.40682
74	OB/1	174278	128742	0.42486
74	OB/2	175439	123691	0.41350
75	OT/1	175566	125935	0.41769
75	OT/2	178825	122240	0.40603
75	OB/1	173667	129440	0.42704
75	OB/2	176031	124278	0.41383
76	OT/1	175407	125160	0.41641
76	OT/2	178528	122939	0.40780
76	OB/1	172925	127438	0.42428
76	OB/2	174230	122605	0.41304
77	OT/1	174926	124617	0.41602
77	OT/2	178203	122556	0.40749
77	OB/1	172594	129337	0.42837
77	OB/2	174377	123339	0.41428
78	OT/1	173848	124265	0.41684
78	OT/2	177759	122183	0.40736
78	OB/1	172123	128412	0.42728
78	OB/2	175342	123757	0.41377
79	OT/1	174412	122990	0.41355
79	OT/2	176850	121512	0.40726
79	OB/1	171444	128674	0.42874
79	OB/2	173000	123719	0.41696
80	OT/1	173495	122221	0.41331
80	OT/2	175604	121135	0.40822
80	OB/1	171201	128318	0.42841
80	OB/2	174744	122915	0.41294
81	OT/1	170772	122282	0.41727
81	OT/2	174729	119055	0.40525
81	OB/1	169480	127045	0.42845
81	OB/2	171508	121378	0.41442
82	OT/1	171430	121429	0.41463
82	OT/2	173304	117812	0.40469
82	OB/1	166620	124655	0.42796
82	OB/2	169113	119468	0.41398
83	OT/1	171818	121919	0.41506
83	OT/2	173115	117791	0.40491
83	OB/1	166503	123715	0.42628
83	OB/2	168406	119434	0.41493
84	OT/1	171605	121457	0.41444
84	OT/2	172872	115902	0.40136
84	OB/1	166640	124182	0.42700
84	OB/2	169577	120266	0.41493
85	OT/1	170066	121087	0.41589
85	OT/2	172062	116431	0.40358
85	OB/1	165495	124127	0.42858
85	OB/2	169791	121439	0.41699
86	OT/1	170206	120942	0.41540
86	OT/2	172283	116061	0.40251
86	OB/1	164522	122776	0.42735
86	OB/2	167923	118826	0.41439
87	OT/1	169565	119562	0.41353
87	OT/2	170928	115479	0.40320
87	OB/1	164311	123890	0.42987
87	OB/2	167790	118199	0.41330
88	OT/1	168692	120090	0.41585
88	OT/2	170557	114951	0.40262
88	OB/1	163195	121492	0.42676
88	OB/2	166148	116349	0.41186
89	OT/1	167920	119024	0.41480
89	OT/2	169480	114039	0.40223
89	OB/1	162129	120700	0.42676
89	OB/2	164455	115508	0.41258
90	OT/1	167679	118808	0.41471
90	OT/2	167878	111629	0.39938
90	OB/1	161417	120161	0.42674
90	OB/2	165649	115751	0.41134
91	OT/1	167529	118260	0.41380
91	OT/2	167257	111966	0.40099
91	OB/1	159744	119035	0.42699
91	OB/2	163902	114395	0.41105
92	OT/1	166771	118316	0.41502
92	OT/2	166466	112108	0.40244
92	OB/1	159176	119140	0.42807
92	OB/2	163092	114461	0.41239
93	OT/1	165133	116977	0.41465
93	OT/2	166206	111197	0.40085
93	OB/1	159412	119648	0.42875
93	OB/2	163595	114382	0.41148
94	OT/1	165778	117173	0.41411
94	OT/2	165811	110580	0.40009
94	OB/1	157234	118681	0.43014
94	OB/2	161367	113280	0.41246
95	OT/1	164959	116686	0.41430
95	OT/2	164070	109636	0.40056
95	OB/1	157101	117744	0.42840
95	OB/2	161128	112674	0.41152
96	OT/1	164433	116852	0.41542
96	OT/2	163347	108301	0.39868
96	OB/1	156814	116734	0.42674
96	OB/2	160459	111249	0.40944
97	OT/1	162869	115830	0.41561
97	OT/2	162461	107605	0.39844
97	OB/1	155570	116471	0.42814
97	OB/2	160130	111948	0.41146
98	OT/1	163196	115137	0.41367
98	OT/2	162597	107022	0.39694
98	OB/1	154782	116512	0.42947
98	OB/2	159760	113181	0.41467
99	OT/1	161378	114743	0.41555
99	OT/2	161285	106605	0.39794
99	OB/1	153968	116145	0.42999
99	OB/2	157945	111265	0.41330
100	OT/1	161603	113727	0.41306
100	OT/2	161425	107950	0.40074
100	OB/1	153682	116680	0.43157
100	OB/2	157317	110890	0.41345
101	OT/1	160424	112781	0.41281
101	OT/2	160126	105702	0.39763
101	OB/1	152808	116356	0.43229
101	OB/2	155618	109852	0.41380
102	OT/1	158897	111942	0.41332
102	OT/2	159464	105504	0.39818
102	OB/1	151904	114673	0.43017
102	OB/2	155248	108402	0.41116
103	OT/1	158447	111122	0.41222
103	OT/2	158876	104702	0.39723
103	OB/1	150049	114444	0.43269
103	OB/2	154277	106891	0.40928
104	OT/1	158114	110022	0.41032
104	OT/2	158227	103609	0.39570
104	OB/1	150064	114090	0.43191
104	OB/2	152937	105339	0.40785
105	OT/1	155848	110051	0.41388
105	OT/2	156738	103441	0.39758
105	OB/1	149985	113876	0.43158
105	OB/2	150947	104808	0.40980
106	OT/1	155893	109344	0.41225
106	OT/2	155676	101533	0.39475
106	OB/1	147460	112449	0.43265
106	OB/2	150143	103734	0.40860
107	OT/1	155528	108235	0.41035
107	OT/2	154223	99914	0.39315
107	OB/1	146438	110927	0.43101
107	OB/2	149464	103342	0.40878
108	OT/1	153436	107305	0.41154
108	OT/2	153845	100186	0.39438
108	OB/1	145938	110232	0.43031
108	OB/2	147368	102312	0.40977
109	OT/1	152577	106627	0.41136
109	OT/2	153174	99460	0.39369
109	OB/1	145070	112177	0.43607
109	OB/2	148075	103430	0.41124
110	OT/1	152404	105712	0.40955
110	OT/2	151845	97875	0.39194
110	OB/1	143794	110707	0.43500
110	OB/2	147439	101907	0.40870
111	OT/1	151064	105469	0.41113
111	OT/2	150916	97400	0.39224
111	OB/1	142905	110152	0.43529
111	OB/2	145707	101133	0.40971
112	OT/1	150176	104875	0.41119
112	OT/2	149248	95898	0.39119
112	OB/1	141401	109370	0.43613
112	OB/2	144220	99616	0.40854
113	OT/1	150288	103946	0.40886
113	OT/2	149152	95607	0.39062
113	OB/1	141097	107372	0.43213
113	OB/2	143694	98356	0.40635
114	OT/1	148711	103044	0.40930
114	OT/2	146714	93369	0.38890
114	OB/1	139775	106739	0.43299
114	OB/2	142598	98427	0.40837
115	OT/1	148044	104127	0.41292
115	OT/2	145839	93459	0.39055
115	OB/1	137397	104550	0.43212
115	OB/2	141550	96829	0.40620
116	OT/1	147694	102648	0.41003
116	OT/2	145385	92227	0.38814
116	OB/1	136759	104929	0.43415
116	OB/2	140556	97122	0.40863
117	OT/1	145760	101512	0.41053
117	OT/2	143862	92583	0.39156
117	OB/1	136921	105125	0.43432
117	OB/2	140863	97141	0.40815
118	OT/1	145345	101339	0.41080
118	OT/2	143630	90975	0.38778
118	OB/1	134578	104682	0.43752
118	OB/2	138579	95103	0.40698
119	OT/1	145228	101198	0.41066
119	OT/2	142223	89935	0.38739
119	OB/1	134157	103676	0.43592
119	OB/2	137452	94364	0.40706
120	OT/1	144236	99783	0.40891
120	OT/2	140751	87829	0.38424
120	OB/1	133420	102380	0.43418
120	OB/2	137906	94265	0.40602
121	OT/1	143555	99392	0.40911
121	OT/2	140206	87103	0.38319
121	OB/1	132342	102139	0.43560
121	OB/2	135561	93614	0.40848
122	OT/1	141953	98297	0.40914
122	OT/2	139431	86157	0.38192
122	OB/1	131078	101930	0.43745
122	OB/2	135266	92563	0.40628
123	OT/1	140967	97924	0.40991
123	OT/2	137981	85483	0.38254
123	OB/1	129552	100017	0.43567
123	OB/2	132823	90735	0.40587
124	OT/1	140263	97063	0.40899
124	OT/2	136804	84640	0.38222
124	OB/1	128816	100100	0.43728
124	OB/2	132673	90594	0.40577
125	OT/1	139076	96566	0.40980
125	OT/2	136446	83642	0.38004
125	OB/1	127414	99878	0.43943
125	OB/2	131197	90344	0.40780
126	OT/1	137110	94730	0.40860
126	OT/2	135019	83777	0.38290
126	OB/1	126289	98950	0.43931
126	OB/2	130569	88698	0.40452
127	OT/1	136237	94684	0.41003
127	OT/2	133730	82044	0.38023
127	OB/1	125387	98754	0.44059
127	OB/2	128936	86361	0.40112
128	OT/1	135506	94494	0.41084
128	OT/2	132170	80879	0.37963
128	OB/1	123574	97429	0.44085
128	OB/2	127577	86207	0.40324
129	OT/1	134002	93048	0.40981
129	OT/2	130784	80088	0.37979
129	OB/1	122964	96711	0.44025
129	OB/2	126621	85257	0.40239
130	OT/1	133934	92857	0.40944
130	OT/2	129838	78393	0.37647
130	OB/1	121743	96610	0.44245
130	OB/2	125615	84503	0.40217
131	OT/1	133120	91541	0.40746
131	OT/2	130017	77925	0.37474
131	OB/1	120054	95631	0.44338
131	OB/2	124274	82878	0.40008
132	OT/1	131750	90421	0.40699
132	OT/2	125985	75845	0.37579
132	OB/1	120239	95463	0.44257
132	OB/2	123278	81929	0.39925
133	OT/1	130768	89771	0.40705
133	OT/2	125592	75539	0.37557
133	OB/1	116512	94782	0.44858
133	OB/2	121540	81337	0.40092
134	OT/1	129681	89307	0.40782
134	OT/2	124403	72541	0.36833
134	OB/1	116498	94682	0.44835
134	OB/2	120389	79932	0.39902
135	OT/1	128465	87781	0.40593
135	OT/2	123593	72406	0.36942
135	OB/1	113768	92475	0.44838
135	OB/2	118745	77641	0.39535
136	OT/1	126165	88166	0.41135
136	OT/2	120664	69425	0.36522
136	OB/1	113356	92405	0.44909
136	OB/2	116776	75661	0.39317
137	OT/1	126242	86611	0.40691
137	OT/2	120657	69613	0.36586
137	OB/1	111761	90642	0.44783
137	OB/2	116025	76276	0.39665
138	OT/1	124497	86056	0.40871
138	OT/2	118923	67083	0.36065
138	OB/1	111699	93325	0.45519
138	OB/2	115335	77440	0.40171
139	OT/1	123567	84788	0.40694
139	OT/2	121691	70389	0.36646
139	OB/1	110610	92049	0.45421
139	OB/2	115199	76551	0.39922

cat rastair_output/T7_2_mbias.txt

#pos	type	unmod	mod	beta
0	OT/1	806296	783013	0.49268
0	OT/2	862815	813575	0.48531
0	OB/1	1171993	659034	0.35993
0	OB/2	916464	736419	0.44554
1	OT/1	815095	801558	0.49581
1	OT/2	833166	801328	0.49026
1	OB/1	965653	718724	0.42670
1	OB/2	848744	728519	0.46189
2	OT/1	811697	786026	0.49197
2	OT/2	851778	801200	0.48470
2	OB/1	863561	759133	0.46782
2	OB/2	857118	744891	0.46497
3	OT/1	820196	800778	0.49401
3	OT/2	858940	797670	0.48151
3	OB/1	876259	780179	0.47100
3	OB/2	852315	736560	0.46357
4	OT/1	816413	780160	0.48865
4	OT/2	850454	794239	0.48291
4	OB/1	879192	792018	0.47392
4	OB/2	862913	758647	0.46785
5	OT/1	831246	810098	0.49356
5	OT/2	862728	810622	0.48443
5	OB/1	866400	786342	0.47578
5	OB/2	855218	739455	0.46370
6	OT/1	822983	793726	0.49095
6	OT/2	853931	803506	0.48479
6	OB/1	879661	799591	0.47616
6	OB/2	867477	768768	0.46984
7	OT/1	833396	794690	0.48811
7	OT/2	862114	810170	0.48447
7	OB/1	869582	793329	0.47707
7	OB/2	859498	756990	0.46829
8	OT/1	829682	787864	0.48707
8	OT/2	866070	814812	0.48475
8	OB/1	875908	801424	0.47780
8	OB/2	870953	761640	0.46652
9	OT/1	834802	798238	0.48880
9	OT/2	857739	807831	0.48502
9	OB/1	879376	804597	0.47780
9	OB/2	864459	758856	0.46747
10	OT/1	834811	790276	0.48630
10	OT/2	858102	803854	0.48368
10	OB/1	870818	800090	0.47884
10	OB/2	869525	770656	0.46986
11	OT/1	835871	794943	0.48745
11	OT/2	859022	807170	0.48444
11	OB/1	870547	796804	0.47789
11	OB/2	866730	763152	0.46823
12	OT/1	834933	793490	0.48728
12	OT/2	857251	797841	0.48205
12	OB/1	870093	798060	0.47841
12	OB/2	864034	766908	0.47022
13	OT/1	839074	793860	0.48616
13	OT/2	858748	803659	0.48343
13	OB/1	866444	792831	0.47782
13	OB/2	862786	765208	0.47003
14	OT/1	844776	802221	0.48708
14	OT/2	861016	810113	0.48477
14	OB/1	869155	797725	0.47857
14	OB/2	866975	766369	0.46920
15	OT/1	837964	786311	0.48410
15	OT/2	864673	817195	0.48589
15	OB/1	870793	804674	0.48027
15	OB/2	872159	778786	0.47172
16	OT/1	837923	779711	0.48201
16	OT/2	861849	810353	0.48460
16	OB/1	874580	811280	0.48123
16	OB/2	863170	760593	0.46841
17	OT/1	838080	784585	0.48352
17	OT/2	867318	819983	0.48597
17	OB/1	869557	805666	0.48093
17	OB/2	861763	755421	0.46712
18	OT/1	841274	780808	0.48136
18	OT/2	865580	812409	0.48416
18	OB/1	874095	813915	0.48217
18	OB/2	861254	760792	0.46903
19	OT/1	847337	799027	0.48533
19	OT/2	865617	816213	0.48531
19	OB/1	873491	809313	0.48093
19	OB/2	864607	763643	0.46900
20	OT/1	848915	801474	0.48563
20	OT/2	865019	808774	0.48320
20	OB/1	875371	814294	0.48193
20	OB/2	873400	783794	0.47296
21	OT/1	852144	812734	0.48816
21	OT/2	867209	810741	0.48317
21	OB/1	871074	808596	0.48140
21	OB/2	875072	785629	0.47307
22	OT/1	847073	793602	0.48370
22	OT/2	865776	812386	0.48409
22	OB/1	872080	808650	0.48113
22	OB/2	876381	796220	0.47604
23	OT/1	846283	791315	0.48322
23	OT/2	869237	817248	0.48459
23	OB/1	871598	808472	0.48121
23	OB/2	868966	778636	0.47259
24	OT/1	846138	787306	0.48199
24	OT/2	867753	813932	0.48400
24	OB/1	872942	816023	0.48315
24	OB/2	866811	773150	0.47144
25	OT/1	850116	794858	0.48320
25	OT/2	863782	805256	0.48247
25	OB/1	872394	811297	0.48186
25	OB/2	866221	771537	0.47109
26	OT/1	853577	800217	0.48387
26	OT/2	863192	801500	0.48147
26	OB/1	866346	802182	0.48077
26	OB/2	872702	779605	0.47183
27	OT/1	858377	816441	0.48748
27	OT/2	861667	806008	0.48331
27	OB/1	866648	800978	0.48031
27	OB/2	873267	784715	0.47330
28	OT/1	856880	806911	0.48498
28	OT/2	863586	798173	0.48032
28	OB/1	868454	803939	0.48071
28	OB/2	878677	801244	0.47695
29	OT/1	862182	817735	0.48677
29	OT/2	862319	801492	0.48172
29	OB/1	865081	798291	0.47992
29	OB/2	877145	792371	0.47461
30	OT/1	854047	808789	0.48639
30	OT/2	865623	806755	0.48240
30	OB/1	865767	803411	0.48132
30	OB/2	878727	801447	0.47700
31	OT/1	856118	801995	0.48368
31	OT/2	866209	813405	0.48428
31	OB/1	866367	804703	0.48155
31	OB/2	872716	792914	0.47604
32	OT/1	859559	809078	0.48487
32	OT/2	869234	807920	0.48172
32	OB/1	870729	810928	0.48222
32	OB/2	870207	789069	0.47555
33	OT/1	862220	813387	0.48543
33	OT/2	865415	805377	0.48203
33	OB/1	873045	807629	0.48054
33	OB/2	874861	793177	0.47551
34	OT/1	864061	815845	0.48565
34	OT/2	866401	805416	0.48176
34	OB/1	867627	805356	0.48139
34	OB/2	876575	801687	0.47769
35	OT/1	863977	817802	0.48627
35	OT/2	866964	807375	0.48221
35	OB/1	869183	806217	0.48121
35	OB/2	879259	801592	0.47690
36	OT/1	856984	809341	0.48570
36	OT/2	867721	807544	0.48204
36	OB/1	868320	807809	0.48195
36	OB/2	878025	803529	0.47785
37	OT/1	860857	809736	0.48470
37	OT/2	866492	809373	0.48296
37	OB/1	870689	807091	0.48105
37	OB/2	874410	799292	0.47756
38	OT/1	864423	816798	0.48584
38	OT/2	870150	809806	0.48204
38	OB/1	871014	806632	0.48081
38	OB/2	873325	796257	0.47692
39	OT/1	862965	812943	0.48508
39	OT/2	869540	813776	0.48344
39	OB/1	871349	811398	0.48219
39	OB/2	879987	806683	0.47827
40	OT/1	858807	803233	0.48328
40	OT/2	865619	808520	0.48295
40	OB/1	870442	812385	0.48275
40	OB/2	873772	799509	0.47781
41	OT/1	861015	804526	0.48304
41	OT/2	868309	809827	0.48258
41	OB/1	869731	808924	0.48189
41	OB/2	871211	792313	0.47629
42	OT/1	860930	806334	0.48363
42	OT/2	871248	813254	0.48279
42	OB/1	869713	810651	0.48243
42	OB/2	873045	795125	0.47665
43	OT/1	868432	820377	0.48577
43	OT/2	870504	813765	0.48316
43	OB/1	871228	814968	0.48332
43	OB/2	873973	799021	0.47760
44	OT/1	863050	809171	0.48389
44	OT/2	867285	812478	0.48369
44	OB/1	871749	814138	0.48291
44	OB/2	880086	811527	0.47974
45	OT/1	866764	817639	0.48542
45	OT/2	868689	810820	0.48277
45	OB/1	870232	815078	0.48364
45	OB/2	872913	801617	0.47871
46	OT/1	862382	806902	0.48338
46	OT/2	869641	816110	0.48412
46	OB/1	867454	812091	0.48352
46	OB/2	877881	810666	0.48010
47	OT/1	861790	807156	0.48363
47	OT/2	870018	814069	0.48339
47	OB/1	869275	815787	0.48413
47	OB/2	870559	795719	0.47754
48	OT/1	859255	802208	0.48283
48	OT/2	869731	817838	0.48462
48	OB/1	870562	817551	0.48430
48	OB/2	873949	802406	0.47866
49	OT/1	860751	805295	0.48336
49	OT/2	867550	807140	0.48196
49	OB/1	870216	817489	0.48438
49	OB/2	869835	796229	0.47791
50	OT/1	862064	805101	0.48292
50	OT/2	866715	806485	0.48200
50	OB/1	868564	811096	0.48289
50	OB/2	872940	799305	0.47798
51	OT/1	863472	814299	0.48535
51	OT/2	866604	801745	0.48056
51	OB/1	867962	813173	0.48370
51	OB/2	870277	800020	0.47897
52	OT/1	864802	816739	0.48571
52	OT/2	869336	809169	0.48208
52	OB/1	866615	808178	0.48255
52	OB/2	873391	810705	0.48139
53	OT/1	867524	817509	0.48516
53	OT/2	869911	810509	0.48233
53	OB/1	868305	812636	0.48344
53	OB/2	875945	815790	0.48222
54	OT/1	858990	802304	0.48294
54	OT/2	870759	811395	0.48235
54	OB/1	867550	817305	0.48509
54	OB/2	876894	812530	0.48095
55	OT/1	859189	802202	0.48285
55	OT/2	871083	820973	0.48519
55	OB/1	867624	813633	0.48394
55	OB/2	867300	796760	0.47880
56	OT/1	860242	801400	0.48229
56	OT/2	869447	808672	0.48189
56	OB/1	869374	823118	0.48633
56	OB/2	864255	796913	0.47973
57	OT/1	862185	806948	0.48345
57	OT/2	865952	803009	0.48114
57	OB/1	865650	813107	0.48435
57	OB/2	867178	797843	0.47918
58	OT/1	866123	814072	0.48451
58	OT/2	867866	800912	0.47994
58	OB/1	863376	809940	0.48403
58	OB/2	870365	805188	0.48055
59	OT/1	870579	823179	0.48601
59	OT/2	867049	802859	0.48078
59	OB/1	862789	808089	0.48363
59	OB/2	875148	807682	0.47995
60	OT/1	865225	816052	0.48538
60	OT/2	866721	803140	0.48096
60	OB/1	864444	809631	0.48363
60	OB/2	875561	817663	0.48290
61	OT/1	866560	819821	0.48614
61	OT/2	868290	808683	0.48223
61	OB/1	863574	810874	0.48426
61	OB/2	871949	810574	0.48176
62	OT/1	861412	808872	0.48427
62	OT/2	869008	808384	0.48193
62	OB/1	865866	815120	0.48491
62	OB/2	871619	813375	0.48272
63	OT/1	860638	805232	0.48337
63	OT/2	869743	812255	0.48291
63	OB/1	863988	814712	0.48532
63	OB/2	869461	803485	0.48028
64	OT/1	863240	808647	0.48367
64	OT/2	866106	803881	0.48137
64	OB/1	865276	815820	0.48529
64	OB/2	866581	799172	0.47977
65	OT/1	865306	810879	0.48376
65	OT/2	865832	801967	0.48085
65	OB/1	860703	809215	0.48458
65	OB/2	866144	801773	0.48070
66	OT/1	860671	803684	0.48288
66	OT/2	862855	799062	0.48081
66	OB/1	859105	808047	0.48469
66	OB/2	868627	804685	0.48089
67	OT/1	865180	811395	0.48396
67	OT/2	866341	804444	0.48148
67	OB/1	857386	805293	0.48433
67	OB/2	863382	799358	0.48075
68	OT/1	861922	807152	0.48359
68	OT/2	866694	803946	0.48122
68	OB/1	861333	810288	0.48473
68	OB/2	867366	805652	0.48156
69	OT/1	861971	809422	0.48428
69	OT/2	866570	805419	0.48171
69	OB/1	861664	809462	0.48438
69	OB/2	866553	802450	0.48080
70	OT/1	860130	806680	0.48397
70	OT/2	866046	800222	0.48025
70	OB/1	861142	811477	0.48515
70	OB/2	863285	805044	0.48255
71	OT/1	861027	805826	0.48344
71	OT/2	868285	804202	0.48084
71	OB/1	857719	809917	0.48567
71	OB/2	862530	802106	0.48185
72	OT/1	859415	800015	0.48210
72	OT/2	863640	797379	0.48005
72	OB/1	859612	810075	0.48517
72	OB/2	859855	798683	0.48156
73	OT/1	858399	801879	0.48298
73	OT/2	865139	801610	0.48094
73	OB/1	855343	803392	0.48434
73	OB/2	857313	795692	0.48136
74	OT/1	856935	798417	0.48232
74	OT/2	862904	796425	0.47997
74	OB/1	857307	808280	0.48528
74	OB/2	860958	797078	0.48074
75	OT/1	861413	805542	0.48324
75	OT/2	860254	794109	0.48001
75	OB/1	855559	805282	0.48486
75	OB/2	857064	796883	0.48181
76	OT/1	856560	798620	0.48250
76	OT/2	861753	796867	0.48044
76	OB/1	851315	802500	0.48524
76	OB/2	858700	802441	0.48307
77	OT/1	861416	804049	0.48278
77	OT/2	866560	799400	0.47984
77	OB/1	854279	805494	0.48530
77	OB/2	857210	795409	0.48130
78	OT/1	856461	798686	0.48255
78	OT/2	860018	799084	0.48164
78	OB/1	856145	809982	0.48615
78	OB/2	860042	799541	0.48177
79	OT/1	855959	794640	0.48143
79	OT/2	866008	803100	0.48116
79	OB/1	852027	808799	0.48699
79	OB/2	855020	794341	0.48161
80	OT/1	853507	793147	0.48167
80	OT/2	858940	794333	0.48046
80	OB/1	856695	812348	0.48671
80	OB/2	854966	792195	0.48095
81	OT/1	851945	792566	0.48195
81	OT/2	855571	785910	0.47878
81	OB/1	850447	803815	0.48591
81	OB/2	849207	791126	0.48230
82	OT/1	853065	791657	0.48133
82	OT/2	851576	777807	0.47736
82	OB/1	845392	797832	0.48553
82	OB/2	849052	790862	0.48226
83	OT/1	857052	802206	0.48347
83	OT/2	850365	776113	0.47717
83	OB/1	839855	789287	0.48448
83	OB/2	847977	789983	0.48230
84	OT/1	852598	796246	0.48291
84	OT/2	848625	773915	0.47698
84	OB/1	840998	786902	0.48338
84	OB/2	853696	802216	0.48446
85	OT/1	851359	793754	0.48249
85	OT/2	853069	785795	0.47948
85	OB/1	837485	786644	0.48435
85	OB/2	850494	796467	0.48360
86	OT/1	848244	787858	0.48155
86	OT/2	851115	788240	0.48082
86	OB/1	841084	795473	0.48606
86	OB/2	847044	791793	0.48314
87	OT/1	846659	785673	0.48132
87	OT/2	853894	781829	0.47797
87	OB/1	840371	798955	0.48737
87	OB/2	844371	784845	0.48173
88	OT/1	847130	788215	0.48199
88	OT/2	847893	779517	0.47899
88	OB/1	840759	792581	0.48525
88	OB/2	840707	783947	0.48253
89	OT/1	846966	784416	0.48083
89	OT/2	846223	774057	0.47773
89	OB/1	838749	789506	0.48488
89	OB/2	841748	784442	0.48238
90	OT/1	848000	788475	0.48181
90	OT/2	843776	766873	0.47613
90	OB/1	834870	783123	0.48401
90	OB/2	841109	783057	0.48213
91	OT/1	846897	787937	0.48197
91	OT/2	844999	771135	0.47715
91	OB/1	830733	779368	0.48405
91	OB/2	841572	783143	0.48202
92	OT/1	844873	785073	0.48166
92	OT/2	842593	766881	0.47648
92	OB/1	833163	785866	0.48539
92	OB/2	837865	784979	0.48371
93	OT/1	840933	779065	0.48090
93	OT/2	845732	776467	0.47865
93	OB/1	829617	781022	0.48491
93	OB/2	836932	782416	0.48317
94	OT/1	842005	779963	0.48087
94	OT/2	839374	767483	0.47763
94	OB/1	831333	788434	0.48676
94	OB/2	832696	776343	0.48249
95	OT/1	841194	777857	0.48044
95	OT/2	843743	772603	0.47799
95	OB/1	828735	781467	0.48532
95	OB/2	833114	778115	0.48293
96	OT/1	840081	776954	0.48048
96	OT/2	834593	759472	0.47644
96	OB/1	831914	787925	0.48642
96	OB/2	831292	774704	0.48238
97	OT/1	836067	773748	0.48064
97	OT/2	835763	756546	0.47513
97	OB/1	821635	771932	0.48441
97	OB/2	828133	775725	0.48366
98	OT/1	837139	773032	0.48009
98	OT/2	832908	755012	0.47547
98	OB/1	822157	771829	0.48421
98	OB/2	827298	771545	0.48256
99	OT/1	836212	773742	0.48060
99	OT/2	835540	761129	0.47670
99	OB/1	820435	770244	0.48422
99	OB/2	828028	769413	0.48165
100	OT/1	835927	770016	0.47948
100	OT/2	833804	760339	0.47696
100	OB/1	821396	774996	0.48547
100	OB/2	824349	771895	0.48357
101	OT/1	830616	762206	0.47853
101	OT/2	826927	752642	0.47649
101	OB/1	818396	776412	0.48684
101	OB/2	824052	766014	0.48175
102	OT/1	826750	760030	0.47898
102	OT/2	826394	750633	0.47598
102	OB/1	813380	768521	0.48582
102	OB/2	819275	759963	0.48122
103	OT/1	826468	762272	0.47980
103	OT/2	827219	755051	0.47719
103	OB/1	809398	766784	0.48648
103	OB/2	815732	758362	0.48178
104	OT/1	823246	754347	0.47816
104	OT/2	828673	752374	0.47587
104	OB/1	812676	771347	0.48695
104	OB/2	816379	757525	0.48130
105	OT/1	822441	755557	0.47881
105	OT/2	822109	749445	0.47688
105	OB/1	812086	769669	0.48659
105	OB/2	812893	751170	0.48027
106	OT/1	821353	754900	0.47892
106	OT/2	819704	741026	0.47479
106	OB/1	805764	766711	0.48758
106	OB/2	807553	753534	0.48270
107	OT/1	819615	755238	0.47956
107	OT/2	815238	731241	0.47284
107	OB/1	803640	759269	0.48581
107	OB/2	808479	749679	0.48113
108	OT/1	815696	748947	0.47867
108	OT/2	814771	735737	0.47451
108	OB/1	797545	752642	0.48552
108	OB/2	807104	754746	0.48324
109	OT/1	815931	748334	0.47839
109	OT/2	818136	741603	0.47547
109	OB/1	798137	753870	0.48574
109	OB/2	802523	748194	0.48248
110	OT/1	814150	745887	0.47812
110	OT/2	811131	730207	0.47375
110	OB/1	799081	761243	0.48787
110	OB/2	802855	743431	0.48078
111	OT/1	812369	747554	0.47922
111	OT/2	809975	735115	0.47577
111	OB/1	794238	750300	0.48578
111	OB/2	803260	742359	0.48030
112	OT/1	810237	740308	0.47745
112	OT/2	806375	719492	0.47153
112	OB/1	793116	754712	0.48759
112	OB/2	796497	743797	0.48289
113	OT/1	809272	743679	0.47888
113	OT/2	803319	713591	0.47042
113	OB/1	787958	739210	0.48404
113	OB/2	797359	738136	0.48072
114	OT/1	808589	741419	0.47833
114	OT/2	795232	704528	0.46976
114	OB/1	783375	733952	0.48371
114	OB/2	792872	740126	0.48280
115	OT/1	811493	750525	0.48048
115	OT/2	793282	703005	0.46983
115	OB/1	778104	726805	0.48296
115	OB/2	789939	736640	0.48254
116	OT/1	807431	744799	0.47983
116	OT/2	793657	705038	0.47043
116	OB/1	772883	724258	0.48376
116	OB/2	794641	747722	0.48479
117	OT/1	804846	744070	0.48038
117	OT/2	798751	717655	0.47326
117	OB/1	773800	725739	0.48397
117	OB/2	792291	742496	0.48378
118	OT/1	804175	737633	0.47842
118	OT/2	790131	706681	0.47212
118	OB/1	776178	740509	0.48824
118	OB/2	788804	739143	0.48375
119	OT/1	803279	737950	0.47881
119	OT/2	787951	700886	0.47076
119	OB/1	770347	728515	0.48605
119	OB/2	784964	733416	0.48303
120	OT/1	801438	734813	0.47832
120	OT/2	779071	683751	0.46742
120	OB/1	767864	723095	0.48499
120	OB/2	784289	735264	0.48387
121	OT/1	798154	732907	0.47869
121	OT/2	777077	681590	0.46727
121	OB/1	756259	707274	0.48326
121	OB/2	781575	731428	0.48343
122	OT/1	793441	727363	0.47828
122	OT/2	775052	676420	0.46602
122	OB/1	756446	707499	0.48328
122	OB/2	778176	729727	0.48393
123	OT/1	794059	728763	0.47856
123	OT/2	773855	676685	0.46651
123	OB/1	752834	702714	0.48278
123	OB/2	773616	724286	0.48353
124	OT/1	791896	722275	0.47701
124	OT/2	774893	685129	0.46926
124	OB/1	750388	704385	0.48419
124	OB/2	772303	726035	0.48456
125	OT/1	785037	713442	0.47611
125	OT/2	770430	676765	0.46764
125	OB/1	753016	712490	0.48617
125	OB/2	770104	720457	0.48335
126	OT/1	780282	709475	0.47624
126	OT/2	764005	671602	0.46782
126	OB/1	745985	707528	0.48677
126	OB/2	764117	711872	0.48230
127	OT/1	780918	709051	0.47588
127	OT/2	762024	671777	0.46853
127	OB/1	738680	702539	0.48746
127	OB/2	758459	706000	0.48209
128	OT/1	778490	706695	0.47583
128	OT/2	759836	664720	0.46662
128	OB/1	738627	700585	0.48678
128	OB/2	757928	706249	0.48235
129	OT/1	775762	703481	0.47557
129	OT/2	757406	662736	0.46667
129	OB/1	733243	697531	0.48752
129	OB/2	756572	703076	0.48168
130	OT/1	773311	700685	0.47536
130	OT/2	751277	650485	0.46405
130	OB/1	731648	697995	0.48823
130	OB/2	750975	698650	0.48195
131	OT/1	771144	697638	0.47498
131	OT/2	754387	651433	0.46338
131	OB/1	724402	686935	0.48673
131	OB/2	751429	696260	0.48095
132	OT/1	766123	693823	0.47524
132	OT/2	743243	644531	0.46444
132	OB/1	725346	688497	0.48697
132	OB/2	746151	694554	0.48209
133	OT/1	766169	689123	0.47353
133	OT/2	747785	651996	0.46578
133	OB/1	714413	685391	0.48963
133	OB/2	742288	689020	0.48139
134	OT/1	759966	684165	0.47376
134	OT/2	734101	621951	0.45865
134	OB/1	717373	695215	0.49216
134	OB/2	739008	685518	0.48123
135	OT/1	756526	679751	0.47327
135	OT/2	738020	634242	0.46219
135	OB/1	700218	666741	0.48775
135	OB/2	734543	674185	0.47858
136	OT/1	751494	676620	0.47379
136	OT/2	724282	614771	0.45911
136	OB/1	702279	677094	0.49087
136	OB/2	730845	664897	0.47638
137	OT/1	749476	671918	0.47272
137	OT/2	727187	623356	0.46156
137	OB/1	693265	662864	0.48879
137	OB/2	727802	671505	0.47988
138	OT/1	742644	667974	0.47353
138	OT/2	720294	606038	0.45693
138	OB/1	695992	675212	0.49242
138	OB/2	724074	679728	0.48421
139	OT/1	741941	651088	0.46739
139	OT/2	739784	625678	0.45822
139	OB/1	687346	664351	0.49149
139	OB/2	722265	674562	0.48292


Posición:  1--10 | 11---------140 | 141-150
Metilación: bias |  ~estable ~40% |  bias
                    	   ↑ zona fiable ↑


Tasa de conversión — específico de TAPS
En TAPS, los citosinas no metiladas permanecen como C. La tasa de conversión se evalúa mirando citosinas en contexto no-CpG (CHH), que deberían estar casi todas sin convertir (~sin señal):
bash# Del output de rastair, puedes calcular:
# - % CpG methylation (esperado ~40-80% en humano)
# - Nivel de background en CHH (esperado <2%)

##############################################
# PASO 3: Llamada de metilación con rastair
#
# --nOT / --nOB: r1_start, r1_end, r2_start, r2_end
#   El DRAGEN ya aplicó trim de 10bp en 5' de R1 y R2.
#   Ajusta r2_start (20) según tu mbias plot.
#
# Output: archivo .mods por muestra
##############################################
echo "=== PASO 3: Methylation calling con rastair ==="

for SAMPLE in "${SAMPLES[@]}"; do
    echo "  Llamando metilación para ${SAMPLE}..."
    rastair call \
        --nOT 0,0,20,0 \
        --nOB 0,0,20,0 \
        --min-baseq 30 \
        --min-mapq ${MAPQ} \
        --threads ${CPUS} \
        --fasta-file ${FASTA} \
        ${OUTDIR}/${SAMPLE}_filtered.bam \
        > ${OUTDIR}/${SAMPLE}_rastair.mods
    echo "  ${SAMPLE} mods guardados en: ${OUTDIR}/${SAMPLE}_rastair.mods"
done

grep "CHH" rastair_output/T7_1_rastair.mods | \
    awk '{meth+=$5; total+=$6} END {print "CHH background:", meth/total*100"%"}'
    
    
CHH background: -nan%

    
##############################################
# PASO 4 (opcional): Convertir .mods a formato
# compatible con methylKit para análisis DMR
# (requiere script de Watchmaker GitHub)
# https://github.com/watchmaker-genomics/taps-foundry
##############################################
# Descomenta si tienes el script disponible:
#
# echo "=== PASO 4: Conversión a formato methylKit ==="
# for SAMPLE in "${SAMPLES[@]}"; do
#     python mods_to_methylkit.py \
#         --input  ${OUTDIR}/${SAMPLE}_rastair.mods \
#         --output ${OUTDIR}/${SAMPLE}_methylkit.txt \
#         --sample ${SAMPLE}
# done

echo ""
echo "=== Pipeline completado ==="
echo "Outputs en: ${OUTDIR}"
echo ""
echo "Archivos generados:"
echo "  *_filtered.bam     — BAMs limpios"
echo "  *_mbias.txt        — Perfiles de bias posicional"
echo "  *_rastair.mods     — Llamadas de metilación CpG"
echo ""
echo "Siguiente paso: análisis DMR con methylKit en R"
echo "  T7_1 = MNO912S5    (micronuclei)"
echo "  T7_2 = nonMN1112S6 (non-micronuclei)"


Siguiente paso: análisis DMR con methylKit en R
  T7_1 = MNO912S5    (micronuclei)
  T7_2 = nonMN1112S6 (non-micronuclei)


#######################################################################################################################################################################
Problema 1 — CHH background da -nan%
Esto ocurre porque rastair solo llama CpG por defecto, no CHH. El grep no encuentra nada y la división da NaN. Esto es normal y esperado — no es un error.

lopez_cascales@BM-581122AEE16D:~/LABMEMBERS/TSAIYING/TAPs$ head -5 rastair_output/T7_1_rastair.mods
cut -f4 rastair_output/T7_1_rastair.mods | sort | uniq -c
#chr	start	end	name	beta_est	strand	unmod	mod	no_snp	snp	coverage	genotype	gt_p_score	gt_conf_score
1	10468	10469	.	1.00	+	0	2	2	0	4C/C	99	6
1	10469	10470	.	1.00	-	0	2	2	0	4G/G	99	6
1	10470	10471	.	1.00	+	0	2	2	0	4C/C	99	6
1	10471	10472	.	1.00	-	0	1	2	0	3G/G	99	6


# ============================================================
# TAPS+ Methylation Analysis — Full Pipeline
# T7_1 = MNO912S5 (micronuclei) | T7_2 = nonMN1112S6 (non-micronuclei)
# ============================================================

# ---- 0. Libraries ----
library(data.table)   # make sure version 1.14.10 is installed (not 1.18.x)
library(methylKit)
library(GenomicFeatures)
library(rtracklayer)
library(genomation)
library(ggplot2)
library(ggrepel)
library(pheatmap)

setwd("~/LABMEMBERS/TSAIYING/TAPs/TAPS_analysis")
list.files()

# ============================================================
# 1. READ METHYLATION DATA (raw counts, not fractions)
# ============================================================

file.list <- list(
  "T7_1_methylkit_counts.txt.gz",
  "T7_2_methylkit_counts.txt.gz"
)

myobj <- methRead(
  file.list,
  sample.id = list("MNO912S5_MN", "nonMN1112S6_nonMN"),
  assembly = "GRCh38",
  treatment = c(1, 0),   # 1 = micronuclei, 0 = non-micronuclei
  context = "CpG",
  mincov = 5,
  header = FALSE,
  pipeline = list(
    fraction = FALSE,
    chr.col = 1,
    start.col = 2,
    end.col = 2,
    strand.col = 3,
    coverage.col = 4,
    freqC.col = 5,   # numCs
    freqT.col = 6    # numTs
  )
)

head(myobj[[1]])
head(myobj[[2]])

# ============================================================
# 2. QC PLOTS (TIFF / PDF / SVG)
# ============================================================

save_plot_3formats <- function(plot_fun, filename_base, width = 8, height = 6) {
  tiff(paste0(filename_base, ".tiff"), width = width, height = height, units = "in", res = 300)
  plot_fun(); dev.off()
  pdf(paste0(filename_base, ".pdf"), width = width, height = height)
  plot_fun(); dev.off()
  svg(paste0(filename_base, ".svg"), width = width, height = height)
  plot_fun(); dev.off()
}

save_plot_3formats(function() getMethylationStats(myobj[[1]], plot = TRUE, both.strands = FALSE), "T7_1_methylation_stats")
save_plot_3formats(function() getCoverageStats(myobj[[1]], plot = TRUE, both.strands = FALSE), "T7_1_coverage_stats")
save_plot_3formats(function() getMethylationStats(myobj[[2]], plot = TRUE, both.strands = FALSE), "T7_2_methylation_stats")
save_plot_3formats(function() getCoverageStats(myobj[[2]], plot = TRUE, both.strands = FALSE), "T7_2_coverage_stats")

# ============================================================
# 3. FILTER BY COVERAGE AND UNITE SAMPLES
# ============================================================

filtered.myobj <- filterByCoverage(
  myobj,
  lo.count = 5,
  lo.perc = NULL,
  hi.count = NULL,
  hi.perc = 99.9
)

meth <- unite(filtered.myobj, destrand = FALSE)
nrow(meth)   # ~6.1M CpGs expected

meth.df <- getData(meth)
sum(meth.df$numCs1 > meth.df$coverage1)   # should be 0
sum(meth.df$numCs2 > meth.df$coverage2)   # should be 0
sum(meth.df$numTs1 < 0)                   # should be 0
sum(meth.df$numTs2 < 0)                   # should be 0

# ============================================================
# 4. EXPLORATION — CLUSTERING / PCA
# ============================================================

clusterSamples(meth, dist = "correlation", method = "ward.D", plot = TRUE)
PCASamples(meth)

# ============================================================
# 5. DIFFERENTIAL METHYLATION (DMR)
# ============================================================

myDiff <- calculateDiffMeth(meth)

myDiff25p <- getMethylDiff(myDiff, difference = 25, qvalue = 0.01)
nrow(myDiff25p)

hyper <- getMethylDiff(myDiff, difference = 25, qvalue = 0.01, type = "hyper")
hypo  <- getMethylDiff(myDiff, difference = 25, qvalue = 0.01, type = "hypo")

cat("Hypermethylated in MN:", nrow(hyper), "\n")
cat("Hypomethylated in MN:", nrow(hypo), "\n")

write.table(getData(myDiff25p), "DMR_significant_q01_diff25.txt",
            sep = "\t", quote = FALSE, row.names = FALSE)

# ============================================================
# 6. GENE ANNOTATION — GTF GRCh38.109
# ============================================================

gtf_file <- "Galaxy4-[Homo_sapiens.GRCh38.109.gtf].gtf"
gtf <- import(gtf_file)
seqlevels(gtf) <- paste0("chr", seqlevels(gtf))

txdb <- makeTxDbFromGRanges(gtf)

exons.list   <- exonsBy(txdb, by = "tx")
introns.list <- intronsByTranscript(txdb)
promoters.gr <- promoters(txdb, upstream = 1000, downstream = 1000)

gene.parts <- GRangesList(
  exons     = unlist(exons.list),
  introns   = unlist(introns.list),
  promoters = promoters.gr
)

# Drop non-standard scaffolds from DMRs (e.g. chrGL000220.1) before annotation
dmr_gr <- as(myDiff25p, "GRanges")
standard_chroms <- paste0("chr", c(1:22, "X", "Y"))
dmr_gr <- dmr_gr[as.character(seqnames(dmr_gr)) %in% standard_chroms]
length(dmr_gr)   # 89

# Manual overlap-based annotation (avoids the annotateWithGeneParts internal bug)
classify_dmr <- function(dmr_gr, gene.parts) {
  result <- rep("intergenic", length(dmr_gr))
  result[overlapsAny(dmr_gr, gene.parts$introns)]   <- "intron"
  result[overlapsAny(dmr_gr, gene.parts$exons)]     <- "exon"
  result[overlapsAny(dmr_gr, gene.parts$promoters)] <- "promoter"
  result
}
dmr_gr$annotation <- classify_dmr(dmr_gr, gene.parts)
table(dmr_gr$annotation)

# ============================================================
# 7. NEAREST GENE PER DMR
# ============================================================

genes_only <- gtf[gtf$type == "gene"]
genes_only <- genes_only[as.character(seqnames(genes_only)) %in% standard_chroms]

nearest_idx <- nearest(dmr_gr, genes_only)
sum(is.na(nearest_idx))   # should be 0

dist_to_gene <- distance(dmr_gr, genes_only[nearest_idx])

dmr_genes <- data.frame(
  chr = as.character(seqnames(dmr_gr)),
  start = start(dmr_gr),
  end = end(dmr_gr),
  meth.diff = dmr_gr$meth.diff,
  qvalue = dmr_gr$qvalue,
  annotation = dmr_gr$annotation,
  nearest_gene = genes_only$gene_name[nearest_idx],
  gene_biotype = genes_only$gene_biotype[nearest_idx],
  distance_to_gene = dist_to_gene
)

dmr_genes <- dmr_genes[order(dmr_genes$meth.diff), ]
head(dmr_genes, 20)
dmr_genes[dmr_genes$annotation == "promoter", ]

write.table(dmr_genes, "DMR_annotated_genes.txt", sep = "\t", quote = FALSE, row.names = FALSE)

# ============================================================
# 8. FIGURE 1 — chr9 cluster plot
# ============================================================

chr9_dmrs <- dmr_genes[dmr_genes$chr == "chr9", ]
chr9_dmrs$start_mb <- chr9_dmrs$start / 1e6

genes_to_label <- c("JAK2", "GLIS3", "UHRF2", "KDM4C", "AK3")
chr9_dmrs$label <- ifelse(chr9_dmrs$nearest_gene %in% genes_to_label & !duplicated(chr9_dmrs$nearest_gene),
                           chr9_dmrs$nearest_gene, NA)

p1 <- ggplot(chr9_dmrs, aes(x = start_mb, y = meth.diff, color = annotation)) +
  geom_point(size = 2.8, alpha = 0.88) +
  geom_hline(yintercept = 0, linetype = "dashed", color = "grey50") +
  geom_hline(yintercept = -25, linetype = "dotted", color = "grey70") +
  geom_text_repel(aes(label = label), size = 3.3, na.rm = TRUE,
                   color = "black", fontface = "bold", show.legend = FALSE) +
  scale_color_manual(values = c(promoter = "#E08E1C", exon = "#028090",
                                 intron = "#5B6B79", intergenic = "#C0392B")) +
  labs(title = "Hypomethylation cluster at chr9:3.7-6.8 Mb (67 of 89 DMRs)",
       x = "Position on chr9 (Mb)",
       y = "Methylation difference (%)\nmicronuclei - non-micronuclei",
       color = "Annotation") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 14))

print(p1)
ggsave("chr9_DMR_cluster.pdf", p1, width = 10, height = 5.2)
ggsave("chr9_DMR_cluster.tiff", p1, width = 10, height = 5.2, dpi = 300)
ggsave("chr9_DMR_cluster.svg", p1, width = 10, height = 5.2)

# ============================================================
# 9. FIGURE 2 — volcano plot (downsampled for plotting speed)
# ============================================================

all_dmrs <- getData(myDiff)
str(all_dmrs)
nrow(all_dmrs)

set.seed(1)
sample_idx <- sample(nrow(all_dmrs), min(50000, nrow(all_dmrs)))
all_dmrs_sample <- all_dmrs[sample_idx, ]

sig_points <- subset(all_dmrs, abs(meth.diff) >= 25 & qvalue <= 0.01)
nrow(sig_points)   # sanity check - should be > 0

p2 <- ggplot(all_dmrs_sample, aes(x = meth.diff, y = -log10(qvalue))) +
  geom_point(alpha = 0.3, size = 0.8, color = "grey70") +
  geom_point(data = sig_points, color = "#C0392B", size = 1.5) +
  geom_vline(xintercept = c(-25, 25), linetype = "dashed", color = "grey50") +
  geom_hline(yintercept = -log10(0.01), linetype = "dashed", color = "grey50") +
  labs(title = "Volcano plot - methylation difference, MN vs non-MN",
       x = "Methylation difference (%) [MN - nonMN]",
       y = "-log10(q-value)") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 14))

print(p2)
ggsave("volcano_DMR.pdf", p2, width = 8, height = 6)
ggsave("volcano_DMR.tiff", p2, width = 8, height = 6, dpi = 300)
ggsave("volcano_DMR.svg", p2, width = 8, height = 6)

# ============================================================
# 10. FIGURE 3 — heatmap of the 89 significant DMRs
# ============================================================

perc.meth <- percMethylation(meth)
dim(perc.meth)

myDiff25p_df <- getData(myDiff25p)
key_diff <- paste(myDiff25p_df$chr, myDiff25p_df$start)
key_meth <- paste(meth.df$chr, meth.df$start)

sig_idx <- which(key_meth %in% key_diff)
length(sig_idx)   # should be 90 (or 89 once the scaffold is excluded)

perc.meth.sig <- perc.meth[sig_idx, ]
dim(perc.meth.sig)
colnames(perc.meth.sig) <- c("Micronuclei (T7_1)", "Non-micronuclei (T7_2)")

pdf("heatmap_DMR.pdf", width = 5, height = 8)
pheatmap(perc.meth.sig, cluster_cols = FALSE, show_rownames = FALSE,
         color = colorRampPalette(c("#028090", "white", "#C0392B"))(100),
         main = "Methylation (%) at the 89 significant DMRs")
dev.off()

tiff("heatmap_DMR.tiff", width = 5, height = 8, units = "in", res = 300)
pheatmap(perc.meth.sig, cluster_cols = FALSE, show_rownames = FALSE,
         color = colorRampPalette(c("#028090", "white", "#C0392B"))(100),
         main = "Methylation (%) at the 89 significant DMRs")
dev.off()

# ============================================================
# 11. FIGURE 4 — annotation breakdown bar chart
# ============================================================

ann_counts <- as.data.frame(table(dmr_genes$annotation))
colnames(ann_counts) <- c("annotation", "count")
ann_counts$pct <- round(100 * ann_counts$count / sum(ann_counts$count), 1)

p4 <- ggplot(ann_counts, aes(x = reorder(annotation, -count), y = count, fill = annotation)) +
  geom_col(width = 0.6) +
  geom_text(aes(label = paste0(count, " (", pct, "%)")), vjust = -0.5, size = 3.8) +
  scale_fill_manual(values = c(promoter = "#E08E1C", exon = "#028090",
                                intron = "#5B6B79", intergenic = "#C0392B")) +
  labs(title = "Genomic annotation of the 89 significant DMRs",
       x = NULL, y = "Number of DMRs") +
  theme_minimal(base_size = 12) +
  theme(legend.position = "none",
        plot.title = element_text(face = "bold", size = 14))

print(p4)
ggsave("DMR_annotation_breakdown.pdf", p4, width = 7, height = 5)
ggsave("DMR_annotation_breakdown.tiff", p4, width = 7, height = 5, dpi = 300)
ggsave("DMR_annotation_breakdown.svg", p4, width = 7, height = 5)

# ============================================================
# FINAL SUMMARY
# ============================================================
cat("\n=== Final Summary ===\n")
cat("Common CpGs after unite():", nrow(meth), "\n")
cat("Significant DMRs (diff>=25%, q<=0.01):", nrow(myDiff25p), "\n")
cat("  - Hypermethylated in MN:", nrow(hyper), "\n")
cat("  - Hypomethylated in MN:", nrow(hypo), "\n")
cat("DMRs on chr9 cluster (3.7-6.8 Mb):", nrow(chr9_dmrs), "\n")
cat("Annotated DMR table saved to: DMR_annotated_genes.txt\n")
