Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581846;
	b=iRkgwuLOkrDoKn8dyfKgmW6UcqdX4DCT7DOR6LlX4rOfLkE/2GcIDigShn2NZlbWb71j
	 esNYz+botVhuVhLsshV7rRkXfbQhlO+TEawrr7H6CRTQ4JOcYKe9NWYZBLgmEMZ+WHWUx
	 kePeTOhne0dNX0z/5AI5PapoPLqrTghxUulaBJldIO/+hcHeqgIhubVvVumlCfLmeBYh7
	 Kd0OeORPJlnEOscScRV9F7kbdDZQ3srR2kgHvUlCa4iS+rdSwED4ngYkkfYHHjavLOcVi
	 rN20vW24eQ8eSrdRoPgyOQ+hRtH3y6UUnDG7DFpIm7hVvQ+9d4jqGaB1z2ZEN/tMyWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N41QH9G//8RUHClRTEUxZvbo10WWXGDn7JzL/ThIJRo=;
	b=vZmNIQ6NOYZOME8VHtBb469zQTWG5MjSeVxep2RSubVnN/oay2COprTwuS0jwzJ95N8Z
	 Y+HQS0jF0SVLq/mgAsBA1HCXrNE0ReFC1Bz/lDhiSAkoEuFMqU5aaXwxQYa1fV7DuIyuc
	 wbd/ZU8hmeonuq9JbugJJmX3aNlJjKsn/QmV3b5d223vQKWSMZZPePlo6sc/tjq3yip8p
	 sbvInArhg3B0zz7O5s96KxKfnusdZnDFmNvpNTEiJRIA1n0Ia0m+p3dOApITIoWfl7ee+
	 RFfMalJxeCojvnB7UX0HzxjOSpD1vUiiJjubB3AF8jxa/DJufrrBfyRsBXdo7NEKZug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekmiZPC3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74353606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekmiZPC3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDFCD1F000D9;
	Tue, 29 Dec 2026 22:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798581846;
	bh=N41QH9G//8RUHClRTEUxZvbo10WWXGDn7JzL/ThIJRo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ekmiZPC3xAZr/5UI7D9+CxUTEBfBMG04uR8K4HpNBeqco6FTmaEP69Esjz02xD78w
	 54/QKbR7SEf3QSaLiJiHdZhOQvf/Oo8LLob0b6qNcHuy+0ROvnOUZQ9yZMyVLYoXg7
	 Ah4lrzFJ1ExPlVj7pdqk8rFK+SzRe8iWZXVgUgi+6l7NcKVtMuneX/KTH9T74BWBM+
	 q4jhP/tCwciZlVZhD/BtUul11vxO6DEl13DjhYSVAXFL1GBOIjdqNOiLNCf0+MHn/7
	 edAkh0Ik+wa6D3lS/o1GWIdUCqRQaLYdWrrOIf4bUzZpRNPNxBQwF2l3z8V+SjnhKl
	 EyMl6cA2MR3jg==
Message-ID: <sashiko-outbox-292119@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: virtio_scsi: Set up the queue locks before
 finding the virtqueues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229215406.334549-2-oss.patchbox@gmail.com>
References: <20261229215406.334549-2-oss.patchbox@gmail.com>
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
Date: Tue, 29 Dec 2026 22:04:05 +0000

> virtscsi_init() initializes each queue's lock and records its virtqueue
> only after virtio_find_vqs() returns, but the virtqueues are live inside
> it. A device that sends a used notification that early (the spec forbids
> it before DRIVER_OK) makes virtscsi_vq_done() take an uninitialized lock
> and use a NULL virtqueue pointer. On restore, the pointer still names
> the virtqueue that virtscsi_freeze() freed.
>=20
> Initialize the locks once in virtscsi_probe(), before the virtqueues
> exist, and let the callbacks use the virtqueue they are given.
>=20
> Fixes: 139fe45abc22 ("[SCSI] virtio-scsi: split locking per vq")
> Fixes: 10f34f64d3a5 ("virtio-scsi: push vq lock/unlock into virtscsi_vq_d=
one")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229215406.3345=
49-2-oss.patchbox@gmail.com?part=3D1
