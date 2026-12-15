Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343433;
	b=bvWM44ykcKsUM3YfQcjDiS62Atn2+B0NhS+0kCYHPyp5z/PRVkAg3qjAawgoekfUUvmp
	 8ykr8O+lN13qSShu5vNjBTX4I0TadCrSw97SSkJIG7gQiWryGkOkdve7iEMZF+jkJdKs0
	 M3Rg15D2JBdq/jE6bsXFbYC872b5O1PV37jXziQmaXzYtu/NpElO4Hi+SN/+O8k79Uqps
	 OUA5BVLN9Smg3kPV8tS7D6lyWtYz8ysME/rutkBe3iDVpHwAnlybzHtqmyOzMAxLe9cU2
	 I487v5eygpPF/BVzZySc3/F8bY8XEBHWFJsUcnUKSwFrz7TDkCmPaba/Dm0gyDXCMxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343433;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZcgqClmTzCkWVpxFHmZI8r4H7meXLaXo7xQDnTPjfyQ=;
	b=kTS8GtF16RBZ8CKH+7UGGJHEVXUke4OFxtE3Mn1J0LcD++xmagSOhQeGqSbuIZWWdvx1
	 gIgreRjiw20e0W+jf0MFhQQUrz9CGhkYTQqXiiv2GGxP+/2ssGrnOoEq0jcKhBs7KO48u
	 LkgW2Sxzcta41PvwzRFwGf4fq0A4bRCS/xNzDvFqr85cSHm7gjR/4IV7SpeYYe4hbt+rl
	 ShNyUrR0Qndet3MaVcQau291kqdGP/TLgsRpW/7+s7EsKaPVyLkbf33SRITCCEAzOlIFV
	 aOKm+1lWKHb2te2yUV59h4I3DRgkeAnhrYzZGF3caZ59c82rBbu2A5OWT6gdFnbPb3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F1S/M3Kd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DAA606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 14:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1S/M3Kd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465A01F01564;
	Tue, 15 Dec 2026 14:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343432;
	bh=ZcgqClmTzCkWVpxFHmZI8r4H7meXLaXo7xQDnTPjfyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F1S/M3KdyRnjxmqlfm03HkxZsacCp8t/rCLEzkc1hpzwKp4rBpbjgYO037NwChPlq
	 9wjJZT1zg1/jVxIwmJEDyHPwCogQ51BQ/XlGbE8Zpr5btf6Fhgtqpbf0m/Nn78Uaj9
	 ovSTFzEU2vFgPBw/rpTvTNVtsXeo34x3wq13KHhUINKBmxS24QZF/tduJyIq3g5FYe
	 HrCSrIk5KFiIqyXS4f18rXlM2jRyAB6xvdO0yoxZl3cH6uPBn05p/0dZCUQceLK5HO
	 L8JJ2Q+vXivkZNoFSJfVw45Szwky8oyxjIbDxjutATG2PjgLwBQHakMqb2aHtJGlLi
	 ewg/D7xdexnyQ==
Message-ID: <sashiko-outbox-270750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 02/11] virtio_balloon: submit reported pages as
 individual buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Brendan Jackman" <jackmanb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Suren Baghdasaryan" <surenb@google.com>, "Jason
 Wang" <jasowang@redhat.com>, "Andrea Arcangeli" <aarcange@redhat.com>, "Dev
 Jain" <dev.jain@arm.com>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Greg
 Ungerer" <gerg@linux-m68k.org>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?SHVhbmcsIFlpbmc=?= <ying.huang@linux.alibaba.com>, "Lance Yang" <lance.yang@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Magnus Lindholm" <linmag7@gmail.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Ruben
 Hakobyan" <hruben@meta.com>, "Alexander Duyck" <alexander.h.duyck@linux.intel.com>, "Jason
 Wang" <jasowangio@gmail.com>, =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>, "Xuan
 Zhuo" <xuanzhuo@linux.alibaba.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>, =?utf-8?b?Qmo=?=
 =?utf-8?b?w7ZybiBSb3kgQmFyb24=?= <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>, "Alexandre
 Courbot" <acourbot@nvidia.com>, =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>
In-Reply-To: <39aa33d991a37f2f6e99c5922c852dec281394e7.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <39aa33d991a37f2f6e99c5922c852dec281394e7.1797256779.git.mst@redhat.com>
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
Date: Tue, 15 Dec 2026 14:03:50 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] virtio_balloon: infinite busy-loop on broken reporting_vq
- [Medium] virtio_balloon: per-buffer IRQ storm in page reporting
  without EVENT_IDX
- [Low] virtio_balloon: commit message contradicts code and leaves draft
  TODO
- [Low] virtio_ring: missing READ_ONCE in
  virtqueue_enable_cb_delayed_max_split()
--

commit 56a2bdf44a2faab3f11ee79f6648a0ba9406f4c5
Author: Michael S. Tsirkin <mst@redhat.com>

virtio_balloon: submit reported pages as individual buffers

This patch changes virtballoon_free_page_report() to submit each reported
scatterlist entry as a separate virtqueue buffer instead of a single
multi-descriptor buffer, and disables callbacks on reporting_vq except
while waiting for completions.

