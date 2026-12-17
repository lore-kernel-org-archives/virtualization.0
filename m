Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502808;
	b=j5Ni/0c1pS82hWuKPRf+oGyMPUkrLrTRBs+3I8IKPXfqH5t5jEb1O6TmEM4QhVw+lWdr
	 UkIOCh3t1GriePnzM5QYTuhm8m9XaDVRESzILmpA9KVApuZK6GJztRuJQqV6d+lrtksRh
	 l+iKHbGaHbVX1Kc+JC/+Z3opbqSSjx3bkuTZnR1JPZcLfK/r/mUolSfu8nRAr8f5tc2iZ
	 XSeEvi2ZPjAneQCD+aSirVJHsEkYoqbvLP8GeCF2xjc8oLWI5ECcP8oVUyOrWP3IQlPJb
	 0XiyupyTQAZbxuQ1vKVm1PXGIdFE3XOGj5wtkUoKNRfDswLdjDwtjdcKEh5nag1vl1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7ME4BUA58IiRVZyqX3BBOdLlEJp72UNqAIJraaKRFng=;
	b=5DRM9Lmip8R2tqoxdb3CSCUkvecGDG+pLfYM4d2FsfTNom4Yg5GP1Ln9Ygse2vf/LSyH
	 gHpWX5XxMpv6L8lvergd8VSFEruPtmWBQbEJMZ36Zu7jRmw6hrp5W5q6XJaGmwSYoP50H
	 v+tMbmlUKaoY1J0kXx/auuUjpk3aByRSoUtH6WEJCMOR6mDCjtO9QiCEstFyzNiF+WCJx
	 S2QrF+aUlAiSUBipFMz2v2kBy4If3V91/HqPVJEaGkXd0JDRaEE8zZCx9PCxQ3aBgDmZ6
	 xZD4X+AmHoCY3JCv0YBIB5zSJnkGr+gboE6kxuuUc4OCrUGjQMkbgj6Jxy2AMalLGaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+LpQRPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98257606A33E;
	Thu, 17 Dec 2026 10:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+LpQRPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95C71F01564;
	Thu, 17 Dec 2026 10:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502808;
	bh=7ME4BUA58IiRVZyqX3BBOdLlEJp72UNqAIJraaKRFng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N+LpQRPMovTx8VB2GAECrubport9PTSwKJ4/mVFnZ8og4rAWgy6EceXD+FuaANdaS
	 SWzF8bu57dsXOaD/RtCf/BQiu3VvB7/t5qJ34+tKqPBm6/biLtpgmTiC+EpvDmt5yX
	 KTPnxYb6gv7q8LkAxMBRWTJ84RnOKL3NZX9fR00Q7hh2CY3vtS43JpvYuz4lpQkS1T
	 c1e8rwzd8Nga64KAOhq9TbYf+PtO4BGPjRqB1mSqNVFSqP0YumyVoLlcbYJmhnNz+M
	 Mis+AG4eABgcFIXYFUNj1jFFAsM871Ki5BAjs9YByq8VF9TeXPo5NIPsFzChjcVjS/
	 vQrp3No+uO4RQ==
Message-ID: <sashiko-outbox-275000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 28/40] nitro_enclaves: Add NE_SET_NOTIFY_EVENTFD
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
In-Reply-To: <c982b19cc2eac242d9c47e1c4db0ba8dfa4c5dbb.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <c982b19cc2eac242d9c47e1c4db0ba8dfa4c5dbb.1797067768.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:20:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nitro_enclaves: ne_enclave_free_slot() leaves unbound mux
  bitmap bits set
- [Medium] nitro_enclaves: synchronize_rcu() stalls under mutexes on
  unbind and teardown
--

commit b120fda0bd9ead576e559dfdd675337cd432b34e
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_SET_NOTIFY_EVENTFD

