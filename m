Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835528;
	b=47HIPs5ruvhL3c7jr9HA7UGBHBhNESrBHuaGze4BKcsbDB0TFaQgnCxHP3osY/W8xOc9
	 +ELfjWVDX4ESVvNp4xZ7VoKC/Bl/7+JXneMXTBkQiDWyxZ2sjon8nXL6oq5rzcD3wwkc2
	 wxYdgCpTqGj1NMtPfzCjlDUnCG2MGhQ9zLKhgji8cqZt4dDqmy/muS0dEvDgxvGNiWtPg
	 c/Gpn4Ji0eSCn1tlHTi8t2UGCHf73dXGgcZmqJCS499e9kdsY4PvGnBdvVdoDtM7HUKF6
	 rnbTwxPRctHiToEol6AfDPvyCJ0gjv8ZIh9xATWQVYlcfnRAtp8HFi2PauwREB0/pOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TSD5DyYXJj3ZALatp9r7CyxQRRCFwSrR1pMPxsiCzXA=;
	b=FhfoF3B18nhN54L9s38jasejS/ISCMOXQrT6KgaD/gI73PrDMj00oa3j60SQAkpqKLFW
	 iv5qZ5uNZcrd7dpf3fvl2yzUW/6IXMYTyOVfDDSD/xoMB1R2WvgkcjEXyjAvyr9O3o089
	 LsMhz4klfKom5s4t2J94ikCjUcdBxtZMQqbsUdrDqhCWySSPQelTr1GVPBejBVkaumyF4
	 WwzxRGZG1G1cOPs9J3KeYFepGAQnZg/u5+GKVp5LqOtTqNOSZxNynYzgE/IoexG+LNGcl
	 v4gnyGy4EPHjk9f7i/D0XmqscoAKV0JCwQtQ3HnHd4vd3ensrx5V4GXHjtgJy5pEZUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nC2caXfm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A559606A31F;
	Fri,  1 Jan 2027 20:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nC2caXfm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA1C1F000C4;
	Fri,  1 Jan 2027 20:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798835528;
	bh=TSD5DyYXJj3ZALatp9r7CyxQRRCFwSrR1pMPxsiCzXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nC2caXfmraQCHGIj2XMdyTo8fgEgm+So5LcBHchpFdqIF+CfFyJODREVENyCZWxAe
	 Y/JBLXTIqcavHNg6LanX2tK3kmUJzDLJzuWfSRvI46oEkoGwdqSpPDqDerzveTuaPL
	 ePlP8/CNPAM7cajBqIjbMvsonkqymlZtIvh8l9sfbgJxu0rMMiOv8XgYHzKZsQy/uw
	 d8/1wiZxO3WBDnRWwyY4zNziG5cxHefIpXL5Frj1ycK6+yMccqRzApiqd4FrTt1llA
	 gBpHMtic7l0exlt+Nf9Zph5XBg3SKdFvv8J/QEI9zzcsg38iZY2C4qPgBom4jiJHe/
	 xSfjC5nZ4Qayg==
Message-ID: <sashiko-outbox-294993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost-scsi: sync RCU readers when freeing workers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261231203145.3228893-1-0xbeac@gmail.com>
References: <20261231203145.3228893-1-0xbeac@gmail.com>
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
Date: Fri, 01 Jan 2027 20:32:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vhost-scsi: unconditional synchronize_rcu() stall on every fd
  close
- [Low] vhost-scsi: Fixes trailer cites 5efd97e6f0c7 instead of
  228a27cf78af
--

commit 0f66cd9a0a7f6e6e321258d8532717b733114dcb
Author: Yuansheng Yang <0xbeac@gmail.com>

> vhost-scsi: sync RCU readers when freeing workers
>
> vhost_scsi_release() calls vhost_dev_cleanup(&vs->dev, false), which
> skips synchronize_rcu() before vhost_workers_free() destroys the vhost
> workers.  A concurrent lockless vhost_vq_work_queue() caller can have
> already fetched vq->worker under rcu_read_lock() and then queue work on
> the freed worker.
>
> Pass sync=3Dtrue so workers are only freed after RCU readers complete.
>
> Fixes: 5efd97e6f0c7 ("vhost: synchronize with RCU readers when freeing wo=
rkers")
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

[Severity: Low]
Should the Fixes tag point to 228a27cf78af ("vhost: Allow worker switching
while work is queueing") instead?

Commit 5efd97e6f0c7 ("vhost: synchronize with RCU readers when freeing
workers") only added the sync parameter and kept the existing
non-synchronizing teardown in vhost_scsi_release().

The RCU-protected vq->worker reads without synchronize_rcu() in
vhost_workers_free() were introduced by 228a27cf78af ("vhost: Allow worker
switching while work is queueing"), so the current tag omits older stable
kernels from backport tracking.

> diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
> index 8beeff06a7a72..62c4a0edffff0 100644
> --- a/drivers/vhost/scsi.c
> +++ b/drivers/vhost/scsi.c
> @@ -2448,7 +2448,7 @@ static int vhost_scsi_release(struct inode *inode, =
struct file *f)
>  	mutex_unlock(&vs->dev.mutex);
>  	vhost_scsi_clear_endpoint(vs, &t);
>  	vhost_dev_stop(&vs->dev);
> -	vhost_dev_cleanup(&vs->dev, false);
> +	vhost_dev_cleanup(&vs->dev, true);
>  	kfree(vs->dev.vqs);
>  	kvfree(vs->vqs);
>  	kfree(vs->old_inflight);

[Severity: Medium]
Does passing sync=3Dtrue here add an unconditional synchronize_rcu() stall
and an extra vhost_dev_flush() pass to every /dev/vhost-scsi close?

vhost_scsi_open() sets dev->use_worker =3D true before VHOST_SET_OWNER, and
vhost_workers_free() does not check xa_empty(&dev->worker_xa).  Even an
open/close that never created any workers now blocks for a full RCU grace
period.

For active devices, vhost_scsi_release() already flushes all workers in
vhost_scsi_clear_endpoint() and vhost_dev_stop().  Adding synchronize_rcu()
and another serial vhost_dev_flush() over dev->worker_xa regresses
teardown latency linearly across multi-device or multi-VM shutdowns.

At minimum, skipping the sync block in vhost_workers_free() when
xa_empty(&dev->worker_xa) is true would avoid stalling closes that never
created workers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203145.3228=
893-1-0xbeac@gmail.com?part=3D1
