Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415434;
	b=CqihS6erLOBCWfMLgbzZOyQH0e6RmKHJhVc+D/7bCtgydLzCZEvb2vjqfohaNVRCM0+C
	 un/MWwIZOObw3X8R/yZBZpufk4zYD7P7472kBILKYDgDgIEUnrHH59EmDmH/qDaLWF3ea
	 im42qHzvcm7lQoydzpqdLfQHtu4LwxPHoshhx3zB166AJqCKSVEzX5Bj+aOvhV6Iz8OhO
	 nkvroIzWvPuIo3vCfTCHCSM4qkykAQTxLK4w29tAu7d2whG6BLJCGuqXtaluO7MLMsN0g
	 rBCzqCXlQdZMujWAGAwVWkc0cDiGQN8FQmZjF4Cq8XN+ZFmfw+bz0VkbMSgFlSerCTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415434;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+BIhIDJyYED6vLYNYF6My+Q5Ts200KbYhm53KAbOwhI=;
	b=t4Td2euzuz735X0FBP37ZuA59Tb0pYEMRKJuozw4lU68R8n+R0KcZq4f95kl8ER3sB3e
	 ZN5f0aFmUW2sy6GlZFLaWMcrlRwaqVopJMsQiwWvR9FV+CtogEPhgzZWRrGTfyF5RUTqk
	 ss5MLYg/vuZe/gXGkLZJTXPR7UoasojAg/VwueOMp0qEEAkZTPIMTDW8TAPLTDCU+DQ1U
	 5Jdqw0HXBepDCrQWzRdhcHES+Uepko7uET5q2VcaL7l9NTU52+Fm4vKFKTuEJUz+EQSC3
	 FbFKlMV1NJZ/lEOKcWZOjIGxLRWyWvF9Y5zYD56COT1WpZAkPOpHIHoEDWeq/EUCS+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhgMw5Xo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DA4606A31F
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 10:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhgMw5Xo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACD371F00936;
	Wed, 16 Dec 2026 10:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415433;
	bh=+BIhIDJyYED6vLYNYF6My+Q5Ts200KbYhm53KAbOwhI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mhgMw5XoGdanMHL91Ct13PTlSjNALXb0JkUAfm5h9bIau7NLgTbjG6R1IgxYT12N7
	 5PyzUHGeUNk9Btt9QZcCD1ygcUYntUCYbOZMbEDveJUiLuBl0nm/gUuyRh528INQ+z
	 +sljIdafU3FwYELwX6ww9SQvKpOwzDHQTgIfBktV2rpm3mY2Y/XWHR1gxmBiHG+ao0
	 t4fJXE0bRUTl7MXoDKwgEw0miB6wCz5J1DbZT8Tg6tGPFdwx2A1EmpqJYPT/c+3BLA
	 JfPuhAP3+y4W081LcQnsbEjJK9qS5mjuK7pnTjnQgj80eYK+Rr2eMGEbWktTrFScYc
	 UkiqLn1I9Wjgw==
Message-ID: <sashiko-outbox-272687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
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
Date: Wed, 16 Dec 2026 10:03:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] virtiofs: __GFP_NOFAIL in virtio_fs_hiprio_dispatch_work()
  risks OOM deadlock
- [Medium] virtiofs: eager deferred_forgets conversion stalls teardown
  and doubles slab
- [Low] virtiofs: use memalloc_nofs_save() instead of direct GFP_NOFS in
  forget paths
--

commit 237e953253fbd21517f8fc83fae4eab10dc55512
Author: Chris Down <chris@chrisdown.name>

virtiofs: don't allocate with __GFP_NOFAIL when reclaim sends a FORGET

This commit removes __GFP_NOFAIL from the allocation in
virtio_fs_send_forget() and defers failed allocations to
virtio_fs_hiprio_dispatch_work() via a per-vq deferred_forgets list.

> diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
> index 6ddb2f181a16d..f6d5d69142242 100644
> --- a/fs/fuse/virtio_fs.c
> +++ b/fs/fuse/virtio_fs.c

