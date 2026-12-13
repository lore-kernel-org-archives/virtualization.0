Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144081;
	b=kRn8qJYW2FT2JRWTz2Ku0lvm4rqa5ZPY2SznDL5I46J+S6R2IRqjo52Gaa7gzwupfvfl
	 Nc975ex3oewwR6ckE3afBBGoWi4KD3Zro8ugby+d2f5Mh3JX0kFgTem5ZuZsozC7NgUdA
	 eoZBLmKl0vZRPe2QH03I11Smp7OwuaDJxnqiIIDcjLtKU5dtIoGxhDfT7ptdHZZ4liPT5
	 9vGRNwYZCfrWkagv8DTdKNVrh0ISzHsf84YZeOOknxGYBgr6Pe/MwhmgI9mvGHsBik7EO
	 rR0EuXUeT3/QPN6aVVdxecgFkBujDYtZrCsAvS/yBi4YXhX8efIzERZG389PAffZ0NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+ZCloRIyFd5zlEhpnGm8f9yq7KYHJDn4h2oGQyzzzVk=;
	b=xHc1Txga8wF8Iyu3NnZpyzVuR1aEG8GNiwGFN7m1rnwkaNzSPVru87L0JDiE962i1UiY
	 u1/0WoYlnPpg4ku9UVUSOipByRKLrrVz7p4bUj3uk4JtvhNaHAmr/7XJH4ChRxOu8c2ey
	 jvjagyihZpqgcYttI5hl6E952TgTvaDICPYDgNNtlPVHmeCDn0Itv8gvb1vMulZjRS8B1
	 4qx1u3z9qLiNF8PH8Dd+BLDiQDD7kMYsVrOuriSBVsfONJeXCO4nsMmM0Jcl8uRKS6VMT
	 +VjpdSmpXu23I2MFsPPPXC02kgxYuHthP0Tmthv/BehP+28CYlVVbaizo84f56miwxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gp+qLNGr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A26A606A31D
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 06:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gp+qLNGr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0870E1F01562;
	Sun, 13 Dec 2026 06:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144081;
	bh=+ZCloRIyFd5zlEhpnGm8f9yq7KYHJDn4h2oGQyzzzVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gp+qLNGrSN1Sn3BXm6LlaMR5Y9mImPns+xjzJOqf2fbV1IuswplcyMKSWlYEqOdx8
	 NV4fKOU8ha4Jk9Cda4JtxGolWB8xbSbCecjsyrEUQao2BASA0fCsDbXFKujgu816Ei
	 MctxCNlI4QXdawrXDf0FbBTYYF2moXl7K8B5M4o/nM6NfXa0W19NeGc3PWGOkvazkJ
	 yiVtLTEzxDQQD5Z0rV2Xd+KvVlr1hmFMhJND5EdiSklbObUdzce6/HEr0Tt9TJo9rv
	 u8gp+tYikzAAiwDDrokBSjgIdOWtxCzzgMdQEPUBqVHOveYEZVYBdf4ZGlEwQr/L/o
	 2NlWPQeBqVpkw==
Message-ID: <sashiko-outbox-266365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtiofs: flush the done works again after resetting
 the device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261213062917.1520799-2-oss.patchbox@gmail.com>
References: <20261213062917.1520799-2-oss.patchbox@gmail.com>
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
Date: Sun, 13 Dec 2026 06:41:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtiofs: virtio_fs_remove() still allows done_work re-queue
  before del_vqs()
--

commit dfce47313fb1f8f109f31b8052bc82f4ee8e7aee
Author: Yuho Choi <oss.patchbox@gmail.com>

virtiofs: flush the done works again after resetting the device

This commit adds a loop in virtio_fs_remove() to flush each virtqueue's
done_work after virtio_reset_device() and before virtio_fs_cleanup_vqs().

> diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
> index 6ddb2f181a16d..e28aa6defb7cd 100644
> --- a/fs/fuse/virtio_fs.c
> +++ b/fs/fuse/virtio_fs.c

[ ... ]

> @@ -1253,6 +1254,9 @@ static void virtio_fs_remove(struct virtio_device *=
vdev)
>  	virtio_fs_stop_all_queues(fs);
>  	virtio_fs_drain_all_queues_locked(fs);
>  	virtio_reset_device(vdev);
> +	/* Callbacks before the reset may have queued done_work again */
> +	for (i =3D 0; i < fs->nvqs; i++)
> +		flush_work(&fs->vqs[i].done_work);
>  	virtio_fs_cleanup_vqs(vdev);

[Severity: Medium]
Can a broken or malicious device still re-queue done_work after
flush_work() returns and before virtio_fs_cleanup_vqs() frees the IRQs?

virtio_reset_device() only calls virtio_break_device() when
CONFIG_VIRTIO_HARDEN_NOTIFICATION is enabled, which depends on BROKEN
and is disabled in standard builds.  Without it, vq->broken stays false
and virtio_synchronize_cbs() only waits for in-flight IRQ handlers
without disabling or freeing the IRQs.

Until virtio_fs_cleanup_vqs() calls del_vqs(), a device that ignores
reset can still raise an interrupt and trigger virtio_fs_vq_done(),
which unconditionally schedules done_work without checking
fsvq->connected:

CPU0                                CPU1
virtio_fs_remove()
  virtio_reset_device(vdev)
  flush_work(&fsvq->done_work)
                                    vring_interrupt()
                                      virtio_fs_vq_done()
                                        schedule_work(&fsvq->done_work)
  virtio_fs_cleanup_vqs(vdev)
  virtio_fs_put_locked(fs)
                                    virtio_fs_hiprio_done_work()
                                      ... fsvq->vq  <-- use-after-free

When the re-queued work runs after virtio_fs_cleanup_vqs() and
virtio_fs_put_locked(), it accesses the freed virtqueue and virtio_fs
objects.

Also, after draining and resetting the device, flush_work() runs any
pending done_work against reset virtqueues instead of canceling it.

Calling virtio_break_device(vdev) before virtio_reset_device(vdev) and
using disable_work_sync() (or cancel_work_sync()) on done_work would
prevent both re-queuing and running pending work on reset virtqueues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213062917.1520=
799-2-oss.patchbox@gmail.com?part=3D1
