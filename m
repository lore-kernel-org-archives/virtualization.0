Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502785;
	b=X63cY/bRzrt5tT0qZfVxiFnXdinJssmv3uMt67ua91Z8cDqtnBPJ7wanI5YwKqQHe9LD
	 7wF4w8Bw1vtG3iF5m6bWMAYauGrIudVNW95d4L/yJfg5jKh+wwdKyGPrQYv0nrES7m5j1
	 OUpaBC6yE9XUqxh1NQOjU9X5gpKwN8A0+FtxsF4WDoo8Q8ebleukfu5rdV1SLlMAm8+D/
	 6UbOkofe7aK19KEOlUx2otg12aRO0KYx0TYPw/sqJOZvewirSkRZaHo+PsmFfK/ldwy0e
	 UGfGwwNRpbu2kiHPpftar6q1OhoUtsWiwGxOyg9vROAGzHRcw3mUdwLqA8FMyXP78MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ujC7jHb1/0WMlH5XofBapjTJyimdbPTNxY26sQNFnF0=;
	b=hP5ECGoI8faSHzcwjJNIwh0x6YgNcM622DUjtMSC2F0K0zISKN75DFUKWW6frHki1upz
	 RqI6t3TCw7pPgnf+UqzR7tmvYSl3DhSAKF/i4TEcAZHg/3t7MqqvYnGr1uuzkISUlV0tD
	 zDW1rFZ+GV9BcDW4LMGZ7Gz54DKl4N9pag2neY+ArTtxUTc2YRYvX6my6A5HPO9p863fd
	 e0sqwhE2g2gIUN3MMGbOcjGplC+F7TWZ2A1hKkbsT5qG1W4ltpBLDvWLr7hctxgHOKBnE
	 BSc+jXQxDMHGul2Ho26YNZattpt2Jqdir8d4MJrkCg84k761QNjd0qyE3fmMqAvnqIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+RVe8al;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2E0606A332;
	Thu, 17 Dec 2026 10:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+RVe8al
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80E721F01564;
	Thu, 17 Dec 2026 10:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502784;
	bh=ujC7jHb1/0WMlH5XofBapjTJyimdbPTNxY26sQNFnF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S+RVe8alrveG4sEiU8ekcjQIfogHJCwzwz9Md/NIhgC4Ts+9XgBipM7n1+gnQEiDN
	 U4qa/Nrk6exEeuJjdY86h9gv+vQc/a5KXxQXSqltm/M3LiZE+/ZvePgWA4kbiL5/3Z
	 mzvdSr/smebAvfxZGonwJn5ipV4rtg2e3pIzorxTkGpDnf1bOhUl+PQFs0Kfyc11A/
	 tzzZMcNftn9ugCiBp58n8CxAj58fu09ZLFZiy//rDfYlZk4vPhM8iFaXNZkomyT/lR
	 u0JFd2Uvxq9glGkiNsaQtvEJKui8bzUwxnmOIR9jrS/1K0CNXyGLJCLEEByASFvE1Q
	 NwI7pyrUoV6GQ==
Message-ID: <sashiko-outbox-274977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/40] dma-contiguous: add dma_get_numa_cma_area()
 accessor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <40e47489f2926d91d3eca53946f9c4885c428268.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <40e47489f2926d91d3eca53946f9c4885c428268.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dma-contiguous: dma_get_numa_cma_area() breaks node 0 after
  hot-add
- [Low] dma-contiguous: stale dma_get_numa_cma_area() docs contradict
  code
- [Low] dma-contiguous: lockless TOCTOU race in dma_get_numa_cma_area()
--

commit 9e06a9acc429e40cdc873b61b554a6afc4360f4a
Author: Alexander Graf <graf@amazon.com>

dma-contiguous: add dma_get_numa_cma_area() accessor

This commit adds and exports dma_get_numa_cma_area() to return the CMA
area available to a given NUMA node, falling back to
dma_contiguous_default_area when only one node is online.

> diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
> index 7fe8742c299e0..b716566850c4d 100644
> --- a/kernel/dma/contiguous.c
> +++ b/kernel/dma/contiguous.c
> @@ -445,6 +445,42 @@ struct page *dma_alloc_contiguous(struct device *dev=
, size_t size, gfp_t gfp,
>  	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp);
>  }
> =20
> +/**
> + * dma_get_numa_cma_area() - get the CMA area a NUMA node can allocate f=
rom
> + * @nid: NUMA node id
> + *
> + * dma_alloc_contiguous() picks a per-node CMA area from dev_to_node(dev=
),
> + * which a caller cannot override on a per-request basis. This accessor
> + * returns the area a specific node can allocate from, so a caller can
> + * cma_alloc() from the node it wants.
> + *
> + * A per-node area comes from numa_cma=3D or cma_pernuma=3D, or from
> + * CONFIG_CMA_SIZE_PERNUMA, which reserves the default area's size on ev=
ery
> + * online node on top of the default area itself, all three of which are
> + * CONFIG_DMA_NUMA_CMA. Where there is one online node this returns the =
default
> + * area, so a host that reserved only cma=3D reaches its reservation thr=
ough this
> + * accessor as well, and that holds however CONFIG_DMA_NUMA_CMA is set.

[Severity: Low]
Is this description of dma_alloc_contiguous() (and the same statement in
the commit message) still accurate?  Since commit 31f7e12d621b
("dma-contiguous: pass the NUMA node to dma_alloc_contiguous()"),
dma_alloc_contiguous() takes an explicit nid parameter and indexes
dma_contiguous_numa_area[nid] directly instead of reading dev_to_node(dev).

Also, the CONFIG_CMA_SIZE_PERNUMA description omits that
dma_numa_cma_reserve() only reserves per-node areas when nr_online_nodes > 1
and no explicit numa_cma=3D or cma_pernuma=3D was configured.

[ ... ]

> +struct cma *dma_get_numa_cma_area(int nid)
> +{
> +	if ((unsigned int)nid >=3D MAX_NUMNODES)
> +		return NULL;
> +
> +#ifdef CONFIG_DMA_NUMA_CMA
> +	if (dma_contiguous_numa_area[nid])
> +		return dma_contiguous_numa_area[nid];
> +#endif
> +
> +	if (nr_online_nodes =3D=3D 1 && node_online(nid))
> +		return dma_contiguous_default_area;

[Severity: Medium]
Can hot-adding a second NUMA node break dma_get_numa_cma_area(0) on a host
that booted with one online node?

When a host boots with only node 0 online and a default cma=3D reservation
(without numa_cma=3D or cma_pernuma=3D), dma_numa_cma_reserve() leaves
dma_contiguous_numa_area[0] NULL even with CONFIG_CMA_SIZE_PERNUMA enabled,
so node 0 relies on this fallback.  Once a second node is brought online via
add_memory_resource() -> node_set_online(), nr_online_nodes becomes 2 and
dma_get_numa_cma_area(0) flips to NULL, causing later node 0 allocations to
fail even though dma_contiguous_default_area still exists on node 0.

Any caller of this exported API that re-queries dma_get_numa_cma_area(nid)
at cma_release() time (as dma_release_from_contiguous() does with
dev_get_cma_area()) will also pass NULL to cma_release() and leak those CMA
pages, and the kernel-doc does not state that callers must cache the
returned pointer for release.  Determining the default area's node affinity
statically at boot instead of checking runtime nr_online_nodes =3D=3D 1 wou=
ld
avoid this.

[Severity: Low]
Can this check race with concurrent NUMA node hotplug and return node 0's
dma_contiguous_default_area for another node?

node_set_online() sets the node bit in node_states[N_ONLINE] before updating
nr_online_nodes with a plain store and no barrier, while
dma_get_numa_cma_area() reads both without hotplug locking, READ_ONCE(), or
barriers:

CPU0                              CPU1
add_memory_resource()
  node_set_online(1)
    node_set_state(1, N_ONLINE)
                                  dma_get_numa_cma_area(1)
                                    nr_online_nodes =3D=3D 1 (true)
                                    node_online(1) (true)
                                    return dma_contiguous_default_area
                                      <-- node 0 area for node 1
    nr_online_nodes =3D ...

A caller requesting node 1 then silently allocates from node 0's CMA area,
breaking node pinning.  On weakly-ordered architectures, node_set_offline()
in try_offline_node() has the symmetric reordering window, and the plain
load of nr_online_nodes against plain stores in node_set_online() and
node_set_offline() is also a data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D5
