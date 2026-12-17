Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502791;
	b=WwAmDcfB5iwPQ1EROA4kBtFVsRWiGy741FgTDqsqB9QD7/U448bH9HF9QRRSg/S6j1Ym
	 1J+cXlJjv5c8KIUZyRiXZHlClqDvmIvAqnIb47TflHxXRzdaV0A5UkcfVVrnircOlCxO1
	 hlSBM9Dj3PXlJ/qlx16g1mxBVU0BMfNMGRCVwIMp1ZDGTTwps2hjwJy+Cx80JGSLhJLsf
	 XTzpEOmhPiywUQF3XSJPl+N7fT9Jjq8vP0pW8ZVcUHpKj+Ipkf2Ku5attIYWFlefafEFH
	 T4Xyvzypp2j+CHXHFtRNuuAeEhCiBWGdTuqYHyG/t4HPkpyPOosmkanhkiPx3vVDrAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eqDxHnd8hlTJoShdMn0rDk4eQou1fM0ChHZnuuYujYQ=;
	b=WLA3pzW8PYD6k8+++9I461tCcALodwhamInsepg3tey9nPOqJ2K3VBN9i2/l6x3GCht7
	 W0H9m8lChj0oIa1FUMxjD69TNqS0CHPvvYF+OLSC3tPM5/y3jfn6XC9gu4XehE8Wc1JjF
	 2BLG21kA5tJbrVaL6N33pQwqxzwakYhJZaZVGDumDNLi0T5WiDCrle26bH4BSmKhtD6MT
	 9ynfhPBJ/I1F1l1oDc49qJe+/Wybliy4SPn2LJlA5SgpjUOF24qYI/vVwdRy8Hh9tAxp8
	 /2ucJS7txn7tF2OWL8vljos43sj/+sEiyf4mVXjIYObbjeL4QzBW4HaolpQ+lzKYFPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTke6d0k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B38606A68C;
	Thu, 17 Dec 2026 10:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTke6d0k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B005C1F01565;
	Thu, 17 Dec 2026 10:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502790;
	bh=eqDxHnd8hlTJoShdMn0rDk4eQou1fM0ChHZnuuYujYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YTke6d0k6Sw7F68mH9DOepMo+NC9F7orEujiMjqN5Wt76t+/fweR0ZqFrPNquppGg
	 CM97THd20p36K+qfooDLcrepp5IzR8C59C3BhaD0t8m2sgHdmZpwsxqp8BNg96b8Yd
	 NibluZn8zYrW/CNrMkSehp7wIodti1Mx0VYLUqS+V0CsbacnZL/1BchkyOA3h0s3Df
	 MyHkTogxhiMNmayeNDz3iSG5GUpQzeC0uhSjm5BenKX/hS51uV0Pt+Z3ZnE8s2jDXA
	 Ie64Bl4xgs76g3FFY/qakqEVqy1Qrz0kUL4CRAFFk54TAQNtgF1siNChPAtiRLPlTh
	 dnuq6SKTC3B0g==
Message-ID: <sashiko-outbox-274981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/40] nitro_enclaves: Document the memory pool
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
In-Reply-To: <09a17f1e7bfdde1a19c3bab16b730cb22e6f29f8.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <09a17f1e7bfdde1a19c3bab16b730cb22e6f29f8.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] docs: nitro_enclaves: cma=3D requires CONFIG_DMA_CMA, not neither
  option
- [Low] docs: nitro_enclaves: NUMA check depends on CPU pool, not
  enclave cores
- [Low] docs: nitro_enclaves: arm64 hugepage list omits 2 MiB and 1 GiB
  sizes
--

commit 1accf01cd25de4ff08482aa5d27fb1a4b8793142
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Document the memory pool

This commit adds a "Memory pool" section to
Documentation/virt/ne_overview.rst describing CMA reservations, the
NE_ALLOC_MEMORY and NE_ADD_MEMORY_REGION ioctls, private vs. shared
allocations, and allocation lifetime.

> diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_o=
verview.rst
> index 223ee7fdec51b..4c4b7febaff0a 100644
> --- a/Documentation/virt/ne_overview.rst
> +++ b/Documentation/virt/ne_overview.rst

[ ... ]

> @@ -124,3 +125,79 @@ online when the device was probed. A node the pool h=
olds nothing on

[ ... ]

> +Enclave memory must be physically contiguous, in chunks of at least 2 Mi=
B,
> +and, for an enclave whose cores all sit on one node, on that node. It has
> +traditionally come from hugetlbfs [2], which provides the hugepage sizes=
 the
> +architecture has -- 2 MiB and 1 GiB on x86, and 32 MiB, 512 MiB or 16 Gi=
B on
> +arm64 depending on the page size -- and needs the hugepage count managed=
 out
> +of band.

[Severity: Low]
Does this arm64 list omit 2 MiB and 1 GiB hugepages?  Per
Documentation/arch/arm64/hugetlbpage.rst, arm64 supports 2 MiB hugepages
on 4K, 16K, and 64K base page sizes and 1 GiB on 4K and 16K, in addition
to 32 MiB, 512 MiB, 16 GiB, and 64 KiB.

[ ... ]

> +Reaching a reserved area takes CONFIG_DMA_CMA, which NITRO_ENCLAVES sele=
cts,
> +so the driver always has it. numa_cma=3D and cma_pernuma=3D need
> +CONFIG_DMA_NUMA_CMA on top of that, which a host with more than one onli=
ne
> +node enables to name the node a reservation lands on. cma=3D needs neith=
er, so
> +on a host with one online node the driver's own select is the whole
> +requirement.

[Severity: Low]
Does "cma=3D needs neither" contradict CONFIG_DMA_CMA being required for
cma=3D?  early_cma() in kernel/dma/contiguous.c is the sole parser for cma=
=3D,
and kernel/dma/Makefile builds contiguous.o only under CONFIG_DMA_CMA.

Saying cma=3D needs neither also conflicts with the rest of the sentence
pointing to the driver's select of CONFIG_DMA_CMA; cma=3D only omits
CONFIG_DMA_NUMA_CMA.

[ ... ]

> +It returns a file descriptor for the allocation. For an enclave whose co=
res
> +all sit on one node the ioctl refuses any other node, so name the same n=
ode
> +here and in NE_ADD_ANY_VCPU. An enclave built out of a pool that spans n=
odes
> +has no node of its own and takes memory from any of them.

[Severity: Low]
Does NE_ALLOC_MEMORY really check where the enclave's cores sit rather than
whether the CPU pool sits on one node?  ne_create_vm_ioctl() copies
ne_enclave->numa_node from ne_cpu_pool.numa_node once at creation, and
adding vCPUs never updates it.

Because ne_alloc_memory_ioctl() checks only ne_enclave->numa_node, an
enclave whose cores all sit on one node inside a multi-node CPU pool still
has NUMA_NO_NODE and can allocate memory from any node.  The opening
sentence of this section has the same wording.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D9
