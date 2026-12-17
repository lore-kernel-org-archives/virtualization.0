Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502797;
	b=aXG8OaK7auhVEqkge19wXc3WnDFhM+/ghtFmFCRyw57W014YktaAgF2kQKLoKMJKAt5o
	 vF8vP5uYmvg+QTKZ9gyoOd2VmsU4YvRf1Ove+Fh1JkVkLqQMHA3VVzSCcK9sXxISy451d
	 DCCyhIe4AjMOxryZNtMa0RmInMWrF/QYxq0NLrnMH96olsmOAC0cyuXknAbuRqgRTZmmQ
	 hcFAEXeGDeRF4eFz+HVItJLHc5tgr9mTbs198xq+jaFYnu7ewJMSajj1U7oiCSeLTEMHl
	 Gids7QSRcoaWz9uBe0nNG1+XLHkHil2Ylf094YzP7oZGduMcwUZ8mOaJuCRJkuwxlFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dgjdMncvf5ENwUe7RWK3Jwga/qh5KK5ER2RPD7ickh0=;
	b=kIz9QDItNZ9S4A2i2hEtE4FTkttyM++/DD4LIFfHD/UyAEKfSLmik3VG7Ff6UP+VuYJo
	 k8TxtuH03nriomr1p9iF9jAAjNtmZQoeuEeU+4M6NEfEwftd5Ln7FqXZ28RczEC7QXXhe
	 6jyvNdfPZlB14sjFvOR0nFOj8TZFy4OeWOHeUJYMVG6gS2MUC6eSasRFPW4pTAYRSObHJ
	 EJQ6zDPIhXTl03owsK+afrKX055A1DnEN/jsXa6OidOo8v8kNcxx8WpFdjRjpooA0ur+M
	 o0f0mMdiSqBli7GKo9/pj2gQ9296PU2FdsKtd+vaFyMqQeeOn/QWRpfJNC+CS4qlZYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6C9Mvbt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044A3606A32E;
	Thu, 17 Dec 2026 10:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6C9Mvbt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEBB61F01564;
	Thu, 17 Dec 2026 10:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502796;
	bh=dgjdMncvf5ENwUe7RWK3Jwga/qh5KK5ER2RPD7ickh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X6C9MvbtsUTZCNhMHWEeY5tcAXuaJr7nHAxd8mjhBU9IJYq0AOAhfc/kGdbXJgOaR
	 Djq01fFRJWpS4/XpQfDx2hsHR5AsWeGaP71Ltt6er/F4XZZhphVFNEAw6aLEiB8Qz4
	 AW/IYTzcs/YXMNecaV9keYV8zIHANl6wbtc7e9kW0AZ+vcM29YJC3WkJj1Long2F4+
	 S6Sanbe6Vd5usppXeC54WlInOiSG4tlABQC6lfNeTOXoKmMjDe592x+7p8DPt+mmNd
	 YOrZCoPr8n4vpQePZftw/+bh0RAS+8y6p5xBCFsPUCWTTCnghKzTgJzX69LaCUlX8S
	 /B7NoquqOJWyw==
Message-ID: <sashiko-outbox-274992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 20/40] nitro_enclaves: Add a helper to grow the slot
 pool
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
In-Reply-To: <a5cd53e023a239ac1715c177a526dc639f096229.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <a5cd53e023a239ac1715c177a526dc639f096229.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nitro_enclaves: ne_slot_pool_grow() stalls enclaves via
  enclaves_list_mutex
- [Medium] nitro_enclaves: ne_slot_pool_mem_donate() pins 256 MiB on
  consumed_size =3D=3D 0
- [Medium] nitro_enclaves: weak stagnation check in ne_slot_pool_grow()
--

commit abb7c4023a1256835b4b59be23633ab2f7dc6ee0
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add a helper to grow the slot pool

This commit adds ne_slot_pool_grow() along with multi-run tracking and
memory donation helpers so the slot pool can be expanded at runtime across
NUMA nodes until both metadata and memory slot limits reach the requested
target.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index 6f3f5390713a2..3c16c0b7811f7 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -864,21 +931,362 @@ static int ne_slot_pool_donate(struct pci_dev *pde=
v)

[ ... ]

> +	taken_paddr =3D cmd_reply.mem_donate.consumed_paddr;
> +	taken_size =3D cmd_reply.mem_donate.consumed_size;
> +
> +	/*
> +	 * The run the device names has to be one run's worth, inside the span
> +	 * it was offered, and to begin on a page boundary of the span, since
> +	 * the pages given back are counted from where it begins. The device
> +	 * places the run on a boundary of its own address space, which the
> +	 * span's physical address says nothing about, so where in the span it
> +	 * begins is only bounded, not fixed.
> +	 */
> +	if (taken_size =3D=3D NE_SLOT_POOL_MEM_SIZE &&
> +	    taken_paddr >=3D span_paddr &&
> +	    taken_paddr - span_paddr <=3D
> +		    NE_SLOT_POOL_MEM_SPAN - NE_SLOT_POOL_MEM_SIZE &&
> +	    IS_ALIGNED(taken_paddr - span_paddr, PAGE_SIZE)) {
> +		head_pages =3D (taken_paddr - span_paddr) >> PAGE_SHIFT;
> +		tail_pages =3D span_pages - head_pages - run_pages;
> +
> +		run->page =3D page + head_pages;
> +		run->nr_pages =3D run_pages;
> +
> +		if (head_pages)
> +			ne_contig_free_run(cma, page, head_pages);
> +
> +		if (tail_pages)
> +			ne_contig_free_run(cma, run->page + run_pages,
> +					   tail_pages);
> +	} else {
> +		dev_warn(&pdev->dev,
> +			 "Slot pool memory span kept, the device took paddr=3D0x%llx size=3D0=
x%llx\n",
> +			 taken_paddr, taken_size);
> +	}
> +
> +	list_add(&run->node, &ne_pci_dev->slot_pool_mem_runs);
> +	ne_pci_dev->slot_pool_mem_nr++;
> +
> +	return 0;

