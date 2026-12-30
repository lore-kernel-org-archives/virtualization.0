Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612045;
	b=B8wJqY+Jeh7hmZgAO7LFcj0oR2OC5x/cHFbNmjDP6+EUebCn/9neET9k0jAgbSOROXuS
	 k0YT2sYW07+8ndxkOUgy5cPKANIJJq6Re0uCGGWuzpbJLaPavOGm7z7pA+KipSLhB77nG
	 WUDtRVgLzr/RcwB+6MBDSmmTgAloEtOt7xKpb2+z/5R1xxCL71RaU9LiZf6ghZw04Rhpe
	 gSphcITKiyjdJqe/w3olDhk7D/90jE2iuJulGfWkZr7FVYHzMxDPeb6GP3vJH4vLawH7c
	 ILzyf+zIXx/nQb158dlglpQeMSAWQ2JRSgkuw1hYUIsea38wk2nttc0ATDwO2+qj+YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iNYnFquqCuaCGuhNpXrjQ/dRkfGiLM9iJfy7XVL8rQU=;
	b=E8cGidSuDZ6VHNd4ySfFYnVEPj88xZdv7+z0tM1CjEzE8MXV0sbbTK/3mfMEDBhxysdO
	 PdQ0WdWbYTuLJ5ZCE/++jClYrn+Vztr5Ysh7A5I0gFhVVsFuykfiuMqIZAJCZtvS88qVc
	 YNB5WSGh6VD+YTIE31udTpSDQsCL3i2OgCAsH1VaqKFMgmXuIntsHmvk1KS+iggRiIocr
	 p2ychaJp4rl435/xV34RFGJGvFIcFWo8yIt++XL/ot8zTe9psuNqjQawthzHJANJFiy6k
	 LOj8oqLC7QYYe7ZkUb7EkQAZqQOrGRmgZus170qLrw49WShRROupTYOK/DmRCn5C5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTQ5OVqD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B1A606A31F;
	Wed, 30 Dec 2026 06:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTQ5OVqD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 101201F000D9;
	Wed, 30 Dec 2026 06:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798612045;
	bh=iNYnFquqCuaCGuhNpXrjQ/dRkfGiLM9iJfy7XVL8rQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eTQ5OVqDVfVQAs/H8ZakFqpV2/P+wwH1ELIRXsqceGNFfVqGRkKhf1Ch0H5pse0Jf
	 wSvdKapTOnynrqD4+x8nbNLkUQnYmdZXzgMeQh2j5wVrUdwdMaAAvq0a8M9nELhgoj
	 eFAo1sDvI2DZBOZmOm45dIhYTwsFMsgzo79hCR3ti0EPkNWaKM0JzFPYfKUfdRYJ47
	 3BBFs0htLZrxCG3KrpSFH4JXgW4XJ2f0RzPHEOHgO3fB7Oo5Yi5bwv6U82qnL08DRL
	 uf13cm7n25Kx6mny6UufbgdUo8KpL42U3WTR4K7gAUX8NwOs/5VyNbW0WZcE3KD98v
	 AraLedNXikV/w==
Message-ID: <sashiko-outbox-292349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/25] drm/msm/dcp: Add HFI display definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-6-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-6-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:27:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] drm/msm/dcp: copy-pasted comments misdescribe HFI property IDs
- [Low] drm/msm/dcp: HFI wire structs embed C enum members instead of
  u32
- [Low] drm/msm/dcp: hfi_display_ltm_event_resp reverses dcp_addr_h and
  dcp_addr_l
- [Low] drm/msm/dcp: hfi_dp_sink_capability_flags uses 0, 1, 2 instead
  of bitmasks
- [Low] drm/msm/dcp: HFI wire structs use host-endian types without
  CPU_LITTLE_ENDIAN
--

commit 9e13f73d4aedc95c40d4688a6ace1a0be4b1ba65
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI display definitions

This commit adds the HFI display protocol headers defining commands, events,
payload structures, color-management descriptors, and property IDs for the
firmware-delegated DCP display pipeline.

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display.h b/drivers/gpu=
/drm/msm/dcp/hfi/hfi_defs_display.h
> new file mode 100644
> index 0000000000000..c01a001409ced
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display.h

[ ... ]

> +/* Dim-layer configuration. */
> +struct hfi_display_dim_layer {
> +	enum hfi_display_dim_layer_flag flags;
> +	u32 stage;
> +	struct hfi_display_color color_fill;
> +	struct hfi_display_roi rect;
> +};

[Severity: Low]
Should this wire struct use fixed-width u32 instead of embedding a C enum
directly?

