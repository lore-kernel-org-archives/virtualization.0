Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144356;
	b=zcX6liHwcP7iZ+iMYyGFdwLURD1ALMgxE87A2Rf/A9Z6dmzNxVTDP56xi5Gqma/ZiEbA
	 eEezyZjqHxsF1vnPnGtcxFyTVI0nXO/ZI4WQRPM5IGWB80+0UWyDl3Rr2keFZQgGiNtgI
	 lbaKyakBAbi0ulyITlqFPG1R28Dv5BQYslTHIqfgg2WBr0HTHXM/fpVKVs2zq37qrSz3Q
	 UTgaJ/jHxvbTm10G1uxX4rtmSkbeMxBNXlgUxyPuWDL/jU0AHJL4kFSxhQfT4LDGwDtXV
	 3yKDtfuzANFwQbvpwqEkuJEEADzbkteki1wTCRKbbn3hv21ZuFZfHniBJo8YE0Kp1Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144356;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PztjvyRweZozQ8AzMuiTusZMv5AEeJRJY0NQuMuVVX0=;
	b=bmMbIy8AtuNtpL2ZMDeC2rlIt2LScaaXvBJd7es5xDFAXcQ0DJuuN5kHvoXQyHONnONj
	 LyeSxG0aiIhj0yqSpc66UxJP4eLkFMAobQc7xp4ImTGWtS1kKa87tzEzvPrz7blA3BG3K
	 43hH+1fWUw/TTdKF/3+RHlzC6FrmfzW5AdZkGKQYP0bjSDuNA8kjz2BQ4uwhx5HpUaGn+
	 D7NG5ngFRzUa2dYrxyDccs4r0WHf17TSezre/b8goVMFrzc341yQvI98jacCxBGELAsOz
	 xvEsKtm1SMWByJDmVSPPakLahDPY7jDrprvQlou7rtvwx80TJRM6wUeFwU+nRv/URWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l40vjhCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58F2606A31D
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 06:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l40vjhCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB4F1F00936;
	Sun, 13 Dec 2026 06:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144355;
	bh=PztjvyRweZozQ8AzMuiTusZMv5AEeJRJY0NQuMuVVX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l40vjhCSksdU1mp4RHlQnVcQudYWCNR+UtO+ON/UoqsED7Vfm+627fiYP1z16/3Tq
	 IbT9c0jenJe0ljwjBGhScJlHzOckcL9E0RwWX5ZDoGp9cVvCcC4HFQqBWdXlSB8F9w
	 KErsy1NOh4/0Nh4AcWEL4+PrwefoUPkmmW05iFWbqqqbtjXd7GOyqLyBbKZvz5xQ9Z
	 ATeZbyxUI75eysvYYwQRpUtAihPX2aho2/LasAslvMQtofUDmvdHrcYD9SIbDc495f
	 DYA7l9fUcv32Wt4B5Yb82dA7kf46htI7cJmVqgWBcKyy0+aXL1St9DwshlRmya03fs
	 K4tdKqoPzEgkw==
Message-ID: <sashiko-outbox-266369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwrng: virtio - use the virtqueue passed to
 random_recv_done()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261213063400.1522688-2-oss.patchbox@gmail.com>
References: <20261213063400.1522688-2-oss.patchbox@gmail.com>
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
Date: Sun, 13 Dec 2026 06:45:55 +0000

> random_recv_done() takes the virtqueue from vi->vq, which probe_common()
> sets only when virtio_find_single_vq() returns.  The virtqueue is live
> before that, so a device that sends a used notification that early (the
> spec forbids it before DRIVER_OK) makes the callback pass NULL to
> virtqueue_get_buf() and crash the guest.
>=20
> Use the virtqueue the callback is given, as most virtio drivers do.
>=20
> Fixes: 08e53fbdb85c ("virtio-rng: support multiple virtio-rng devices")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213063400.1522=
688-2-oss.patchbox@gmail.com?part=3D1