[Severity: Medium]
Should ne_slot_pool_mem_donate() free the 256 MiB CMA span and return an
error when taken_size is zero?

struct ne_pci_dev_cmd_reply in ne_pci_dev.h documents
mem_donate.consumed_size as zero when the device took no pages from the
offered span.  Because there is no branch for taken_size =3D=3D 0, that rep=
ly
falls into the else block, pins the entire 256 MiB span on
slot_pool_mem_runs until driver unbind, increments slot_pool_mem_nr, and
returns 0.

When ne_slot_pool_grow() hits a level round where mem_limit =3D=3D meta_lim=
it
and meta_limit advances, returning 0 here causes a second iteration that
pins another 256 MiB CMA span before returning -ENOSPC.  Handling
taken_size =3D=3D 0 by calling ne_contig_free_run() and kfree(run) and
returning -ENOSPC would release the unused span immediately.

[ ... ]

> + * Context: Process context. This function is called with the enclaves l=
ist
> + *	    mutex held.
> + * Return:
> + * * 0 once the pool holds @target slots or more.
> + * * -EOPNOTSUPP on a device that takes no donation.
> + * * -EINVAL where @target is above the number of slots the device allow=
s.
> + * * -ENOSPC where a round raised neither count and the pool is below @t=
arget.
> + * * -EINTR if a fatal signal arrived while a run was being zeroed.
> + * * Negative return value on failure.
> + */
> +int ne_slot_pool_grow(struct pci_dev *pdev, u16 target)

[Severity: Medium]
Does ne_slot_pool_grow() need to run under enclaves_list_mutex?

Each growth round in ne_slot_pool_grow() can allocate and zero a 256 MiB
CMA span and wait on synchronous PCI commands, yet none of the slot pool
functions touch enclaves_list.  Holding enclaves_list_mutex across the
whole loop stalls unrelated enclave operations such as out-of-band crash
notifications in ne_event_work_handler() and enclave teardown in
ne_enclave_release().

Blocking ne_enclave_release() also prevents exiting enclaves from freeing
their CMA memory via ne_enclave_free() while ne_slot_pool_grow() is trying
to allocate 256 MiB spans, risking premature -ENOMEM under memory pressure.
Serializing slot pool state and growth with a dedicated mutex would avoid
stalling active enclaves.

[ ... ]

> +	while (effective < target) {
> +		u16 meta_before =3D cmd_reply.limits.meta_limit;
> +		u16 mem_before =3D cmd_reply.limits.mem_limit;
> +
> +		if (cmd_reply.limits.mem_limit <=3D cmd_reply.limits.meta_limit) {
> +			rc =3D ne_slot_pool_mem_donate(pdev);
> +			if (rc < 0)
> +				return rc;
> +		}
> +
> +		if (cmd_reply.limits.meta_limit <=3D cmd_reply.limits.mem_limit) {
> +			rc =3D ne_slot_pool_donate(pdev);
> +			if (rc < 0)
> +				return rc;
> +		}
> +
> +		rc =3D ne_slot_pool_limits(pdev, &cmd_reply);
> +		if (rc < 0)
> +			return rc;
> +
> +		if (cmd_reply.limits.meta_limit <=3D meta_before &&
> +		    cmd_reply.limits.mem_limit <=3D mem_before)
> +			return -ENOSPC;
> +
> +		effective =3D ne_slot_pool_effective_limit(&cmd_reply);
> +	}

[Severity: Medium]
Should the stagnation check verify that effective actually increased rather
than testing meta_limit and mem_limit individually?

When meta_limit =3D=3D mem_limit < target, both halves are donated in the s=
ame
round.  If one half stalls while returning 0 (for example, mem_limit stays
unchanged while meta_limit advances), the && check is false even though
effective did not change, so the loop runs another round and pins another
128-256 MiB CMA allocation on the stalled half before returning -ENOSPC.

In addition, if a buggy device returns oscillating SLOT_POOL_GET_LIMITS
replies (such as alternating (meta=3D1, mem=3D0) and (meta=3D0, mem=3D1)), =
one
counter is above its prior value on every round and the loop never
terminates until CMA is exhausted.  Computing
new_effective =3D ne_slot_pool_effective_limit(&cmd_reply) and returning
-ENOSPC when new_effective <=3D effective handles both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D20