> Submit each reported page as a separate virtqueue buffer instead of one
> buffer with an sg list of all pages.  This also avoids indirect
> descriptor allocation (kmalloc in the reporting path).
>
> To avoid multiple buffers causing interrupt storms, keep callbacks
> disabled while we wait for an event.
>
> TODO: as an alternative, keep using virtqueue_enable_cb_delayed
> but add buffers after there's space in the ring.

[Severity: Low]
Is this part of the commit message accurate?

Callbacks are disabled while adding and polling buffers, but
virtballoon_free_page_report() re-enables them with
virtqueue_enable_cb_delayed_max() before sleeping in wait_event().

Also, virtballoon_validate() already clears VIRTIO_RING_F_INDIRECT_DESC
unconditionally, so indirect descriptor allocation was already avoided.
The TODO paragraph also looks like a leftover draft note.

> diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_ball=
oon.c
> index b30a0ca262926..eb84ed9d93cb5 100644
> --- a/drivers/virtio/virtio_balloon.c
> +++ b/drivers/virtio/virtio_balloon.c
> @@ -205,25 +205,53 @@ static int virtballoon_free_page_report(struct page=
_reporting_dev_info *pr_dev_i
>  	struct virtio_balloon *vb =3D
>  		container_of(pr_dev_info, struct virtio_balloon, pr_dev_info);
>  	struct virtqueue *vq =3D vb->reporting_vq;
> -	unsigned int unused, err;
> +	unsigned int i, err =3D 0;
> =20
>  	/* We should always be able to add these buffers to an empty queue. */
> -	err =3D virtqueue_add_inbuf(vq, sg, nents, vb, GFP_NOWAIT);
> +	for (i =3D 0; i < nents; i++) {
> +		struct scatterlist one;
> =20
> -	/*
> -	 * In the extremely unlikely case that something has occurred and we
> -	 * are able to trigger an error we will simply display a warning
> -	 * and exit without actually processing the pages.
> -	 */
> -	if (WARN_ON_ONCE(err))
> -		return err;
> +		sg_init_table(&one, 1);
> +		sg_set_page(&one, sg_page(&sg[i]), sg[i].length,
> +			    sg[i].offset);
> +		err =3D virtqueue_add_inbuf(vq, &one, 1, &sg[i], GFP_NOWAIT);

[Severity: Medium]
Can submitting each scatterlist entry as a separate buffer cause up to 32
interrupts and wakeups per batch when VIRTIO_RING_F_EVENT_IDX is not
negotiated?

When !vq->event, virtqueue_enable_cb_delayed_max() clears
VRING_AVAIL_F_NO_INTERRUPT on split rings (or sets
VRING_PACKED_EVENT_FLAG_ENABLE on packed rings), so the device interrupts
on every completed buffer.  Each reporting batch can contain up to
PAGE_REPORTING_CAPACITY (32) entries, turning a single interrupt and
vb->acked wakeup into up to 32 per batch even when the total batch size is
well below the 4 GiB descriptor-chain limit.

[ ... ]

> +	if (nents) {
> +		unsigned int unused;
> =20
> -	return 0;
> +		virtqueue_kick(vq);
> +
> +		/* When host has read buffer, this completes via balloon_ack. */
> +		i =3D 0;
> +		wait_event(vb->acked, ({
> +			for (;;) {
> +				virtqueue_disable_cb(vq);
> +				while (virtqueue_get_buf(vq, &unused))
> +					i++;
> +
> +				/* Stop waiting if device used all that we added. */
> +				if (i >=3D nents)
> +					break;
> +
> +				if (virtqueue_enable_cb_delayed_max(vq))
> +					break;
> +			}
> +			i >=3D nents;
> +		}));
> +	}

[Severity: High]
Can this loop spin forever without yielding if reporting_vq becomes broken?

When vq->broken is set (for example via BAD_RING() in virtqueue_get_buf()
on a malformed descriptor id, or via virtio_break_device() while used
entries remain unread), virtqueue_get_buf() returns NULL without advancing
last_used_idx, leaving i < nents.  Unlike virtqueue_enable_cb_delayed(),
virtqueue_enable_cb_delayed_max() from commit "virtio_ring: add
virtqueue_enable_cb_delayed_max" does not return true when vq->broken is
set, so its split and packed helpers keep seeing the unread used ring
entry and returning false.

Because the inner for (;;) loop never breaks or schedules, this turns the
pre-existing sleeping wait_event() hang into a CPU soft lockup and RCU
stall in the reporting kworker.  Returning true on vq->broken in
virtqueue_enable_cb_delayed_max() would prevent the busy-spin, and
checking virtqueue_is_broken(vq) here would avoid hanging altogether.

[Severity: Low]
Does calling virtqueue_enable_cb_delayed_max() on a split ring trigger a
data race on vq->split.vring.used->idx?

In commit "virtio_ring: add virtqueue_enable_cb_delayed_max",
virtqueue_enable_cb_delayed_max_split() reads vq->split.vring.used->idx
directly instead of using vring_read_split_used_idx(vq), which wraps the
device-writable ring read in READ_ONCE() as all other readers in
drivers/virtio/virtio_ring.c do.  Exercising it here will trigger KCSAN
warnings on split virtqueues and leaves the read unprotected against
compiler reloading or tearing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D2
