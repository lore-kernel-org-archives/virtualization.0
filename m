Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185460;
	b=UKsdNV1KLmdvavLSVtjtRoepag2dt5aGE2yEKcU2nE3SLo8NOPb8Sa81kLfaHsPzQ9ls
	 saq8ytAN6sx/3RFlPGFxEEgTHdA4K2/WWuJZhdQWDWdya7rXvCf0iLsfAYTg3XAXKOOSy
	 yzr/L2+MsDITHBqvHoE+xoMJ+ZQjr9i+SEGCts3c3WSf5MwXE7n1urr1hQcXLi/V9cPyP
	 qwspdqIBp0MAnQsucxWbZkZom/B9Pd1bu9wYXxk0M/GfGh3/QO0E5IOVGiE9fpt362UTv
	 nGxLrYCYTPuPBYnI/hOhvibsGXKzJHLuX1OZfOjsRhRl6LJPl507sQNXxgRICccvFew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qxCVCboYxLzTZRdq5J/z1/FTabkrt+zqqjwQP/wEgHo=;
	b=R2pVHzTIE/oq6N/tpVslwOURuAmpWBaY17SL3PvLA3cF0HO5L54nBdu/4Jjlez9brQdc
	 d87GeGuSUNcIsNis37WRadg4KTldhTynOMHi/LW6Ddg3ev6Oq+wok2XL2tdinoZUnJonh
	 E4LZu2kY9sBVODmIdC4CQ16sHvea8FPUX3wa+iMr+iZexeNRQqdnuYjt6vtNYCyjCnxQ+
	 AGxuwRyb/M/7fKFfqGaBvTgA7Tpg34r+rhQ5EV809ijpqaVTC/4ztnNKPXrYmwfPCuZlx
	 xR2F6E99Sj/2z1AVnvurazL8tNuUeBLalMT4LHjj0eYSn2CEYvt2k93N+ycJwAZqzhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="du/WvvXl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B3D606A31A
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 07:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=du/WvvXl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350871F000D9;
	Fri, 25 Dec 2026 07:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185460;
	bh=qxCVCboYxLzTZRdq5J/z1/FTabkrt+zqqjwQP/wEgHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=du/WvvXlrA/WcQb8fVl9hoAadgfg+heW68WDSYfNTqvcKz2qy1EtlCT1sqwpigkNW
	 UCm1ozrktCd7QxwcskEW+PxHz6U+gGHmGOKo1WvjPfjFBsOHMmYH+BHaSgtX3++VO6
	 i2cQEQz9yzsvfgA8wY+frhV9DsectJ/dcNJun+HUESSaoE/iHD5Y3vncDTyjWRlnl+
	 y+BFw0mUu4otNg9TRcerNJrxFrcwd6Y1ouFnf3QaOK11pLa2o8u/CPi4MVr0rIkb8P
	 qXuLskRQtC3Y2Y50y7ehZBUPFXaT6n66yrug67xSpSIquC1DsyFFx22NqNeTJR9krD
	 gwH7AJFkGW9jA==
Message-ID: <sashiko-outbox-288029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] uapi: virtio_ids: fix comment description for
 VIRTIO_ID_9P
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junichi Uekawa" <uekawa@chromium.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261225075530.3333996-1-uekawa@chromium.org>
References: <20261225075530.3333996-1-uekawa@chromium.org>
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
Date: Fri, 25 Dec 2026 07:57:39 +0000

> virtio-9p is a file sharing protocol (Plan 9 filesystem transport), not a
> console protocol. The "console" comments for VIRTIO_ID_9P and
> VIRTIO_TRANS_ID_9P appear to be copy-and-paste artifacts from
> VIRTIO_ID_CONSOLE and have caused confusion in downstream databases
> such as pci.ids.
>=20
> Update both comments to describe virtio 9p as a file sharing protocol.
>=20
> Fixes: 3ca4f5ca7305 ("virtio: add virtio IDs file")
> Fixes: d61914ea6ada ("virtio: update virtio id table, add transitional id=
s")
> Signed-off-by: Junichi Uekawa <uekawa@chromium.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225075530.3333=
996-1-uekawa@chromium.org?part=3D1
