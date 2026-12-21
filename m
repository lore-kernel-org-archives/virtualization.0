Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823191;
	b=DEcA9iKkwqOqlFx/Ug6NkUxWYR5e6DTH2qXtg76cLcpXMqu/uA1eYvTIYO6kx2eNW8A9
	 B1AzJQzYe1tJjsZ+yB7iEYk8cFdhSY4oJ3ZeBtm27NhAZc/cOZHWdORfQEmJ181q6xA3C
	 O7p4nkODepyJtfJEOl3kI82xM1tJ+gd2CdEe5w9W50qxCt2oJF1WwZfPO0G8dB9kTd3bf
	 QQTlH4NNTeg4kkUKRDuMZ96ztVNxxDMuOGs+ECssEmN5APTrejGJXpdsLMH6e2rdg0vG4
	 j0WCfU+DV7fJMpDjmwmhBnTgR/KJAaM6MI/4QdZmf5AXD+VGbMMo9+BIgoH9yHutBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UVjw5140RyH+II9RIMWfoMqo1vYffCrNviqaa4hdBYw=;
	b=gXD7h33x9VT7aDcd1PL0G4Q/A8PpeljxAvWWsJsolsvjFPjFCquGtaFLO4pOZPpTS9as
	 ptNt7nSXgCqN0jkdRNau5SMXGzFHuNPvEdDbxX9ZdtiMx1erApCnZMRjToXzbA7YqGyRl
	 w5I1KQ0I3wB5fKoecdMVp2+YsJUTiThFU0KzuNgfKxGb+XDDngpZ9ZCX43WdOhOuE1hY3
	 VFkGEbPcQ51NuqF6XhSW7diUBNc1E7niT/mtPYsxpAvVBRQOHR/yBGD6kiew/ROX/HTE2
	 PXpIo6btag3JQGEI/ki/iXUq552nPp5xTHCWw/uqbtitHNQ4RGUT83aJdmEmPatsz9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bw/idQWr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93653606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 03:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bw/idQWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92BB1F000D9;
	Mon, 21 Dec 2026 03:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797823191;
	bh=UVjw5140RyH+II9RIMWfoMqo1vYffCrNviqaa4hdBYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bw/idQWrWCBHOLhSjakY8aM/ZXiXWvAcFL/P26zLToCP73AhyAyLI5OdjSzJ71wtf
	 X1Ujg/Q5GMiP1hsRpYMDNDIXXCmASx8jQsDd+l1SQWNa5juEvQyAgP7wRC6Cm4L8VW
	 4g7T8nzpLH7EDlHsvMqjiv+yjijerYZw31CxY4dX/BT4TmpzLFhhLaCSphEb3aXJuO
	 wXVckeTJL8/PoahcMSUSr7/FDga/h5DaYNFgSY1u0ljC0fs5JE+J8ylncY2YdUPiPa
	 In/r3rT0e97VmY5e92hZHYX7s15DjvwqN1WbuHkAasAqpAX2Nn/K/6JquGaMxOSDQa
	 xP6HR2NP0BovQ==
Message-ID: <sashiko-outbox-280894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vdpa/mlx5: Fix the map length for a direct MR that ends
 at 2^64
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Widner" <jameswidner2@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261221030817.2624136-1-jameswidner2@gmail.com>
References: <20261221030817.2624136-1-jameswidner2@gmail.com>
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
Date: Mon, 21 Dec 2026 03:19:50 +0000

> add_direct_chain() sets mr->end, the exclusive end of a direct MR, to
> st + sz. For the last direct MR of a region that ends at IOVA 2^64 this
> wraps to 0. map_end() then returns 0 for every map in that MR, so
> maplen() measures from map_start() to 2^64. For every map but the last
> one that is longer than the map's part of the MR.
>=20
> The fill loop of map_direct_mr() therefore takes the first map to run
> to the end of the MR. It fills every remaining scatterlist entry from
> the memory that physically follows the first overlap and never reaches
> the later maps. Where those maps are not backed by physically
> consecutive pages, their entries name pages that vhost-vdpa need not
> have pinned for those IOVAs. The driver DMA-maps them and, if the KLM
> count fits the limit, writes them into the MTT of the CREATE_MKEY
> command. Whether the device then accesses memory through them is not
> known. The maps come from the process that owns the vhost-vdpa file
> [ ... ]
> and take responsibility for it.
>=20
> Fixes: 94abbccdf291 ("vdpa/mlx5: Add shared memory registration code")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Widner <jameswidner2@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221030817.2624=
136-1-jameswidner2@gmail.com?part=3D1
