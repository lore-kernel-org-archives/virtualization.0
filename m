Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502814;
	b=3kJMjRFsKmdt1dhmf3ASUgPvPP2zEK6X+mTUekD+y+0GpgjQB7jgRMmayHOEJUO3R0GT
	 kvDctYRXJcma3aFrSrg3ZBASjP/dvT8rJzO9xbHcyNNLWSu+gDgCc+mPPA9XenUHlJMia
	 2UKW4sQFxOjnkr6CTQVEqOAqXhkrDI9AfHwLLZHqtWM6p3yJ+ba4nsKP54Q5PurHyzcPv
	 r+44UqGmIumnR8wA/iFPVpwRbSt7Gz7NFQHcCfBKLZ3PwJE+nefhsOMMF2CHffx+eF7gm
	 R9N5Toh4RHioU7I/Y977nIioD8DZ0HmUFZ5hTlN0NEcIBfdrAp3Ws/j2ZDFES0dWUSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hnuSZn7tJnQvCbNQoG7kHwql8jXvdam7i87wolQ5KLI=;
	b=K575D2YxtqymvXXpUEQZ8VGHZe72kiSG06pFJniJExWq3xWxFS9FAFd1uO5YH+FXstgz
	 APpIsyRypNtWl4P/vRL6IhxJ7KpPwna+zF7dQAkNXSP6OWb9jO2Or07vlzb1UBEjbBmYR
	 WjsyghSJD9oKZHtRTyQ1rd16HjIqBnYFgFywL7akApohe8/s691ZcVuO/E5vi8mUKuSA2
	 W4S1HgtYb2kKSy1KwkrOYwtC4IE5T4m36/l5hgEK5CLaRrh/RSn6PdxkDM0yo0P7xQ9p3
	 NL9P6/9jmSqsam3oiTFa0QHAK3jAjdyuXrdEw9fhmw2KzJsNnkaewRhpq7LyUjvW7pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5o3ZFAR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EA0606A699;
	Thu, 17 Dec 2026 10:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5o3ZFAR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0567D1F01565;
	Thu, 17 Dec 2026 10:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502814;
	bh=hnuSZn7tJnQvCbNQoG7kHwql8jXvdam7i87wolQ5KLI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T5o3ZFARoK4eOZ7aRHSpma1MpT55KmU/UOcgtjE50xFYCdp0djaBtKKivn/KbYoQ8
	 5Ipf9EfBeH1oz6QzIXuxe7C1ndOTkvKGV7HgXTdGDLCuVMJnrENYqX76UVqSD9Js+3
	 +vLPEgMGlKzThT15gOFHjcgKdKaiQGWH9+c+3nKiUr9QZUAluubqOuRP2zRxx1ue6R
	 wzb2bnEjHttoEtG2baXZHivx/1qZejrooMlO8bWwcQugzljfuBH7bt/tX+EqidP5eP
	 9ewmoW1altbav/OE5x5LBxQ4DMNF5hMR5Y9NP5wxDo2kZxfHH6WUYI53O4wpI9SqDJ
	 XixOb1WgIrJbg==
Message-ID: <sashiko-outbox-275004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 32/40] nitro_enclaves: Add NE_SET_VRING_CALL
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
In-Reply-To: <148d6bb74d15c64c102ef08d5badcb67795862e8.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <148d6bb74d15c64c102ef08d5badcb67795862e8.1797067768.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:20:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: undrained eventfd count in ne_doorbell_arm()
  wedges writes
--

commit 756c6946c9c1c9bf748dda0444f08afd412c9b8c
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_SET_VRING_CALL

This commit adds the NE_SET_VRING_CALL ioctl to bind an eventfd to an
enclave virtqueue doorbell so that signalling the eventfd rings the
doorbell.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index daee939c75e7c..03286cc49551e 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
> @@ -2272,6 +2272,328 @@ static void ne_enclave_remove_all_notify_binding_=
entries(struct ne_enclave *ne_e

[ ... ]

> +static void ne_doorbell_arm(struct ne_doorbell_binding *binding,
> +			    struct file *file)
> +{
> +	__poll_t mask =3D 0;
> +
> +	init_waitqueue_func_entry(&binding->wait, ne_doorbell_ring);
> +	init_poll_funcptr(&binding->pt, ne_doorbell_queue_proc);
> +
> +	mask =3D vfs_poll(file, &binding->pt);
> +
> +	/*
> +	 * Ring for a signal the eventfd was already carrying. The count stays
> +	 * on the eventfd for the wake up path to take, which runs with the
> +	 * lock eventfd_ctx_do_read() needs held.
> +	 */
> +	if (mask & EPOLLIN)
> +		ne_doorbell_write(binding);
> +}

[ ... ]

> +static void ne_doorbell_disarm(struct ne_doorbell_binding *binding)
> +{
> +	remove_wait_queue(binding->wqh, &binding->wait);
> +
> +	eventfd_ctx_put(binding->ctx);
> +}

[Severity: Medium]
Can leaving ctx->count undrained in ne_doorbell_arm() wedge subsequent
writes to the eventfd?

In eventfd_write(), wake_up_locked_poll() for EPOLLIN only runs when
ULLONG_MAX - ctx->count > ucnt.  If the eventfd is already saturated when
bound, later writes return -EAGAIN or block waiting for EPOLLOUT forever,
and ne_doorbell_ring() never runs to drain the counter or ring the doorbell.

Similarly, ne_doorbell_disarm() uses remove_wait_queue() instead of
eventfd_ctx_remove_wait_queue(), leaving any undrained count on the eventfd
across unbind or rebind without waking blocked EPOLLOUT waiters.

On EFD_SEMAPHORE eventfds, ne_doorbell_ring() also only decrements
ctx->count by one per wakeup, so writes with ucnt > 1 can accumulate to the
same stall.

Locking binding->wqh->lock in ne_doorbell_arm() to drain ctx->count with
eventfd_ctx_do_read() and wake EPOLLOUT waiters when non-zero, together with
eventfd_ctx_remove_wait_queue() in ne_doorbell_disarm(), would avoid
leaving stale counts behind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D32
