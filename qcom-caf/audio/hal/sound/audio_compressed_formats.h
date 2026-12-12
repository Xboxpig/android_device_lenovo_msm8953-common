#ifndef AUDIO_COMPRESSED_FORMATS_H
#define AUDIO_COMPRESSED_FORMATS_H

#include <stdint.h>

#ifndef COMPRESSED_TIMESTAMP_FLAG
#define COMPRESSED_TIMESTAMP_FLAG 0x0001
struct snd_codec_metadata {
    uint32_t length;
    uint32_t offset;
    uint64_t timestamp;
    uint32_t reserved[4];
};
#endif

#define AUDIO_COMP_FORMAT_WMA 0x00000007
#define AUDIO_COMP_FORMAT_VORBIS 0x00000009
#define AUDIO_COMP_FORMAT_FLAC 0x0000000A
#define AUDIO_COMP_FORMAT_WMA_PRO 0x00000017
#define AUDIO_COMP_FORMAT_ALAC 0x00000020
#define AUDIO_COMP_FORMAT_APE 0x00000021

struct snd_generic_dec_wma {
    uint32_t super_block_align;
    uint32_t bits_per_sample;
    uint32_t channelmask;
    uint32_t encodeopt;
    uint32_t encodeopt1;
    uint32_t encodeopt2;
    uint32_t avg_bit_rate;
};

struct snd_generic_dec_flac {
    uint16_t sample_size;
    uint16_t min_blk_size;
    uint16_t max_blk_size;
    uint16_t min_frame_size;
    uint16_t max_frame_size;
};

struct snd_generic_dec_vorbis {
    uint32_t bit_stream_fmt;
};

struct snd_generic_dec_alac {
    uint32_t frame_length;
    uint8_t compatible_version;
    uint8_t bit_depth;
    uint8_t pb;
    uint8_t mb;
    uint8_t kb;
    uint8_t num_channels;
    uint16_t max_run;
    uint32_t max_frame_bytes;
    uint32_t avg_bit_rate;
    uint32_t sample_rate;
    uint32_t channel_layout_tag;
};

struct snd_generic_dec_ape {
    uint16_t compatible_version;
    uint16_t compression_level;
    uint32_t format_flags;
    uint32_t blocks_per_frame;
    uint32_t final_frame_blocks;
    uint32_t total_frames;
    uint16_t bits_per_sample;
    uint16_t num_channels;
    uint32_t sample_rate;
    uint32_t seek_table_present;
};

#endif
