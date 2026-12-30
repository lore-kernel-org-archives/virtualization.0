Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600342;
	b=pgTImsDEOSr3O6kThExLMNpOAlBE8blnzgXkwa6JYhbYXYKB9CQj+VzMWLPv9Cg5Yux9
	 Y6KBBfkgoGVmHaeR0gE90ESiEIyERlboXgy5OTcXn56hBr6doXd0VXUwgoQ2/K/8xrSJ4
	 0TeeOTvvO6QGWBPHirbv9DL+tvgfbbVbXmcm2gMKC2i3LeCD37QPs1vI2BUogdoylbkdN
	 aElbtTmYwjbJAXojAdnE0HGY5TvEvYn/w3z23FDDJ7FPiSr8Q5V2AEyiV4coG1Z4I6ZTp
	 mImDzPw6QqlYqsGmhJ88aee2AuT3NoEiRmRcS+8EdMC1n9S7NPTDVwsIAkolVbbl3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600342;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bq7NSpslXh0YCfxEkpfI04X/joCbEYcSLX5OtCjGtXM=;
	b=KFHXf7GJdYbWIpPtgrdP784Bc/mcYCLJDJKCl6dIULIrb9bugn78M0MIVHyEM6BtjSJ9
	 YfDYxQLDrvhFr+yJ8/WoRQqIzsjsSOcmJzP3wQjeYhSuUuw2+5sMGsSdFPvLgnLHKLE7A
	 CNuQNFQ3dudaU/kterSEOcBZniwOgeKjtdc65mr0VLac0o2nyDL+P6oTPXNHkRxOLx77d
	 Iua2x+RcsQaXbE8PwxR5UikbWft1UrUS4YHfw7z5eIGqwft8xQuN6muAJcwc6ZW8NhNzi
	 syrk5iujyr+PgInfd2DUgi8qXvnCQ7LghD4aw0IjVcgxO6UTFCBFNMsaunYmeZLke2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHgRmjOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEDC606A684
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 03:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHgRmjOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 706A11F000DA;
	Wed, 30 Dec 2026 03:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798600342;
	bh=Bq7NSpslXh0YCfxEkpfI04X/joCbEYcSLX5OtCjGtXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aHgRmjOmizyXiWH591HIxFCN47TkYTJPkuI3PL9vzaXti3IRNpAlu1xKBSDlhgpwl
	 iKI9VfsLuz7HGBVbDJ2Ow4ICEn48gycB8Kh8I5HaD/WKR4SAJTrr8hu30NIvtIC+S/
	 WUmnFWt43xkJ7kZe0HDa9ng+ybadUl6xlJX7/8+mVhiA8SGzwMmPceahkdiP4ZL/8s
	 /jKMOc8k7ovOUz9Cfry1Bl+lfxkwIxTgK2HO8irTum1xMnJksNHKIq+SnrSvODdoKL
	 sAV2qrVnl1ZREfX9qJsR4D6VgRfSLrwuVX4eUUyLSDwic5MMBUedWxtCMW3hgUc0dO
	 UGeguLRcSCEDw==
Message-ID: <sashiko-outbox-292274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v7 0/2] virtio_net: restore the receive filters on
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229031147.4958-1-yanhaishuang@cmss.chinamobile.com>
References: <20261229031147.4958-1-yanhaishuang@cmss.chinamobile.com>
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
Date: Wed, 30 Dec 2026 03:12:22 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("virtio_net: restore the VLAN filter table on resume"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229031147.4958=
-1-yanhaishuang@cmss.chinamobile.com
