Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580109;
	b=LMS6g7jjvicTyGOYm/78nhhmovAf9qrSmEFgk3Nzkc6BVbzZFrE7sdiYPIhwMnEJpTVr
	 HGVOOy53ltd783wqPKPmd9Ku7xUjZwyepM5s1QCbCHxqQvCY6HnPFbosUI9XTC85NqaXc
	 ujsI4i8j7WyZA99GF9TuJSweMZAHyLKidOy+TXpZmJDS4ij7tK3nTPBDLIgbTTaelU6rA
	 vMkmFCt4i9KkFIsesUMF0Q8RMupeN7AWNca3aT+MjAoIa7g1JyMoo9BHBrMSgcn605mBd
	 O5mlMEZiVCL1jXclrb95Hyz7QQVnJNxJ5riGd47SLzk8nSNSe3DQ+eMU0qywzdCqe6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E1tZ583sHL2qkzo/nQERAROzFikYk0123/qEGudnrTY=;
	b=Gu5xuF4jK4tw5VUdMqAlKq5BL6EwI12PPtgA2rwiPdzXh8/1CUSMDKiQtj9yf8NPy9/G
	 s1oaLMPQQCbwSWP/t9Lx3LvwGq+hpvycB4KgSFiLZnQCdQiVg2w081s2nlLBgfbPumYHN
	 5B3mSoCQgOCn9VS27LVv7QGKF7e4bDwhcyrKbrSe9P3KL0GiGYSHVBf5LVlxHNNpmH52F
	 olSk/F0t4wmx+uBsbixDFm9GKkqx0veQnqcA9VhROHoZ5SKkRAZm1Rx+ZAogm5sWmL2w+
	 ih/o1Ax+w/jf7QCKDL8dDu/IIm1B799SXqaLBIJo77N6mswqgYT6ZICobWUVac2hUCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KsFNwboX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A114606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 07:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KsFNwboX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F901F000D9;
	Fri, 18 Dec 2026 07:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580108;
	bh=E1tZ583sHL2qkzo/nQERAROzFikYk0123/qEGudnrTY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KsFNwboXII/apbYvJoR4P8th4JRdRpw8+irZTkkm53dlnpC/QxjoJ+JjmLmv8QYHj
	 RfL9zEpWMOcJINUUdN8QgM38x6g0qeAj2gEUgNURV878Aw2CbFoVXaq/O1yoVOWuLm
	 2jGKGlBbeLB7yjbYz+7faoRUttU9gIRc8sW584bbUqu2ZQvvUyWSKh5scZZwYJSbGn
	 WhrGD0jMgkisLvK7s1fIKZC9U5KXZTexRzp/WUXJ8iAxcBgtWYLBfspg1suuYS0IKl
	 wfDZVQ55qB0b477FqgFm57rXiQpqCjzqI/0Q7cGmh6o7FM8J3TOjHysvLsfZ0p4aW1
	 hEqTFPVXF2lOQ==
Message-ID: <sashiko-outbox-276947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fuse: propagate SB_RDONLY and SB_SYNCHRONOUS to
 submounts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anh Nguyen Hoang" <anhnh.4work@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-kbug-l1979-v1-1-71a7b25d0499@gmail.com>
References: <20261218-kbug-l1979-v1-1-71a7b25d0499@gmail.com>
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
Date: Fri, 18 Dec 2026 07:48:27 +0000

> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
>=20
> Submount superblocks are created from an fs_context with no sb_flags,
> and fuse_fill_super_submount() copies only SB_POSIXACL from the parent
> superblock. So the "ro" and "sync" options of a virtiofs mount are lost
> on the superblock of an automounted FUSE_ATTR_SUBMOUNT directory
> (e.g. a virtiofs export containing another host mount):
>=20
>  - with -o sync, writes below the submount are not followed by
>    FUSE_FSYNC as they are on the root mount;
>  - a submount of a read-only superblock is writable unless the parent
>    mount is read-only as well: automounts inherit the mount flags of
>    the parent mount, but not the flags of its superblock.
>=20
> Copy SB_RDONLY and SB_SYNCHRONOUS from the parent superblock too. NFS
> [ ... ]
>=20
> Found by a static analysis tool.
>=20
> Fixes: bf109c64040f ("fuse: implement crossmounts")
> Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-kbug-l1979=
-v1-1-71a7b25d0499@gmail.com?part=3D1
