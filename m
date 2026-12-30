Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647526;
	b=N7o1N3h/LtUSlol5UDoP4hxMyePgfb1wNLo9np/hg8POE7g/YGxDO/M5ZRfpUJ3MBP37
	 AbwcHxvKlEB2YNHcdhpPfaV/f8rzsSoJwxVVh+AFB0THr3w1HcuCoXPciSl6kmvyekHvi
	 9UjMwrgKIJztLAL/Fq/7uen3MGr2827J/BpD7eUgPVlX/bwLo4n6X4uCQknZl3JktbCp+
	 bI0kQXPHMA8Brl58V+pghFuB66N7mPf1keIQzgVi4UHQ4zwCDNbPmcN5sirlS1C0lUMGE
	 QZe5vjHt2xAMYteC6I9LfYZhws+9JhBAweEZhQGPyjsy6mOljdyy+QJxHz8HXbpIAKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647526;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sau18vTmal7KNSCmua1nQEYR74gKO3ZMhRW6NULKohs=;
	b=fwEwZwTC2dtm5gZwuVOqztcVTkTFo9kZKG0Fac8g8fNDJldAkQH5NpU+WjVuNwHntbHh
	 fxEaEqOhH6LoeZLR/l0dtw33d9NiY4MuxKHbKHXC/68VG/GI+46hHlDRkwkpfeXX7uvDu
	 WYdAcLsj36rWo7DnRIT+zITwX1EL7ZE8Ik+D1mWEvHxFMOtSdW03pHNsOQRHRySy4O2x1
	 94NydyjutMv1MNxJJNqNBlBXQLD1FZKgMFTSTwY3PXJGCiMQ5jN5cwQMLrn7Rhk71hFuP
	 zX/POL0K5aTrAxvOangDnEPl1NBhx4gUcoUQF/fI/6vctSossAo4gH6/atOAz+koZ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUZQCPgV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EE6606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 16:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUZQCPgV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 068E41F000DA;
	Wed, 30 Dec 2026 16:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647526;
	bh=sau18vTmal7KNSCmua1nQEYR74gKO3ZMhRW6NULKohs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dUZQCPgVnmxEdLq4UfxMsB+oo1NJR1nQeRQpTpBXFYn+pN4bfOH9fKilacjTT2xTa
	 ZVXTx/n5fQg/iAg66XS3z2miT22hnchOAFBrfV67WSk0UiaF1OWlCnfcoIZZ8dKg8r
	 k1V3EW0AUNDNcN0Belb1qLe8nHS4HkQWzD1UiWTxSkl9GrD6b9AYpWAqPYW8ZamAvw
	 ICFfPy0DeFyuDSkssgOfVg93f1butzL5qd5ODWtC00XaYDdgy2IfYbSl22rUmYKIIJ
	 OyE/BtErsKLw941fauPOEm/A9SqF4arhIAs3WsuvqmCJW+vkan/eTUUBSDCMc6fCrz
	 hnyrAxuvrJuyA==
Message-ID: <sashiko-outbox-293054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] virtio_pci: Use GFP_ATOMIC under admin virtqueue
 spinlock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahar Shitrit" <shshitrit@nvidia.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229161905.37776-2-shshitrit@nvidia.com>
References: <20261229161905.37776-1-shshitrit@nvidia.com>
 <20261229161905.37776-2-shshitrit@nvidia.com>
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
Date: Wed, 30 Dec 2026 16:18:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] virtio_pci: GFP_ATOMIC indirect fallback causes unbounded
  ENOSPC spin loop
--

commit 1ea87e9b41d9fdd04e4e806eda990d638f4c3992
Author: Shahar Shitrit <shshitrit@nvidia.com>

virtio_pci: Use GFP_ATOMIC under admin virtqueue spinlock

This commit switches the virtqueue_add_sgs() allocation in
virtqueue_exec_admin_cmd() from GFP_KERNEL to GFP_ATOMIC so it does not
sleep while holding admin_vq->lock with interrupts disabled.

> diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_p=
ci_modern.c
> index 28ccb2130e277..78b9972fbb169 100644
> --- a/drivers/virtio/virtio_pci_modern.c
> +++ b/drivers/virtio/virtio_pci_modern.c
> @@ -101,7 +101,7 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci=
_admin_vq *admin_vq,
>  		return -EIO;
> =20
>  	spin_lock_irqsave(&admin_vq->lock, flags);
> -	ret =3D virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_KERNEL);
> +	ret =3D virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_ATOMIC);
>  	if (ret < 0) {
>  		if (ret =3D=3D -ENOSPC) {
>  			spin_unlock_irqrestore(&admin_vq->lock, flags);

[Severity: High]
Can switching to GFP_ATOMIC inside the unbounded -ENOSPC retry loop turn an
indirect descriptor allocation failure into an infinite busy-spin?

VFIO live migration (virtiovf_read_device_context_chunk() ->
virtio_pci_admin_dev_parts_get()) passes scatterlists of 256+ order-0 pages.
alloc_indirect_{split,packed}() kmalloc 32 bytes per SG entry, so GFP_ATOMIC
cannot reclaim or compact for these multi-order allocations under pressure.

When indirect allocation fails, virtqueue_add_{split,packed}() fall back to
direct descriptors and return -ENOSPC when vq->vq.num_free < total_sg.  If
total_sg exceeds the ring size, the cpu_relax() loop spins forever without
cond_resched(), causing a soft lockup and starving vp_modern_avq_done().

Could the -ENOSPC path yield or bound retries when direct descriptors cannot
fit, instead of spinning indefinitely?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229161905.3777=
6-1-shshitrit@nvidia.com?part=3D1
