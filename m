Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730824;
	b=1CXcfOx+g0QOZfnHKHbWvYW/7Ri4TdRmRXF9PxuJn/LfTR1XqK/2F1cslYVC+k3gUj+k
	 kkrGPeCZIgrsi3fppgoje/nGmhZSWvqioyd8AOsass04BgOOrDEiKKZkLInu35hDlDJj5
	 FdmZp3Sc9BeNRSgWCZ2G4bj5KRcWS05rFBD5bG9KhjuzEADg7nN2vO6TcVei+ifP7haeI
	 9Xy1jehYro58MfjjeclE3/ZiFugX+5fc+O4F3MiGrtlcgaSe4EWwM/UX6WCOLLEll0g1F
	 ZqPT7T5nQN24rCe/XtTpvwW4VeuoW51K1ZtGe2QP8Ka1PIKK+V3S0OM039GrNJYx5/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z/o0HEVLqU0Zd5Ib1HVUENSAgRg7/fzGTvzJsCYnwuY=;
	b=q6seD0CDcGEbmrNF8NDP1qWr58mcofftbcIpqrVSQRhpjuOXBtrbcwb22AMa+tBaUYZj
	 tqCQeKuU1wFcna/8WXCcEVqU/UxpWSGVc24LH3mtzReLxaQz9swYdPgFImlSnB64KIWFx
	 QWntg/k+g0FBxZXyQmsFeLhESBcrFwmGm0JXfaZzdnDiZAbDcITSayDmyg3F1yKV8WGMY
	 4u5+G+bkfsv84CkjySRq46mD+aiqaYN2bP6VHUEiqrIkNYTlVrHSMx4SK06bxRd8fnfow
	 VSo0LFfg0UlftuMTDdHGKufUnCKfVVPietGofBJLvHpJxx1Le9lmEItF7N9wYolxSuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHcK5T92;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CC3606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 11:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHcK5T92
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BAD81F0092B;
	Tue,  8 Dec 2026 11:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730824;
	bh=Z/o0HEVLqU0Zd5Ib1HVUENSAgRg7/fzGTvzJsCYnwuY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QHcK5T92SKUsXACexO0WVe+Ia1zxUnNRfZ38T1LIQ8xs+fRf+8lKjDPkOcqS88qBN
	 C+2zq5ov4ZuobXchEvtpar0cZbhOk3KmxsR5/zGvgiMWE8HSdzDT27fzerhIo5TF6Q
	 wsyk5uiOLAUApWzjqd5SotmYaEuGVTUwNhNu/b+wFPQuxaVGel58EYPHeGSLIm3YqI
	 yHCS3mA56i55qd8aVTOTirGZ7lhvHNv+UZkScQyHwXVJ438NrG6SEw/94E5KSluS7P
	 /IQz7oi3t8bu3bvz52glfAL3v1C9esqvM1Veq6nkuDm9cmvJv1GhqdlTU0HurWHf+J
	 AQcVr8c/nx7Lw==
Message-ID: <sashiko-outbox-256362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/virtio: do not release fd 0 when execbuffer setup
 fails early
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?67CV7IOB7ZiE?= <z2ad0nam@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <CAJ3pJaVq1i3XGAzQOgiR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com>
References: <CAJ3pJaVq1i3XGAzQOgiR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com>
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
Date: Tue, 08 Dec 2026 11:53:44 +0000

> Hi all,
>=20
> This patch stops a failed virtio-gpu execbuffer from releasing the
> caller's file descriptor 0, which happens when virtio_gpu_init_submit()
> returns early before out_fence_fd is set and leaks the file on fd 0.
>=20
> The patch is attached as a plain text git format-patch file, because
> Gmail web turns tabs into spaces inline. It applies with git am on
> drm-misc-fixes (10e698163e92) and on mainline (36727e33dc6a).
>=20
> The reproducer is a short Python script that runs as an unprivileged
> user. I can post it if that helps with review.
>=20
> Thanks,
> Sanghyun Park
> [ ... ]
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/20260909092805.5135D1F00A3E@smtp.kern=
el.org/
> Fixes: e4812ab8e6b1 ("drm/virtio: Refactor and optimize job submission co=
de path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAJ3pJaVq1i3XGAzQOg=
iR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com?part=3D1
