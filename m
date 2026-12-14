Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215470;
	b=OVu01t5ko3uQTFlHmzWAT8eF33gKFXf03m+NQ3HurHXXx53S6G5MfYS6fN3Y2oMs3jsx
	 Tfml7ZuhJDtC+6RKkQ1i2P/e6iaazdciRJG4o0Y/iMt5DuWtC9G3xaf5e2IZkov5mkirl
	 cE+rFiHWLI3tsSmh7ByAXmkHSRBu1V62duZm3fPDa3Y6roNPEzAv4LWeG4LM0H8teurz8
	 YegAdfUhFAtT/2fLC5TST0179DLSxXHEwhDtYkcf6i+8STnv2mSYMGqpZH9RxwibYCN4p
	 dl4ExZpHieKxi2MyfaWjB7+Nlh/s36nqR2uDrvUaw6DcNNK1Bs0J7qFuOuiviPFg87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MsEejFfom593yfi1B6c0Qj7xf1JhkuD4FvX7m9AQ/dQ=;
	b=4xX1ILN2dbo0DsNDf8RbpZuc9u8IqSbVFf+M3MT9Ve1lSFMBjPl/l/ON1KoHwpDxfSwL
	 cthHNn4UPRwtFIdHnkUSLq+HJPhapn3VgLOZ7OtfwePy0ThG35IWO4QRHXW4UrXzwEl82
	 FBhNVivloYvNq2+wx3YYgqOE0ZD72crKYL86ucWuYxEg7HRXwPB6ToDMj0zp5gmGVt0dy
	 JuTD8nMW2BL8yKz+joDLcwn6vJ35qSKcjg8WyUoUrz0TV+e5oi8vRYKK1hrPeIGlkYg2f
	 ZTqPWB61TR37N5L9Uva6WBT+WRnrQp0yTtkqakOGvb7uDVmypVRRtM/AOPi4pD2rWBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbCSPAQy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFAA606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 02:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbCSPAQy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61DDD1F00936;
	Mon, 14 Dec 2026 02:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215470;
	bh=MsEejFfom593yfi1B6c0Qj7xf1JhkuD4FvX7m9AQ/dQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cbCSPAQykTlNQ/hR701w4S9tTle7Apd++GiwkhMqnh64ViSJ1Qb2xNU1zAq5/2up0
	 a9cAHjVctDKTm8CRLtf1K/m6A9K4AGPct6myfoBGGoMJH6m8WYM1/7TIycZGYxLajK
	 fsp5xnDNJivHiKxttUzyevanTpIcCtvcJxqVd7CCg2zFBoLTpKdKsSgHcqwTXkZJBb
	 hBU7HzdWyNjo9Uk/NKh7Hf/t3OeGaw+RCNEMNaeOYKXK2YzuvRTfkta+rLIrsvW2B8
	 BxdJQQAVbhV2txv3SjTouz/9NVEtNKkC8YYmwq0dBBDP5CjFmJ1UV06RcRVS25oKk/
	 Ab6v3SNNBwUfg==
Message-ID: <sashiko-outbox-267653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tools/virtio/ringtest: kick pending buffers before
 guest sleeps
Reply-To: sashiko-reviews@lists.linux.dev
To: zhaoguohan@kylinos.cn
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214022309.41837-1-zhaoguohan@kylinos.cn>
References: <20261214022309.41837-1-zhaoguohan@kylinos.cn>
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
Date: Mon, 14 Dec 2026 02:31:09 +0000

> From: Khan Zhao <zhaoguohan@kylinos.cn>
>=20
> With --sleep, run_guest() calls kick_available() only once per 'batch' bu=
ffers.=20
> If the inner loop ends earlier, the guest goes to wait_for_call()=20
> without telling the host about the queued buffers.=20
> If the host is already in wait_for_kick(), both threads wait forever.
>=20
> Kick any pending buffers before sleeping.
>=20
> Fixes: 481eaec37e91 ("tools/virtio: add ringtest utilities")
> Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214022309.4183=
7-1-zhaoguohan@kylinos.cn?part=3D1
