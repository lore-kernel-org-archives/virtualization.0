Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085539;
	b=I1379Wt2zIs9HPTWSRs4KHy589eC1WTjwliqLNCLtM159tXnzDoYX06+75K3aIzm/LtY
	 f6KF1+602kIAlIN9DxRlZBc1CWECJXvqbxjw/QjsZA2g0VgB8mEt5PNmL8KApoY1TS93y
	 lHnJzd01ybXLfCyzF7l2EVeu9XWrj7JAzYKoto/lqVOLUQistnVOFOM6OamjAZ5fq/52L
	 Hgv0dvcLPZQipQUxLPNNQK0uHCDqmORWP5dMLrk+smKA4bstSIN9T/Muduux4IlnQJ8FS
	 ALxozKSVlR2GrOVrwbFPPPH0NEqZIgsMuBQYHcug9QXirQr7E9wDA6RYSm5lGBB+wBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GLOVBXYxIsS7w0xJaZWpMRdod1aYslMPdQ1xYwCMuzc=;
	b=B8BbXGqL6R07M0CCneZLfG4K8frsHrSEJOjjg5vP0jZBPurDTWtcP4KExIR3o2vJ7NKK
	 m0SOuETCidnms3SKL0BkGVTp8/U+9UKerZJLO18xtvkkmkbp2q22L3hf5CqKP4WzhPr+X
	 MLx3HLqLDL9NgWkoEgIrOwpYH1qVrA3P4UGM010kyEH+EV1R3Ui7/VStxT39A1pTBwGaX
	 5Y7KRQZm2QkPmKNRVBhxa/lphCApRcc16HoMKCFqg5sjKBMr1KflPKAyK630ruUFB+VjK
	 rYBWXp9ceypacQCJzabCiWyl9ieQ5xgC5JEiggqHZpv8/lDN3LcriTvHxASSZb0TPHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfSuVXfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885FC606A31D;
	Sat, 12 Dec 2026 14:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfSuVXfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069471F01562;
	Sat, 12 Dec 2026 14:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085539;
	bh=GLOVBXYxIsS7w0xJaZWpMRdod1aYslMPdQ1xYwCMuzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZfSuVXfPyjh3O67ARicifJpmM3uq24vmXd7t3jOJwENTvApOhJN4P5oaOWYEwGWTU
	 iD5f4eOEUM2TV5UqcfGdo+DoYH9S+Sbc3phKtoR4L6yO3YhIDRBrNyBcj1hNf92X4l
	 QnyG58yki2mfLtmK3oaCAm1YO2Dyar3lntmwkZsl4WQVl8/3sgUhvKJ0IC+EmcXV0y
	 9o4ng29pIX3BTm5pGVIfPEkg3H5fqBOUtunV//XU1jO7Ylb1pCwBSgZXKlPeUV5k7g
	 rFmUxGsvMb6kuraYHCf5qqYXxoP7rZ12tdc5s5tUGIktMOAjqRpsR60mkrPH3ZWVHk
	 H7mbqBDpwUj8Q==
Message-ID: <sashiko-outbox-265648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vringh: bound indirect descriptors walked per request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211142521.94281-1-bugs@stellman-greene.com>
References: <20261211142521.94281-1-bugs@stellman-greene.com>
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
Date: Sat, 12 Dec 2026 14:25:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] vringh: move_to_indirect() lacks upfront USHRT_MAX + 1 size
  check
- [Low] vringh: Fixes trailer cites f87d0fbb5798 instead of dbd29e075228
- [Low] vringh: __vringh_iov() check order masks -ELOOP with -E2BIG
--

commit e0520d7969e05ae2d8cc0958092533de3d5beab3
Author: Andrew Stellman <astellman@stellman-greene.com>