This commit adds the NE_SET_NOTIFY_EVENTFD ioctl on the enclave fd to bind,
rebind, or unbind an eventfd for an enclave virtqueue's notify index, and
updates the interrupt multiplexer scan and slot teardown paths accordingly.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index e4e74008da52c..5281b9d3ae2ca 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -1909,6 +1912,357 @@ static int ne_start_enclave_ioctl(struct ne_encla=
ve *ne_enclave,

[ ... ]

> +static int ne_del_notify_eventfd(struct ne_enclave *ne_enclave,
> +				 struct ne_pci_dev *ne_pci_dev, u32 notify_index)
> +{
> +	struct ne_notify_binding *notify_binding =3D NULL;
> +	struct ne_mux_binding *binding =3D NULL;
> +	struct ne_notify_binding *entry =3D NULL;
> +	int rc;
> +
> +	rc =3D mutex_lock_killable(&ne_enclave->enclave_info_mutex);
> +	if (rc)
> +		return rc;

[ ... ]

> +	binding =3D xa_erase(&ne_pci_dev->notify_xa, notify_index);
> +	if (binding) {
> +		/*
> +		 * A handler that looked the binding up before the erase can
> +		 * take the bit after it and then look the index up again. A
> +		 * bind of the index can run as soon as the unbind returns, so
> +		 * wait for that handler first. Otherwise its second lookup
> +		 * finds the new binding and signals a kick the unbind drops.
> +		 */
> +		synchronize_rcu();
> +
> +		ne_mux_binding_free_rcu(binding);
> +	}

[Severity: Medium]
Can calling synchronize_rcu() here under ne_enclave->enclave_info_mutex
stall other enclaves and device operations?

ne_event_work_handler() holds the device-wide enclaves_list_mutex while
locking each running enclave's enclave_info_mutex, so waiting on a grace
period here blocks enclave creation, release, and slot-pool sysfs calls acr=
oss
the device.  Unbinding multiple queues also pays one grace period per queue.

ne_enclave_free_slot() has a similar stall: ne_pci_dev_detach_enclaves()
calls it per enclave during PCI remove and shutdown under enclaves_list_mut=
ex,
adding one synchronize_rcu() per enclave right before ne_mux_teardown() fre=
es
the IRQs and runs rcu_barrier().

In addition, ne_mux_binding_free_rcu() queues a redundant call_rcu() after
synchronize_rcu() has already finished here, and
ne_enclave_remove_all_notify_binding_entries() queues per-binding call_rcu()
callbacks right before ne_enclave_free_slot() calls synchronize_rcu().

[ ... ]

> @@ -2557,6 +2927,27 @@ int ne_enclave_free_slot(struct ne_pci_dev *ne_pci=
_dev,
>  	rc =3D ne_do_request(pdev, ENCLAVE_STOP,
>  			   &enclave_stop_request, sizeof(enclave_stop_request),
>  			   &cmd_reply, sizeof(cmd_reply));
> +
> +	/*
> +	 * The notify index of a queue belongs to the slot, so the device is fr=
ee
> +	 * to give it to another enclave once the slot is freed. Take the
> +	 * bindings of this enclave out of the xarray the handler looks them up
> +	 * in before that, or a bind for the reissued index finds the entry
> +	 * still taken. This happens whether or not the stop went through,
> +	 * because an unbind of the device tears the multiplexer down next.
> +	 *
> +	 * A handler that looked up a binding of this enclave before it was
> +	 * erased here can still be running. Were the index reissued under it,
> +	 * it would take the bit of a notification the device raises for the
> +	 * next owner and signal this enclave's eventfd instead, so wait for it
> +	 * before the slot goes.
> +	 */
> +	if (!list_empty(&ne_enclave->notify_bindings)) {
> +		ne_enclave_remove_all_notify_binding_entries(ne_enclave, ne_pci_dev);
> +
> +		synchronize_rcu();
> +	}
> +
>  	if (rc < 0)
>  		return rc;

[Severity: Medium]
Can this leave stale mux bitmap bits set for queues that are not currently
in ne_enclave->notify_bindings?

ne_mux_scan() leaves a set bit in mux_vec->bitmap when xa_load() finds no
binding.  If an enclave kicks a virtqueue that was never bound, or kicks one
after NE_EVENTFD_UNBIND and before ENCLAVE_STOP finishes, that bit is not
cleared here because only ne_enclave->notify_bindings is walked.

Once SLOT_FREE lets the device reissue the notify index to another enclave,
ne_set_notify_eventfd() consumes the leftover bit and delivers a spurious
eventfd_signal() to the new enclave.  Until then, an orphaned bit within
max_bit also causes a wasted xa_load() in ne_mux_scan() on every interrupt.

Walking ne_enclave->devices to call ne_mux_drop_bit() for every notify index
the slot owns before SLOT_FREE would clear these bits too.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D28