[ ... ]

> @@ -673,9 +690,27 @@ static int send_forget_request(struct virtio_fs_vq *=
fsvq,
>  static void virtio_fs_hiprio_dispatch_work(struct work_struct *work)
>  {
>  	struct virtio_fs_forget *forget;
> +	struct fuse_forget_link *link, *next;
>  	struct virtio_fs_vq *fsvq =3D container_of(work, struct virtio_fs_vq,
>  						 dispatch_work);
>  	pr_debug("virtio-fs: worker %s called.\n", __func__);
> +
> +	spin_lock(&fsvq->lock);
> +	link =3D fsvq->deferred_forgets;
> +	fsvq->deferred_forgets =3D NULL;
> +	spin_unlock(&fsvq->lock);
> +
> +	for (; link; link =3D next) {
> +		next =3D link->next;
> +		forget =3D kmalloc_obj(*forget, GFP_NOFS | __GFP_NOFAIL);
> +		virtio_fs_init_forget(forget, link,
> +				      fuse_get_unique(&fsvq->fud->chan->iq));
> +		kfree(link);
> +		spin_lock(&fsvq->lock);
> +		list_add_tail(&forget->list, &fsvq->queued_reqs);
> +		spin_unlock(&fsvq->lock);
> +	}
> +
>  	while (1) {

[Severity: High]
Can this unbounded GFP_NOFS | __GFP_NOFAIL loop deadlock the guest under
OOM?

virtio_fs_send_forget() schedules dispatch_work on system_percpu_wq,
which has no WQ_MEM_RECLAIM rescuer.  In a root-cgroup kworker, GFP_NOFS
makes out_of_memory() skip victim selection and return true, so
__GFP_NOFAIL drains emergency reserves and then loops indefinitely.

virtio_fs_vq_done() schedules virtio_fs_hiprio_done_work() and
virtio_fs_requests_done_work() on that same system_percpu_wq pool.  If
workers block here and new workers cannot be created, completion work
cannot run to free completed virtio_fs_forget objects or finish
writeback.

Using a dedicated WQ_MEM_RECLAIM workqueue separate from completion work
and avoiding unbounded __GFP_NOFAIL allocations (for example via a
mempool) would preserve forward progress under memory exhaustion.

[Severity: Medium]
Should deferred_forgets be converted lazily instead of all upfront before
checking fsvq->connected or draining queued_reqs?

During unmount (virtio_fs_conn_destroy()) or device removal,
virtio_fs_drain_queue() waits on in_flight_zero under virtio_fs_mutex
after clearing fsvq->connected.  This loop still allocates every deferred
entry with __GFP_NOFAIL only for send_forget_request() to drop it.

While connected under memory pressure, converting the backlog upfront
trades kmalloc-32 links for kmalloc-64 virtio_fs_forget objects before
draining queued_reqs, pinning extra slab if the virtqueue returns
-ENOSPC, and takes fsvq->lock once per entry.

Draining queued_reqs first, freeing deferred links directly when
!fsvq->connected, and converting entries lazily (checking
deferred_forgets in virtio_fs_hiprio_done_work() too) would avoid the
teardown stall and upfront slab amplification.

[ ... ]

> @@ -1299,25 +1334,26 @@ static struct virtio_driver virtio_fs_driver =3D {
>  static void virtio_fs_send_forget(struct fuse_iqueue *fiq, struct fuse_f=
orget_link *link)
>  {
>  	struct virtio_fs_forget *forget;

[ ... ]

> +	forget =3D kmalloc_obj(*forget, GFP_NOFS | __GFP_NOWARN);

[Severity: Low]
Could the forget allocations here and in virtio_fs_hiprio_dispatch_work()
use scoped memalloc_nofs_save()/memalloc_nofs_restore() with GFP_KERNEL
instead of passing GFP_NOFS directly?

That matches the preferred MM allocation convention and the sibling
virtio_fs_request_dispatch_work() worker in the same file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1a943c2043cb8298f73=
94e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name?part=3D1
