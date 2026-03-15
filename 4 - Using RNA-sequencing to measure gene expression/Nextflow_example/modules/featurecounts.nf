process featurecounts {

    container = 'quay.io/eqtlcatalogue/rnaseq:v20.11.1'

    input:
    tuple val(sample_name), file(bam)
    file gtf

    output:
    tuple val(sample_name), file("${sample_name}.counts"), file("${sample_name}.counts.summary")

    script:
    """
    featureCounts \
        -p \
        -C \
        -D 5000 \
        -d 50 \
        -s 2 \
        -a ${gtf} \
        -o ${sample_name}.counts \
        ${bam}
    """
}