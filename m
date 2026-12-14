Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232723;
	b=Mf1hyjYWygeOuZ9VaThlv/eZ5b9LjwlR86jn7AOcefGHrjg03ajEu8YO4/YHx2qnBJ0E
	 5OPpCXsRn5Ysp2AB2omZjG86wbyUFCs8SA2py/KDNJd0vOx7JTeb4ndtMgsCL9rRY/cwd
	 ys6mcNARt7So5IuAHbkLmH65Pz0OO09FZ4bgxq27aacgRVMSudYhL3vqoRg6nCeNzLX+9
	 9fjr0eCxgs8nt6jnpU/lx9Up42jqyONB+tDZ92Fdgfg4R3bF/xtgFzRcjCzULcrdn9Qji
	 /bm5lrb2RAS+18+S+W+/dGEG+8NEcWdLwGU0A4aG70mkRW88XtaPZtEcdxOxJh7GIig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EW5CBs+Z6zA8aJYIeLE3JrDLiVnRZ1V7+qdbB2r5A20=;
	b=OemyMaj3jggWIhDKlXRbW5MDlcBzd00svcFc2qtIB7f2MBtwiaL63wxgjutMEiI+QgsL
	 5pS7lETPMp/70VhYAJuToU3hEQUsBVgRP4bieVIkXYcaPLU2ZQDB7DaIr/P95b7lmyh+2
	 HY4rSrR8oQ7RwpS2LizGrMeZrJy48+K1vTBSQ2ME3L8lYHVC/Xe5YXTGbBmgjDs34bABg
	 c+ySYRF72OZPQBlyRkcn/UGfQsJfWrETWYGgsYRKnHOCNzRgsGSzvm8XFtUj4SKT6+xJ5
	 tbuQ7AL6bFMoP3htTqQUwgbr0Db/F0sY7rS/7Gszh2s9vJWB1igrq62vMGI/OLBtCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2aRw6vy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99792606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2aRw6vy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07BBE1F00936;
	Mon, 14 Dec 2026 07:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797232723;
	bh=EW5CBs+Z6zA8aJYIeLE3JrDLiVnRZ1V7+qdbB2r5A20=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O2aRw6vyDmyMyAyP7nn+oOL8IU7CxkjfVk5ViUB3+5w6iMzNcUYkYHCZPt6HyiWt/
	 XeqIOPbmOtd6ikbvZlTgipiwZol6envaKWwuH44UyTEyYLw7I9u7i28hLjiP0YISpF
	 QJMJoww0yXkrMykuPg8v0QAQwByKwvvOKIklgCPE7K6lZTgk1LSI4wCDROjyvMJ6Ru
	 d4BI/aPgCoHL1lFIu+yWBQVEsU7+31uTCA7EsfQ/B9Hd4CmLYEEGUV2pvusB6r8mEv
	 wNYpZ9OcbZra91ObIDN6HbvC+plKjSXKY/lvljF9qb0dKPCkItQl3XxZFYTGa03wnv
	 UURNG1OoPngSg==
Message-ID: <sashiko-outbox-267967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost-scsi: require NUL-terminated vhost_wwpn in
 endpoint ioctls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214070733.14714-1-physicalmtea@gmail.com>
References: <20261214070733.14714-1-physicalmtea@gmail.com>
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
Date: Mon, 14 Dec 2026 07:18:42 +0000

> The endpoint ioctls pass vhost_wwpn to strcmp() and string formatting
> without checking for a NUL terminator. A name can extend into the
> following vhost_tpgt field and match a configfs target name longer than
> the vhost_wwpn array. SET_ENDPOINT then saves an unterminated name.
>=20
> On release, that saved name can fail to match the target, causing
> vhost_scsi_clear_endpoint() to return before clearing the TPG's
> vhost_scsi pointer. The device is still freed, leaving a dangling
> pointer that LUN link and unlink callbacks can dereference.
>=20
> SET_ENDPOINT accepted a non-NUL 224-byte WWPN. Closing the fd and
> linking a LUN then reported:
>=20
>   BUG: KASAN: slab-use-after-free in vhost_scsi_do_plug+0x44/0xf0
>     vhost_scsi_port_link
>     target_fabric_port_link
>     configfs_symlink
>=20
> During release, t.vhost_tpgt was 0, so cleanup's strcmp() failed to
> match the target name.  The object was allocated by vhost_scsi_open()
> and freed by vhost_scsi_release().
>=20
> Reject SET_ENDPOINT and CLEAR_ENDPOINT requests without a NUL byte in
> vhost_wwpn. This also ensures the saved name and the copy used during
> release are terminated.
>=20
> Fixes: 057cbf49a1f0 ("tcm_vhost: Initial merge for vhost level target fab=
ric driver")
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214070733.1471=
4-1-physicalmtea@gmail.com?part=3D1
