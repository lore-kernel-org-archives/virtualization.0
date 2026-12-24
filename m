Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092731;
	b=OEhqUXKFAJgrdjY96xxbHAeaA1gxAjtjbSUUowpkXQUrBgo3aQrXBxS0kEU/I29pNan+
	 aCKGhUdO4hw6EnAcYM24qXNXVICZ2lhYh2Mi8NjPYUxAqfikQLctW4GCJpPXrGJSVFnSx
	 pcMXhzbhycFo+XSR/oKTZX3hxRzD1le1fxgqsxDmMEvXNfTxUIwD4xIrf+oYVyGMJdS2L
	 wPSWJSTolx9vyGmOVnJbDsgNu9wOxskGKYWtFys/HjcNYfdiUp/E8IcgtZfB9/W1UjWak
	 QvyvWsGgOTPw9LGogYjB4JYLLf/KqPCtYFfXjVXKr17bXtihzkFWdWU8N1tSsUJprkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IjY13wupncKMH88ZGpuA9hjRwBvegnZVR1s44+92Fbs=;
	b=zfPBGzBrNfLqGn9XXyRRtwJPzKvXa5m7gPRm8dm5mM4t084lTNDsBNeolP/qW3QZOpBp
	 TrgSSZ3Aj1Omfk1cuazcymYKdJSACUqFthN1gJ3dD0d2PO0dtVGe5g/e+aY6cr5TRtKxM
	 eWT9LpwvqYCq3sWlaS9tbJnEqd30X52R6hSkHcVRjPW0fmLfddvuXt3EJnISLt6DHnhCe
	 GIyJ8pjZgS3Ug78b7YMNysogQeGVdXdJZgMvnw80rWWT0C37gEAUTvclwRXD5/zWYZCnY
	 oceivoJj3aJZvYonbgPSyOTOOgnZLaxo8qSXemhOJve/kjNCe/dUxHZ15/cQS5QKthg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0oHMlUw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848E2606A31A;
	Thu, 24 Dec 2026 06:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0oHMlUw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 343F41F000D9;
	Thu, 24 Dec 2026 06:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798092731;
	bh=IjY13wupncKMH88ZGpuA9hjRwBvegnZVR1s44+92Fbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a0oHMlUwo4FlBEiV/WTuf8t7oQZ8HZ+9z4k8WRcCfuPHl+H9y7I+eaONJPVvehuG9
	 N5U1hFJD/9giYiC13Dqt5B5mADbG66EP3L8PjApI+Ca3kqur6OZgKT0FZEmg883B6S
	 opBLAcQ/R30Oxn+SOsOjP3kzGUvEc5WoL9FFsgdx/cbM3BLN9lArHABm6OE5zsTLvr
	 4A4g0Fpho9UT8114HV9mthLAF3W7b52UlHPkjELxVsHW1JvQ/cE3F4dp0pOPs/cKes
	 ZGfxk/HEsLqEFSFvCpcRmN/ESwACGEdEnWiUwe72JWQVaeP4M7JxUuQKxlHWprYCg6
	 xHnzV8CrP9coA==
Message-ID: <sashiko-outbox-286919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/25] drm/msm/dcp: Add HFI panel definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-7-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-7-cc623f1deaa0@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 06:12:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/msm/dcp: decimal-as-hex gaps in enum
  hfi_panel_dcs_command_type
- [Low] drm/msm/dcp: missing BGR order in enum
  hfi_panel_color_order_type
--

commit 87329ab892261611c066c77f13d98baafe50658d
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI panel definitions

This commit adds HFI panel command, data structure, and property definitions
for initializing DSI panels and issuing DCS transfers through DCP firmware.

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_panel.h b/drivers/gpu/d=
rm/msm/dcp/hfi/hfi_defs_panel.h
> new file mode 100644
> index 0000000000000..a38d778898b2d
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_panel.h
> @@ -0,0 +1,287 @@

[ ... ]

> +enum hfi_panel_color_order_type {
> +	HFI_PANEL_COLOR_ORDER_RGB_SWAP_RGB   =3D 0x1,
> +	HFI_PANEL_COLOR_ORDER_RGB_SWAP_RBG   =3D 0x2,
> +	HFI_PANEL_COLOR_ORDER_RGB_SWAP_BRG   =3D 0x3,
> +	HFI_PANEL_COLOR_ORDER_RGB_SWAP_GRB   =3D 0x4,
> +	HFI_PANEL_COLOR_ORDER_RGB_SWAP_GBR   =3D 0x5,
> +};

[Severity: Low]
Is BGR intentionally omitted from enum hfi_panel_color_order_type?

The MSM DSI hardware definition (dsi_rgb_swap in
drivers/gpu/drm/msm/registers/display/dsi.xml) places SWAP_BGR between
SWAP_RBG and SWAP_BRG, and other DSI-backed enums in this header preserve
the 1-based hardware order.

If DCP firmware follows that ordering, omitting BGR shifts BRG, GRB, and
GBR off by one on the wire and configures the wrong channel swap.  Even if
firmware only defines these five entries, BGR panels cannot be represented.

[ ... ]

> +enum hfi_panel_dcs_command_type {

[ ... ]

> +	HFI_DCS_CMD_PRE_RES_SWITCH              =3D 0x00000008,
> +	HFI_DCS_CMD_RES_SWITCH                  =3D 0x0000009,
> +	HFI_DCS_CMD_POST_RES_SWITCH             =3D 0x00000010,

[ ... ]

> +	HFI_DCS_CMD_PPS                         =3D 0x00000019,
> +	HFI_DCS_CMD_ROI                         =3D 0x00000020,

[ ... ]

> +	HFI_DCS_CMD_QSYNC_OFFS                  =3D 0x00000024,
> +	HFI_DCS_CMD_MAX                         =3D 0x00000025
> +};

[Severity: Low]
Are the decimal-as-hex gaps in enum hfi_panel_dcs_command_type intentional?

The values jump from 0x0000009 to 0x00000010 and from 0x00000019 to
0x00000020, skipping 0x0a..0x0f and 0x1a..0x1f, while sibling HFI enums
such as enum hfi_display_event_id in hfi_defs_display.h use contiguous
hexadecimal numbering.

If DCP firmware expects contiguous IDs (0x00..0x18 with MAX =3D 0x19),
commands from HFI_DCS_CMD_POST_RES_SWITCH onward will send the wrong wire
ID.  Even if firmware froze these values, HFI_DCS_CMD_MAX evaluates to 37
for 25 entries, so documenting the 12 unmapped gaps would avoid confusion.

Also, HFI_DCS_CMD_RES_SWITCH is formatted with 7 hex digits instead of 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D7
