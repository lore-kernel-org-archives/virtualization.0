Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231920;
	b=JMnVsEzKEPWi9fMGeuFFU8+2cMqa2zPGRFn+G8ALU8oXW2xB3wA//accefKR5OyWqj1o
	 RK7CdFjpAqytYkbtDEv3Q/jl43I07LdlOAjtpFPOPeyoQsycUxoCdC5NDcyfnn1eeZTRP
	 w1gJ35CKE5v0z2mv+HiHTDwkxI8gTBduoVbcQacdfOquSdQpoHIYe4sid5VIE9Nl628xg
	 TN+tT32qOv4qK/DYpkLv8Rz6dEZAjtBiF7ynX0QRA/R4oANgRA+WSTefqr/rdaoXC7MWW
	 Sw8m6FOVAqTyoFu7rElmOftGCpTuIwOwza8jJ/C5I1KWFHBW69IREydkOcSLgLlsnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dy+yJ7c30WSJO8JUK7RZd0rZ078eRE9V8g+FM0l91kk=;
	b=b+LkFwurnre2fvMSegwlCYWxAkDvMR12yMecWoK8cLN2MEkFCcfy3XOaOnRasns5Mp8C
	 yvmlL+zdtOPDLnyo2/NpUuko9A5p7UccLi9oImCmTv5eAP9WWiVmc8RCpFCCcd+LGkVzp
	 xY8fBG1a3d6CPD2loPFnygQ5Ue0zNfcnJnZJc0UO7rLWzo0SJR1+02mNRt+WzcPc0JFPs
	 9M+hlE52IIeJb3FQ6g+gPWw02OIlFEdsbqChXw6fVOc35XhTvub0w2NoJAhZhKwnzyd/l
	 utuG/nBqZICylplGCafmDtmuH+AHz/d3J7JJKcNEHBOtsiVsQvGQqIIYIg4nXDYV1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amfxQ16c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BD3606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amfxQ16c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D0D1F01563;
	Mon, 14 Dec 2026 07:05:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231919;
	bh=Dy+yJ7c30WSJO8JUK7RZd0rZ078eRE9V8g+FM0l91kk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=amfxQ16c8E6xejYXRuKS6MjF8bf9I3jcAFIq8zyBuDOmqBmOpblmvmkaG2r1KTREv
	 Ud/UmQeQpfxXX2O91AvqTaHbo18gM7cvClgjIAcKcZL1OaE7xfDO+2S9kDcR1i3OUz
	 8lSsofapWQ4tsmCD5KB4JQoR5z5mW6Iy9CD614fQ7BSGcSg/jKNqi7Lj+S5zXo23qS
	 eSN4uVUzv2P/DylaGzxbZM6qK+HBZTn8awVP0sehFHByrMCrY8cg4HDQwTjW3ddmv3
	 lDPXFSqTrXABB0SD7WPpryuw0XlnbjehaPm9WQOHMbDdGrDF0mLC6ZJ2YpyllQ8COL
	 Q/n3twLJLVNeA==
Message-ID: <sashiko-outbox-267952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost-scsi: serialize TMF worker flush with
 VHOST_FREE_WORKER
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214065000.13671-1-physicalmtea@gmail.com>
References: <20261214065000.13671-1-physicalmtea@gmail.com>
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
Date: Mon, 14 Dec 2026 07:05:19 +0000

> vhost_scsi_tmf_flush_work() calls vhost_dev_flush() from system_wq
> without dev->mutex. VHOST_FREE_WORKER can free a worker while the flush
> uses a pointer obtained from dev->worker_xa, causing a use-after-free.
>=20
> KASAN reports the stale mutex access in this path:
> BUG: KASAN: slab-use-after-free in mutex_lock+0x77/0xe0
>   __vhost_worker_flush
>   vhost_dev_flush
>   vhost_scsi_tmf_flush_work
>=20
> The worker was allocated by vhost_worker_create() and freed by
> vhost_worker_ioctl() before the TMF flush re-acquired worker->mutex.
>=20
> Taking dev->mutex in the TMF work would deadlock with vhost_scsi_flush(),
> which holds that mutex while waiting for in-flight TMFs to complete.
> Use a per-device rw_semaphore instead, with readers covering TMF device
> flushes and writers covering VHOST_FREE_WORKER.
>=20
> Fixes: 59b701b99e2d ("vhost-scsi: Use system wq to flush dev for TMFs")
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214065000.1367=
1-1-physicalmtea@gmail.com?part=3D1