> vringh: bound indirect descriptors walked per request
>
> __vringh_iov() bounds a walk through an indirect table only by the
> length its descriptor claims. A guest can set NEXT in entry 0 to point
> back at itself, so each step adds the same entry to the iovec until the
> claimed count is reached. With vdpa_sim_net, a control queue request
> claiming 300000 entries grew the iovec array past KMALLOC_MAX_SIZE and
> ___kmalloc_large_node() warned, on mainline 7.4.0-rc6 with no test
> changes:
>
> [  170.203838] ------------[ cut here ]------------
> [  170.203843] WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x1=
40, CPU#7: vDPA sim worker/338
> [  170.203857] Modules linked in:
> [  170.203863] CPU: 7 UID: 0 PID: 338 Comm: vDPA sim worker Not tainted 7=
.4.0-rc6 #1 PREEMPT(full)
> [  170.203866] Hardware name: linux,dummy-virt (DT)
> [  170.203868] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYP=
E=3D--)
> [  170.203871] pc : ___kmalloc_large_node+0x120/0x140
> [  170.203874] lr : __kmalloc_node_track_caller_noprof+0x348/0x458
> [  170.203877] sp : ffff8000826177a0
> [  170.203878] x29: ffff8000826177a0 x28: ffffc3519ec98bd0 x27: 000000000=
0000000
> [  170.203882] x26: 0000000000800000 x25: 0000000000000000 x24: 00000000f=
fffffff
> [  170.203885] x23: 0000000000400000 x22: 0000000000800000 x21: 000000000=
0000001
> [  170.203888] x20: 0000000000000820 x19: ffff0000eec00000 x18: ffff0000e=
0a92190
> [  170.203891] x17: ffffc3519ec9d97c x16: ffffc3519ec998b4 x15: 0000ff85c=
dd5a400
> [  170.203894] x14: 0000000000000000 x13: 0000000000000000 x12: ffff80008=
26176e8
> [  170.203897] x11: 1ffff000104c2f3d x10: 0000000000080000 x9 : ffff0000e=
0a921e0
> [  170.203900] x8 : 1fffe0001c152439 x7 : 0000000010000800 x6 : 000000000=
0000000
> [  170.203903] x5 : 0000000000000000 x4 : ffff0000e2978000 x3 : ffffc3519=
ec998b4
> [  170.203906] x2 : 00000000ffffffff x1 : 0000000000000001 x0 : ffffc351a=
31f2000
> [  170.203909] Call trace:
> [  170.203912]  ___kmalloc_large_node+0x120/0x140 (P)
> [  170.203920]  __kmalloc_node_track_caller_noprof+0x348/0x458
> [  170.203923]  krealloc_node_align_noprof+0x19c/0x360
> [  170.203927]  __vringh_iov+0x854/0xb84
> [  170.203930]  vringh_getdesc_iotlb+0x394/0x778
> [  170.203932]  vdpasim_net_work+0x36c/0xd94
> [  170.203935]  vdpasim_work_fn+0x78/0x170
> [  170.203939]  kthread_worker_fn+0x21c/0x438
> [  170.203944]  kthread+0x36c/0x41c
> [  170.203947]  ret_from_fork+0x10/0x20
> [  170.203951] ---[ end trace 0000000000000000 ]---
>
> Return -E2BIG once a request has walked more than 65536 indirect
> entries.
>
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.
>
> Fixes: f87d0fbb5798 ("vringh: host-side implementation of virtio rings.")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

[Severity: Low]
Should the Fixes tag cite dbd29e075228 ("vringh: Fix loop descriptors check
in the indirect cases") instead of f87d0fbb5798 ("vringh: host-side
implementation of virtio rings.")?

In f87d0fbb5798, __vringh_iov() checked count++ =3D=3D vrh->vring.num across
both direct and indirect descriptors, so indirect walks were bounded by the
ring size.  Commit dbd29e075228 split out indirect_count and bounded it only
by desc_max, which comes from the guest-supplied desc->len.

> diff --git a/drivers/vhost/vringh.c b/drivers/vhost/vringh.c
> index 5094715dd8bc4..3b600f1b99152 100644
> --- a/drivers/vhost/vringh.c
> +++ b/drivers/vhost/vringh.c

[ ... ]

> @@ -334,10 +335,16 @@ __vringh_iov(struct vringh *vrh, u16 i,
>  		if (unlikely(err))
>  			goto fail;
> =20
> -		if (up_next =3D=3D -1)
> +		if (up_next =3D=3D -1) {
>  			count++;
> -		else
> +		} else {
>  			indirect_count++;
> +			if (unlikely(++indirect_total > USHRT_MAX + 1)) {
> +				vringh_bad("Too many indirect descriptors in %p", descs);
> +				err =3D -E2BIG;
> +				goto fail;
> +			}
> +		}

[Severity: Medium]
Should move_to_indirect() also reject indirect tables larger than
USHRT_MAX + 1 entries upfront, matching get_indirect() in
drivers/vhost/vhost.c?

Checking only inside the walk loop lets an oversized looping table run
65536 iterations before returning -E2BIG.  In mlx5_cvq_kick_handler(),
that performs 65536 locked IOTLB lookups under ndev->reslock and grows
iov->iov via GFP_ATOMIC krealloc_array() to 1-2 MiB (order-8 or order-9).

Those high-order atomic allocations can trigger page-allocation warnings
under fragmentation or remain allocated on the virtqueue after the error.
An invalid table claiming more than 65536 entries is also silently accepted
if its chain ends within 65536 steps.

Checking desc->len against USHRT_MAX + 1 in move_to_indirect() rejects
oversized tables immediately while keeping indirect_total here to bound
chained indirect tables.

> =20
>  		if (count > vrh->vring.num || indirect_count > desc_max) {
>  			vringh_bad("Descriptor loop in %p", descs);

[Severity: Low]
Does checking indirect_total before indirect_count > desc_max mask -ELOOP
with -E2BIG on a maximum-sized indirect table?

For a single 65536-entry indirect table (desc_max =3D=3D USHRT_MAX + 1) wit=
h a
descriptor loop, both checks trigger on step 65537.  Moving the
indirect_total check below the indirect_count > desc_max check preserves
-ELOOP and the "Descriptor loop" message for single-table loops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211142521.9428=
1-1-bugs@stellman-greene.com?part=3D1
