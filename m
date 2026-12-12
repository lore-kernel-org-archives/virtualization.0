Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085528;
	b=jNmvgL/KYBHljRG+4rcSBHotdecCAgPi1p1WfmyQlpFa8gCmbnQ2Yt5jGECCUuaB+4QQ
	 7RcRywFYTiHyfE9JgBmXxPBs6x0e38dYPEffhidEK4nURgI3GNSpEN2Lv6ysqiC8rAKSL
	 RG3E85MA1dzMR8KEM1jcIvxuJAZFYljTQdgKsYHHzzCbYuW1VOeRj28jCmKNKF3w0hVro
	 +bzuhnATmmC9X/A67YW3NJvHAAbfksdW5olCOJ3ItX9j35R0JvM1g4oxXjI/H8bLgDsAZ
	 QSgW1fTQew75PXGOzqrxtcdmwGHFcWoihOxgc6aq2T4hXI4A88XZRi4dlzufl7EPoFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jsQGYCH2jDYkOhwu3GL5JI0E0+w6TGhETC8g/YnuDpg=;
	b=H2efmztvOqEHxO/CJXbzDdepbUI+8gzDCcsf6G2MXbknpiSIL/nMrYbIsHenVG7W51gc
	 x9Ldman3RAtd+cTGP6gtVax53EfcXy+vJ40RgPGRkVHkIZ0ZbBu0x7DpyGwTZonPn+Lnr
	 AZKnNMJzLBZGFEKTxdqfwI4FWYJdR/YxVDnTmTHjcShKsroX3mPlqr1DgRMAi52F1R2av
	 1t0QRKytem8aRv2ifrWptJS6GxUsm0YnSyV3BExI32KyyQHPmSFLDS+tUkmdN3cyJEmM5
	 a1i1ZrDhhjXkaWcJ167TBMIZikl/l5VNOwfJI7f97vyIb9SmmrwN2GD3xpN0QA3lTnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3uJCSzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B81606A31A;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3uJCSzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571461F01562;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085528;
	bh=jsQGYCH2jDYkOhwu3GL5JI0E0+w6TGhETC8g/YnuDpg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J3uJCSzjX3wtegOCswzRdthVCFtSb0xLa7XnwUNv8kzf3+n5EPvmSs9EOrMlJLb40
	 4N8qVoDyyVv55rZA0N/eCigUO+Jc1BuKlmuxMzFDrKTsCEJXOxGqbOwNZCvDLvgGrO
	 6B7fUiWBhUouUN3zXmzudmpjYOCKvTj93mOtDyhPXesgxubaGhHMkMVD1GK9EIrxOL
	 P9EuZm+Rk2psSYWRQrBgiuYOqqSwIkKTWsOr07nJPyfvEtWKY36L4Nax+NIb8SwHX3
	 l8JKcmspW0IoeFdzUvsK4fORevHzc8HuFKZ5rnrG1eUC1gZjXXdwJdAS+G6mMy6xQM
	 A4Pb7xx07IitQ==
Message-ID: <sashiko-outbox-265647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost: limit indirect descriptors walked per chain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211142516.94046-1-bugs@stellman-greene.com>
References: <20261211142516.94046-1-bugs@stellman-greene.com>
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
Date: Sat, 12 Dec 2026 14:25:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] vhost: chained indirect descriptors bypass indirect_total in
  get_indirect()
--

commit 10dac44b2fba6578b9acb12ae57e6bc496597838
Author: Andrew Stellman <astellman@stellman-greene.com>

vhost: limit indirect descriptors walked per chain

This commit tracks the total number of indirect descriptors walked across
a single descriptor chain in vhost_get_vq_desc_n() and fails with -E2BIG
if the count exceeds USHRT_MAX + 1.

> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index 241a2e2a6e248..c71f20e6c6071 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c

[ ... ]

> @@ -2871,6 +2871,10 @@ static int get_indirect(struct vhost_virtqueue *vq,
>  			       i, count);
>  			return -EINVAL;
>  		}
> +		if (unlikely(++*indirect_total > USHRT_MAX + 1)) {
> +			vq_err(vq, "Too many indirect descriptors in one chain\n");
> +			return -E2BIG;
> +		}
>  		if (unlikely(!copy_from_iter_full(&desc, sizeof(desc), &from))) {
>  			vq_err(vq, "Failed indirect descriptor: idx %d, %zx\n",
>  			       i, (size_t)vhost64_to_cpu(vq, indirect->addr) + i * sizeof des=
c);

[Severity: High]
Can a guest still bypass indirect_total and amplify translate_desc() work
by chaining short indirect tables?

vhost_get_vq_desc_n() still follows VRING_DESC_F_NEXT after
VRING_DESC_F_INDIRECT, allowing up to vq->num (up to 32768) calls to
get_indirect() in one chain.  On each call, get_indirect() translates the
entire indirect table via translate_desc() before entering the loop.

A guest chaining 32768 descriptors with VRING_DESC_F_INDIRECT and
VRING_DESC_F_NEXT, each pointing to a 1 MiB table whose first entry has
flags =3D 0 and len =3D 0, increments *indirect_total by only 1 per table.
The total stays at 32768 and never hits USHRT_MAX + 1.

With each 1 MiB table spanning 256 4 KiB vIOMMU mappings, a single
vhost_get_vq_desc_n() call performs over 8 million interval-tree lookups,
still starving host CPUs and triggering soft lockups in vhost_worker on
preempt=3Dnone kernels.

Checking indirect_total inside the inner loop also adds an increment and
branch on every walked indirect descriptor.  Rejecting VRING_DESC_F_NEXT
when VRING_DESC_F_INDIRECT is set, as required by VIRTIO 1.3 2.7.5.3.1,
would close the translation bypass without adding work to the hot loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211142516.9404=
6-1-bugs@stellman-greene.com?part=3D1