HFI payloads are serialized verbatim with memcpy() in hfi_create_packet()
and read directly from received packets, so C enum members make field width
and offsets compiler/ABI-dependent (for example under -fshort-enums).

The same applies to struct hfi_display_power_event_data, struct
hfi_display_hpd_status, struct hfi_misr_config, and struct
hfi_batch_mode_info.  Other enum-backed wire fields in this header already
use u32.

[ ... ]

> +/* Display mode sent to firmware. */
> +struct hfi_display_mode_info {
> +	u32 size;
> +	u32 h_active;
> +	u32 h_back_porch;
> +	u32 h_sync_width;

[Severity: Low]
Should the multi-byte wire fields in hfi_defs_display.h and
hfi_defs_display_color.h use __le16/__le32 instead of host-endian u16/u32?

hfi_create_packet() copies these structs verbatim to little-endian firmware
without byte-swapping, and CONFIG_DRM_MSM_DCP does not depend on
CPU_LITTLE_ENDIAN.  On a big-endian kernel, timings and DMA addresses would
be sent byte-swapped without sparse or compiler warnings.

Either use explicit little-endian types with conversions, or make
CONFIG_DRM_MSM_DCP depend on CPU_LITTLE_ENDIAN.

[ ... ]

> +enum hfi_dp_sink_capability_flags {
> +	HFI_DP_SINK_CAP_MST,
> +	HFI_DP_SINK_CAP_DSC,
> +	HFI_DP_SINK_CAP_FEC,
> +};
> +
> +/* EDID and mode information. */
> +struct hfi_display_event_edid_info {
> +	u32 controller_id;
> +	u32 stream_id;
> +	u32 link_rate;
> +	u32 lane_count;
> +	u32 bits_per_pixel;
> +	u32 flags;
> +	struct hfi_buff edid_modes_buf;
> +};

[Severity: Low]
Should enum hfi_dp_sink_capability_flags use BIT(0), BIT(1), and BIT(2)
instead of sequential integers 0, 1, and 2?

Every other flag enum in this header defines power-of-two bitmasks.  If a
caller tests edid_info.flags directly with bitwise AND, HFI_DP_SINK_CAP_MST
(0) will never match and HFI_DP_SINK_CAP_DSC / HFI_DP_SINK_CAP_FEC will
check the wrong bits.

If these are intended as bit shift indices rather than masks, a comment or
non-_flags name would avoid the mismatch.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display_color.h b/drive=
rs/gpu/drm/msm/dcp/hfi/hfi_defs_display_color.h
> new file mode 100644
> index 0000000000000..7a474e0c55b75
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display_color.h

[ ... ]

> +struct hfi_display_ltm_event_resp {
> +	u32 event_type;
> +	u32 dcp_addr_h;
> +	u32 dcp_addr_l;
> +};

[Severity: Low]
Are dcp_addr_h and dcp_addr_l intentionally reversed here compared to
struct hfi_display_ltm_buffer and the RGB/PA histogram event responses?

Every other 64-bit address pair in these HFI headers places the low word
first.  If firmware encodes LTM events the same way, decoding this struct
will swap the upper and lower 32 bits of the DCP buffer address; if the
reversed order is a firmware quirk, a brief comment would help.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_properties_display.h b/drive=
rs/gpu/drm/msm/dcp/hfi/hfi_properties_display.h
> new file mode 100644
> index 0000000000000..34a4220393f41
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_properties_display.h

[ ... ]

> +/* The DPU LLCC IB vote for LLCC(SDE_master_on_MNOC->LLCC). */
> +#define HFI_PROPERTY_DISPLAY_LLCC_AB                                 0x0=
0020014

[Severity: Low]
This comment describes HFI_PROPERTY_DISPLAY_LLCC_AB as an IB vote rather
than an AB vote.

Copy-pasted comments also contradict HFI_PROPERTY_DISPLAY_MISR_CONFIG,
HFI_PROPERTY_DISPLAY_COLOR_LTM_QUEUE_BUF,
HFI_PROPERTY_DISPLAY_COLOR_LTM_CLEAR_BUFS, and
HFI_PROPERTY_DISPLAY_COLOR_AIQE_COPR.

HFI_PROPERTY_DISPLAY_LSR_WB_REPROJ_CONFIG_EXT,
HFI_PROPERTY_DISPLAY_INPUT_FENCE, and
HFI_PROPERTY_DISPLAY_ATTACH_OUTPUT_LAYER also have truncated comments
("Configure." and "Attach output layer before.").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D6
