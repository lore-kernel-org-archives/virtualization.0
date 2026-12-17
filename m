Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502798;
	b=BjnCwJ/WkTG0uej4Gfxiui2BS1ETcwCbqujQ8bhiyCwLfpIRh3zSQT8d8tC0m9jJqWni
	 Llhc7n5/SfpJYqeRZWOWHte9l+F7u9hep9Qe9rioErL1x5IO5muJh3OmO4SbgXfNmqPEP
	 FUkXUKOVjucAHMUbc34OimiPmlL788D6cfc+llXeEvNt3Kgf1oL+X8e52GezDrtkS3KU7
	 38G546A6w9YCGiHt/c8rtT2wYCdYVFpf3sL3PZddWcly8naWOTRGCM3070/KiZErrew00
	 1fJrEeb3HnKDHW7whw/rT1SxwizJXaKfU/BfmEYnl4Vc6Zm9XrUedj9ZCT+856pKqvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9LoKOnpooVILC9/R4Lsi/3TpAsHUc/TbrsxQRAt5HZA=;
	b=wGXgbdr/ZtmxJif6h06rP2+Vqhgoui8DwcQv6vYV5U9BkO80NX2EyFMuJgnccJjwdplS
	 w3+jrAC0cPt0VpcRHFsWRPGCT8BuScqU940bC2M5YIUZrpCs2X4WmgtufZbU9DyMWmlEE
	 LXJ+IwtMVi0QfckzYIKen/OnTYZCaecRrr94QgxY68yAZ4qC3RYOxY1WdM138L3UsuNg4
	 ZDuqzOSSH07uv6BudbeeehsH11I8bClMQhFmtEfADACiD33yu5SmSGBeK4okPfg2KY2TW
	 pJg9IJxl+z65tO3fa09GN/4nUit7ckCF7HiWFepfNygCqcAM0atcI4uQ27GbHcC/SCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtPxzqkq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DB7606A32E;
	Thu, 17 Dec 2026 10:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtPxzqkq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA4B1F01568;
	Thu, 17 Dec 2026 10:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502798;
	bh=9LoKOnpooVILC9/R4Lsi/3TpAsHUc/TbrsxQRAt5HZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XtPxzqkqb9ELj0VhwvBgBtO1IlGur51xzI1aw/PqH425U7Sty6ixOungb6kbkteD5
	 o+2wvp+xE3QzVUy7TPj+WjyWDGiG+Ef/e9w2bskObn8itWQzwVU8d72OABaWlM6aN/
	 gcX4nmwwlvnjPnldxyPohMKgTADUMFHL6lMa79nIpU3b3TQ5onRXAUR7xTyJRgakll
	 L+s5z3t1m9pcX3T0faHQOi1qnsqaFbjo8gVb3vrpEKLaHFPn4gRISce0twVpwk1r6b
	 nLhaOfe+CIAxhRcJYE9g47zPFed0To+edudJKoMOP/o1NqnKJ3qcPdjdSfS6J5T4Sw
	 +tWCxZAtnIssg==
Message-ID: <sashiko-outbox-274993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 21/40] nitro_enclaves: Document the slot pool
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
In-Reply-To: <e633666e915d6f55a86e2be6ceef96a1f8464d99.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <e633666e915d6f55a86e2be6ceef96a1f8464d99.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] docs: nitro_enclaves: slot pool doc omits growth and memory-pool
  sizing
- [Low] docs: nitro_enclaves: inaccurate probe parameter and granularity
  description
- [Low] docs: nitro_enclaves: inaccurate pool fallback, access, and NUMA
  description
--

commit 526effc0fdc54c7ce7a822e15117171cfaf89d57
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Document the slot pool

This patch adds a Slot pool section to Documentation/virt/ne_overview.rst
describing the record and memory pools, initial probe donations, and pool
teardown.

> Document both halves of the pool: which
> device asks for them, what probe donates, how they grow, where the
> memory comes from and when it goes back.

[Severity: Low]
Should the commit message drop "how they grow", or should growth be
documented here?  This patch only describes the initial probe donations and
leaves out pool growth.

Commit "nitro_enclaves: Expose slot pool state under sysfs" later adds
slot_pool/limit growth, but memory-pool sizing stays undocumented.
ne_slot_pool_mem_donate() needs a 256 MiB CMA span for each aligned 128 MiB
run, rotated round-robin across N_MEMORY nodes by ne_slot_pool_donate_nid().

> diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_o=
verview.rst
> index 3cfc50f788433..16d6b4a2771c7 100644
> --- a/Documentation/virt/ne_overview.rst
> +++ b/Documentation/virt/ne_overview.rst
> @@ -215,3 +215,34 @@ An allocation lives until the last of the things hol=
ding it is gone: its
[ ... ]
> +pool carries fewer. Such a device reports the highest number of slots it=
 will
> +grow to, the size and alignment of one donation to the record pool, the =
size of
> +the base donation that pool hangs off, and how many slots one donation t=
o the
> +memory pool is worth. A device that holds the records itself reports no =
slots
> +and takes no donation.
> +
> +The driver reads those numbers when it probes and donates the base run t=
he
> +device asked for and one run of the granularity it reported, which is the
> +record pool an enclave needs to be created at all. Both runs are asked o=
f the

[Severity: Low]
Does ne_pci_probe() actually read all four listed values?  Probe only reads
the MMIO geometry registers in ne_slot_pool_read_geometry() and
NE_SLOT_POOL_BASE_SIZE in ne_slot_pool_donate_base(); it never sends
SLOT_POOL_GET_LIMITS, and limits.slots_per_donation is never read.

Also, ne_slot_pool_read_geometry() requires both granularity size and
alignment to be 2 MiB (SZ_2M) and clears slot_pool_max otherwise, rather th=
an
accepting an arbitrary reported granularity.

> +node the probe runs on first, through the allocator an enclave allocatio=
n uses,
> +so a per-node CMA reservation there covers the pool as well as the encla=
ves. A
> +run that node cannot serve comes from any node that has memory, because =
a run
> +in the pool is read by the device alone. Probing carries on when a donat=
ion

[Severity: Low]
Can fallback really draw from any node that has memory, and is a pool run
only read by the device?  ne_slot_pool_alloc_run() -> ne_alloc_contig() ->
ne_alloc_contig_node() checks ne_numa_cma_area(nid) and returns NULL when a
node lacks a per-node CMA reservation.

The device also writes record-pool pages rather than only reading them, and
scoping node indifference to "a run in the pool" conflicts with
ne_slot_pool_donate_nid(), which spreads memory-pool donations round-robin
across N_MEMORY nodes so one node's enclave zone does not grow alone.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D21
