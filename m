Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267723;
	b=fUebTy6remcw3sJLZ8B6/SSGvirTI/3AVHsYkK623rQnUUcyMFVrTxd0vvYLdGM8s4Ks
	 vlEt/auHNEkto9OQFsh9lm9H4I13mRQsWrv/zRykXOn6UYqSxQvA4E8jmfa9webJ39NC7
	 3rQEbtoIDSrCv49KWWrg/2nuALbV7HsEChcT0pNScgUxuUMe8ZNa6MNQsVWf+yv3kUd9r
	 o68rNMvd8Y5vAakCaCGtQhCFhzdFN2cHdWFVNAUK0ls8+3kQ4prTnDDMx5LRv/IZuOx7T
	 SobQDI9kPMOgT98+DNDfBsUafJqx1o3oOHV5woY7WH3Vsd9KVQFxpxSIYKEviVGiynQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZW3xZVz6cHqiTvC8NAMjjyi8F0CfPaTPF7KX1XjdkFo=;
	b=Yp06g9bW8oWK7xmkUoGnbwKjUqsdaIeY6plXVxtNw+z30HCoNOfTRO2cJ6bfIZWogql7
	 rnoIs/5oYAvSEACbb+5X4poH4kZx4XpAvECC9EIZIH4PN20N8UMpdpsrwpku6OOnkiMeb
	 p47i1Gxpay7uXrwhlpp9nvGkPnRDxjxwBniAR/lVkICPHN4UbEDyKNXsxlL7HoMpWlDOz
	 mnYGbiXO5VFCRBOitZqHF41J796cSVSjBkafBbyVrdLDWzcgg8go2fV8E1B+7NEV501IW
	 vBuK44KbCcaRAyWVLL4GdBnt239NO5X7luWd/fCUMBldrRazaeIXgHIn2bENWE7pxMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXSzmhDf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B167606A69C
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 17:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXSzmhDf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6072B1F00936;
	Mon, 14 Dec 2026 17:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267722;
	bh=ZW3xZVz6cHqiTvC8NAMjjyi8F0CfPaTPF7KX1XjdkFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OXSzmhDf6iedRzUcNqz7WNbuAIpshGxG1JoNoGh1dhx87vT6amv6F5i6PBjlZF3Yi
	 PbUyFjvxqYdG0BjreYwfvTFD6tLPIfGIHtyK0MYyjQg2oho/bvNkh0eU23vwVFu/sD
	 0j960oCXpwvWj6b4a6ASfDE6UhLtF2lqZQrSDlpKQxiidFkjsubkwbLzLn/QKV5l+C
	 7G68JpxphlCQjhCG/b0lDPPR/sR1Nofq7VrYdNYmJAkWDbKQ9vS2kOYUDQEUYftZLr
	 lJojphavagLmgeajV1Bupvbp8DpUa1vVZz0uDXL7gHogNM/n5/5l6Ns0L1a0iwSt1v
	 /RIuikxv1+iTA==
Message-ID: <sashiko-outbox-269103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vdpa: miscellaneous spelling fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214165759.1734488-1-dmantipov@yandex.ru>
References: <20261214165759.1734488-1-dmantipov@yandex.ru>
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
Date: Mon, 14 Dec 2026 17:02:02 +0000

> Correct spelling here and there as suggested by codespell.
>=20
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214165759.1734=
488-1-dmantipov@yandex.ru?part=3D1
