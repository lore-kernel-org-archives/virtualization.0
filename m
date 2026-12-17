Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525384;
	b=NEf2K2i2qeeI5tGw6dYThpZIar5fSuRQz2/vuQxiIYIoEyO9d40PdvL6fcLK1alZbm+n
	 VdUyFRgDa8R29wscf7AfqapaShGwJDwXqTa2Nqtq1shzJ0gBNsXJRZKx/AvZFU0wu3noZ
	 Age+LyqNfGAiRv/KIVKVt/O1tIu0wvVT+oj5ojQWwr0kcOVoifRjBpCFU6wpgCDSGztUR
	 512QUtU8+OACjNFP7tYQbREvXRK0u8JCcUt0uEVeruWT1LW+lc4KYYUEerXsZtMRG1yUK
	 dZqeg1fXD1nPuWfwijrxPfrDURQ+EyMAdMTazCDkRgykb7/HH966TLSUvvRh+Qg/PnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VNNOmy4c8hvdNvLt5fdTk+nJ5M2Q5H8UO82avOMxZEs=;
	b=dAfYwjPwgPvL6Tr0U9KUcWyJh5ahyPlJKBIKq04jYZ5T3f1DG5bOl7fgwkb4DOIwjuRn
	 GU/DfnBScMdkkaPcDPaUlHz56JXB0Lw4UMmV2ic/e513XBL3S5Y8gsLIsK7EO9dTrIL1O
	 JI4eGD55kgoWwQA2d2Q1PvrVSNO/j+lTRlSQrQpQYyc5toSxkt5aeIoLR598wanAubWSo
	 xa5DBFYseOwF2CbBrTsi74CsVZxPz5twXpq4BxG6rb5aVSwzKs1FeOuLESjXjIrJITXzX
	 Cd/Lu9qaVsEqjGLuT4IrwJp0sejKRdV2WbkqngQymgP6VrFcroWHT1g0qI4W5YgswtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThkqhPTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A047C606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThkqhPTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 152401F000D9;
	Thu, 17 Dec 2026 16:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525384;
	bh=VNNOmy4c8hvdNvLt5fdTk+nJ5M2Q5H8UO82avOMxZEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ThkqhPTndnExQTKpgJXfVBQSUKeO8a8fCAeB1k9Xw811peNyQ79Q6B5oV2qf1eXCx
	 gjXWUL+708enfpRdhQOB49d3ep9h52nT6dn+uZBAavBDuazThQTaRkfE6Gn+ZVkY1Z
	 ckdQmGX8y4R5up0RQqkzvRvhBpIMbyLAZrUTG/LKWuXzCLTo03rDjJDS/ct2wP0fbL
	 gRyVAeLE1nwKEwlZlWB8hu+OXLWs+ZMMDX0BF6SKjkijIJ5b1s/E+JgGKvuArfOwZ/
	 ux2jtWkRtF+z6QOdZMDxF3JFipluPQMG7+0vF6NeFMpe6xOntwMYfiKuOMt7k2cyfH
	 mffixMX5iIlIQ==
Message-ID: <sashiko-outbox-275666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/14] virtio: add the VIRTIO_F_DMB feature bit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jasper Wise" <jaspwise@amazon.co.uk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217161924.1174113-7-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <20261217161924.1174113-7-jaspwise@amazon.co.uk>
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
Date: Thu, 17 Dec 2026 16:36:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] virtio: commit message misstates VIRTIO_DEVICE_F_MASK vdpa
  netlink effect
--

commit 6950d9f7ee05a78e46ae93fe77ac87308280feeb
Author: Alexander Graf <graf@amazon.com>

virtio: add the VIRTIO_F_DMB feature bit

This commit defines VIRTIO_F_DMB (bit 44) and VIRTIO_DMB_MEM_TYPE_COHERENT
in include/uapi/linux/virtio_config.h, and raises VIRTIO_TRANSPORT_F_END
to 45.

Link: https://lore.kernel.org/virtio-comment/20261109143451.60558-1-jaspwis=
e@amazon.co.uk/

> Define VIRTIO_F_DMB as 44 and raise VIRTIO_TRANSPORT_F_END to 45, so
> virtio_dev_probe() preserves the bit into finalize_features() where a
> transport can act on it. VIRTIO_DEVICE_F_MASK derives from the same bound
> and moves with it. vdpa reads the bound as VIRTIO_TRANSPORT_F_END + 1
> while vring_transport_features() stops below it, so the mask drops bits
> 43 to 45 from the device_features vdpa reports over netlink, one bit
> beyond the last bit a transport can act on.

[Severity: Low]
Is this description of VIRTIO_DEVICE_F_MASK accurate?

In drivers/vdpa/vdpa.c, VIRTIO_DEVICE_F_MASK is only used in
vdpa_nl_cmd_dev_add_set_doit() to reject ambiguous per-device features
during multi-class device creation.

vdpa_dev_net_config_fill() and vdpa_dev_blk_config_fill() report
get_device_features() directly over netlink without applying the mask, so
raising VIRTIO_TRANSPORT_F_END to 45 does not drop bits 43 to 45 from
netlink-reported features.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217161924.1174=
113-1-jaspwise@amazon.co.uk?part=3D6
