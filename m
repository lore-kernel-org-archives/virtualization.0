Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611832;
	b=1moantgO5IKEWPW2gB8uiYKkvuNR0Mgu6CAWYES8K0++q+h7ZIzH4fxyxOr0Jwah6wlL
	 qT9CIRxrSQ99y7oRq82BUGqPtsDUWbwCo7AjTMSMcS5JnRWH3kbDWfdDJwxSd0ta0KwUQ
	 5Wwe3mhz+CZ3LO9whCpaiaI8J9suBwEZ6CTABjfREo0LvMEe6fEp3v/ZHKPM1ENtoXcPl
	 /rr1UFblv5+cxqJmHV+hBAL/4QneuCTMgYpyyFkXiWPx6Xgepz40YDvlXpNjO76hE3RAF
	 mPdV0NbKWspaTJys6q97vZFB1HEo8J7IpVMBTz4WdzQUy5tIwdEj/ULMCos4zp9KOqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PgZ9lZT/7HGtsLwn1cRe7c9JXkz9QDVxXmMZpiMGtcI=;
	b=O8Nb4HXLFUT5B5FL5HcKPGquxZ3ep7tyelxVyxhotXl/o0RDf0jvsCvuvDoPFDc4mr+k
	 ValBRXyOmsyAbUWxIqC15weEAG2sVImZSqPAVa6Z401RwA+dQYajm6wNh/n7BmsK9mCtS
	 F57CHBi4IKnBxFZmdNW8U1QYfeu3cStixK+lTkkStw2Uk5a/1UfQFZnZ7YcnvyBDX+MKK
	 MXwS8Q+en6cFND3tw/yUgi5/jJ1UErHn7HbZG0gryvApZwwDq5SYA6iDtmDEfOX9plafA
	 fEFBYaOBwtW/WA3Kt9LF5YORD7P6EGN3+wykAHaiAlS/2BMp15NotJk/AUEYa7MP1rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMDwi6E6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD3A606A31F;
	Wed, 30 Dec 2026 06:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMDwi6E6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81801F000DA;
	Wed, 30 Dec 2026 06:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798611832;
	bh=PgZ9lZT/7HGtsLwn1cRe7c9JXkz9QDVxXmMZpiMGtcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IMDwi6E6lJXcs2Zr2vDJ4qw8c3zujrs7QrTuKNoqY/UQ+ERbumwgVibUDPyrV5ESD
	 oJWRCzxyDcBjpt6uVFbC0fk5XEKIYSm/AAnNl5cU3gqB2fKfzOkhDvtp0kI0iw02xb
	 9MY2kYe8HkjONtt1AUsGnOYsJI8fIYSgX3QDDy/Dr6RuMX6qARMJp+O0GwUb9TVx6X
	 yjhIjXfLYCf5herL7AGX9GZW4GdSylhuwEsuM20VZy+kDmKSKrWiQdc1IpPGW++AzE
	 cdSCH9bhFKK5MkBDB1SsJXcaQgogr1+C5tMoXVCy1A/eaIugicwBlg1IGeqhaN71Bp
	 6fTI8Y2wYMZvA==
Message-ID: <sashiko-outbox-292342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/25] virtio: Add vendor-specific device ID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-1-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-1-a036104d5bbf@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 06:23:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] virtio: unallocated VIRTIO_ID_VENDOR (52) exposed in UAPI
  before TC approval
- [Medium] virtio: shared VIRTIO_ID_VENDOR breaks virtio_bus matching
  and probe fallback
--

commit 4841b730c08c9c47f968e1a15f516b37348ea7ff
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

virtio: Add vendor-specific device ID

This commit defines VIRTIO_ID_VENDOR as device ID 52 in the VirtIO UAPI
header so vendor-specific VirtIO functions can share a single device ID.

> diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_=
ids.h
> index f9056af0c6223..9a8b6a6a03a48 100644
> --- a/include/uapi/linux/virtio_ids.h
> +++ b/include/uapi/linux/virtio_ids.h
> @@ -70,6 +70,7 @@
>  #define VIRTIO_ID_GPIO			41 /* virtio gpio */
>  #define VIRTIO_ID_SPI			45 /* virtio spi */
>  #define VIRTIO_ID_MEDIA			48 /* virtio media */
> +#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */

[Severity: Medium]
As reported by Michael S. Tsirkin on v4 [1], can VIRTIO_ID_VENDOR (52) be
exposed in UAPI before formal OASIS VirtIO TC allocation?

Once exported in include/uapi/linux/virtio_ids.h, device ID 52 becomes
permanent ABI and maps directly to fixed transport IDs such as PCI device ID
0x1074 in vp_modern_probe().  Merging it before TC allocation risks a
permanent ABI and protocol collision if ID 52 is assigned elsewhere.

[Severity: Medium]
Does sharing VIRTIO_ID_VENDOR across multiple functions of the same vendor
break virtio_bus driver matching and probe fallback?

virtio_dev_match() matches only on (id.device, id.vendor), so when two
drivers claim { VIRTIO_ID_VENDOR, vendor_id }, virtio_dev_probe() runs on
the wrong driver first.  Before drv->probe(), it sets VIRTIO_CONFIG_S_DRIVE=
R,
finalizes that driver's features, and latches VIRTIO_CONFIG_S_FEATURES_OK.

When that driver returns -ENODEV, virtio_dev_probe() sets
VIRTIO_CONFIG_S_FAILED without a reset.  Since __device_attach_driver()
keeps probing and virtio_reset_device() only runs in register_virtio_device=
(),
the next driver probes a FAILED device with the wrong features latched.

virtio_uevent() also emits MODALIAS=3Dvirtio:d%08Xv%08X using only device a=
nd
vendor IDs, colliding across functions of the same vendor.  Likewise,
virtio_device_of_init() and virtio-device.yaml only match virtio,device34
with no vendor or sub-function discriminator.

Supporting multiple functions under VIRTIO_ID_VENDOR requires bus-level
sub-identification, differentiated modaliases, and resetting the device
between failed probe attempts.

[1] https://lore.kernel.org/r/20261224034535-mutt-send-email-mst@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D1
