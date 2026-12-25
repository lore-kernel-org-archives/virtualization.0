Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170308;
	b=xOtTjQ8By9/irI0Exlt3/jjLL623fcDlixrcg55p0RDAyDWrsKaWn/pwjtlC75M5xg3A
	 3QOVEMmRxIGb63plDb8tA8g9lM7QQJ+QWoIfsT1d+wrGrzjZyo6ETyaCt77Yhvfy5aZdD
	 j0ptpcyXaLpYiR6CBA/zWv0GpcucwxUuskX0lIz29w43qEYtlnxGqmSUTMZ70jZG+t5xk
	 O3mvyB274k9kcSWcNb4LlngvjxScF5Mt6GCRIckHvcroyap5WxPd8n9rKmf9pOwoUUG15
	 kUSJbZ7ISZN7rhnbkUA20A79kg2W0GYnEQZ0uhtmxUOVLlidqNSm8eoZHaqUVPBWgQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tGpXzQoBwnWNnZtNuQvyzvEXWEkdj595vCvKCfLmSMQ=;
	b=5ST9tX/YmAam7Xn9TaNTx4oDCxwjhNAowHek45N4bUP0yDgnpkeSapHwdNUYp/ppXkdq
	 P6KCPIoSbeeYB1/WV1Z9NZqUDuKzeNfCuwhvRGJ8ueiH/ElV/lTdeHVBI/TS5+zzkSE+w
	 EQn45PwroPxNsLVlnNVoJ6SFcXpnE+3ppJunjKWxgJFefeXqgJn/GTUP/7/R6Pmimr107
	 mGigz0N/hxRdzbn7+ZJCRqXxXiovhHwps0z6PWGBRDi1KQ13TftPJ1DJi0SNVEfucRueG
	 NnzF9nVaQGQJCDha7PoHXNBR0DDZ27czTxNdmbMBWVWXMCA8pPxAqDDgfsXdkWa+6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMnxwInC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B44606A31A
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 03:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMnxwInC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EAD51F000D9;
	Fri, 25 Dec 2026 03:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798170307;
	bh=tGpXzQoBwnWNnZtNuQvyzvEXWEkdj595vCvKCfLmSMQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KMnxwInCS9gPMPrOqgWXcgeM5HKWagVMrOVPAia1RsRxkx84BEgGsmV7Y1yhHlebV
	 RpKJlo3ols4xCfNxYf5NbazQ8exu1hDLJzHH2YHps1thsUMZuU0LcaxkxkBvv647Vt
	 PcUk+6LVSERxFLzO3l4yrOidIhaUaSazn5kNtei5vO0Hh6s1O1a1PFmz2mriSNDhP7
	 Ose8AALG3JFFwyZ7EnJd/VtnACa6IfPsz1mJisD4kh3U4e7q9x7GIQPiQjkkadlONQ
	 oFJDuTOpbTWkyFgpWUvF+mDFlRNR8lUoMO66dyVn74S+MCmyY6lham36CtLy+PbCKR
	 9I0B07RO1kRDg==
Message-ID: <sashiko-outbox-287870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] virtio-net: ignore announce requests without
 GUEST_ANNOUNCE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingshu Liu" <17868388227@163.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261225031413.95196-1-17868388227@163.com>
References: <20261224154417.75606-1-17868388227@163.com>
 <20261225031413.95196-1-17868388227@163.com>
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
Date: Fri, 25 Dec 2026 03:45:07 +0000

> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
>=20
> virtnet_config_changed_work() acts on VIRTIO_NET_S_ANNOUNCE whenever
> VIRTIO_NET_F_STATUS is negotiated. It does not check whether
> VIRTIO_NET_F_GUEST_ANNOUNCE was negotiated.
>=20
> A device may use this status bit for announcement only after
> GUEST_ANNOUNCE has been negotiated. Checking the bit unconditionally
> means the device cannot use it for any other purpose.
>=20
> Ignore the bit unless GUEST_ANNOUNCE was negotiated. Link status
> handling is unchanged.
>=20
> The issue was found while testing virtio-net feature and config
> combinations.
>=20
> Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
> Cc: Bin Yu <byu@xidian.edu.cn>
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225031413.9519=
6-1-17868388227@163.com?part=3D1
