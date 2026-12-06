Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562261;
	b=kmUpPJ+FOcXHTazpUe4jv23G4WxJrQYWaw7c1K5GVBxx/4h1FHk+MEcmh1K0rnK0QsuP
	 TELn5e/cvTSX1Fo4AOhr8BFqelHD4R3V9zskl5rERgtFzJpqb0drrM6PqHidjTE4iTcKX
	 JTFk2R1tIk//Wo4s15gIGc5AnKdbb6gbCo+5MYvE2BdtG8sBLbmDAbQMrsBLeywRKv6VJ
	 uVfpjAArRAg4xR3eyf409uO7PF/UeOs9BR5Soq8iH3yBiXC3I0J94oo8xpzKx0EO4EOKu
	 nUPcSn7N12rRdjaX1pK9r40uGcN7GPP20wb8O92+JR7xuD8KjNoj0NT8REvEgg1r2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TEeOQlBxqEbc1654ILYy3uEcjiXUXe8zkseqdzu484g=;
	b=Tza9eRy357UqxTy7z25PeOT6r2LF8litJDhvFCpvlp8qdy6HR/mzhPIvdcqEe8X7TnPz
	 NTLXqso0WEiRfmV0jcgTuHNLEvfxkYjmNMlZPuSFp83XgcHDELLlIcJo8xAkL0Vz0U9SG
	 aQg7z16EGecW+njE4D9of3opyPEVuaUVb2qDuAYPQGO/fm+cxbmFDt+tmewdaWHnuzrNp
	 5klz0aJG5YGvo5swY0cI/42/6UejkI0YqPLqLi4Lcui6msltPa6ddPbGt1ehYopJF2cCS
	 czJk9yDibs1tijtAmQsmK95Z5L2lW++b0JPg+3AVYjZxRaHXP927E0IXUIRO8+m+lOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8RQIZHn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D28606A688
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 13:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8RQIZHn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416931F0093B;
	Sun,  6 Dec 2026 13:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796562261;
	bh=TEeOQlBxqEbc1654ILYy3uEcjiXUXe8zkseqdzu484g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S8RQIZHnGZvzLUT6NEFcbC9eAI/H/bm3QH0FVNWr+itwbYM76355wxtahbJtHb2hN
	 xGqQhtIH8RW7+VcXg3itGcSwyPs1wPQVMxJg9oogfCxfmZu+sxEfHcLRspuJ0PCV/C
	 wllDRecm+xpA0bS/1k+tsYvWAfUWBmtXlB+DgCqAzZf2dVv+dvMaabbn67xJ4O2Kd2
	 uYJHWODdnjJDB43cU2ShPM1ka/tIAXnmqFalKs88QKhMtzcsq2BLpdEuZFfR2H2PNb
	 Jy3cz9mHsuyBxuMfpqP4dmJAMXWQIJxxXBGuRnD7JSgKEoolrJ0zrpBEtllcqYBtQv
	 BzRUBGazyRwXA==
Message-ID: <sashiko-outbox-252438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] vfio/pci: Per-BAR excluded ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261206123843.1727988-1-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:04:20 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 9-patch series:

- Patches 1-7 and 9: no issues found.
- Patch 8 ("vfio/pci: Add per-BAR excluded ranges and put the MS..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206123843.1727=
988-1-mhonap@nvidia.com
