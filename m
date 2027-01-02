Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879442;
	b=Lb3r9uOda9R3QL8cO1xdeQN5RhHJEv8K1eYS5CLa/zxGX+PnqILJO1TpLCBa1ESUqCAo
	 c0aVfmf7aNE754uPAxySi0FTgWXzbJyfbj1oBpvvRm07XepzukZ2RbS7kObTZ1GMmAiSU
	 MNXOgC0hDnTesBwqX6gtUd7SHiTFEViNTuEBRSQUObkNgxhWoffswMCtX+82s/bkFbCGT
	 1HIJFiUxLcuIEzXJ0ugf1q2NYltvAGAdnIaXRhzT6lDSSKs1mZQ7Dg/cM5ssENsjhc5QM
	 kV57/f6JIBzEWCFKkjsvGcyx0QjOJPcops9TXqw5N9CX42Sx1wCSSowA5i6xMoXLtkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DkkEDJuNBkjqFIAVj7S9/X58qHSyWKYmzEeIPRxM0VI=;
	b=4dOxey2isfN+LVVEi9VhQD4MBKeXv2CMSdfOpESpu0FVjcYnDGudK3W3NqcuZa134CVC
	 bPE2mXvbsb/5fDpLnvF/7wDlkt0aKEDjRKRdqzMG+0GZgPDeS61QNtUVwtKSnoolCTsDO
	 SZIhgr2Q8aOUnNwVCnTQ8vbbqu77M9S7jeOREr+28odiSGmMUu65WkCDUqWN6zx+eqXuj
	 t8Bk6Rf6PIdasrtiey01CPxr3kWJ7EekL85uQkboHWTfw0V5ilc+1rihZRufm0Fa1L2W5
	 D869aIDbUtzT7TgCIFVOMfwbhxnmRjWn4e1jMD+6PI1h4eh6RbjQGWlV7XY3LHySg1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIRYzyyA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59A4606A697
	for <virtualization@lists.linux.dev>; Sat,  2 Jan 2027 08:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIRYzyyA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 438461F000D1;
	Sat,  2 Jan 2027 08:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798879442;
	bh=DkkEDJuNBkjqFIAVj7S9/X58qHSyWKYmzEeIPRxM0VI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SIRYzyyAdgBEPBHsETgUuWXw4B/OvzkZEmkHGvuntQa9/JsRwFZuVKnMWtdRqiVyO
	 0k+DH+WXzvAmvHQY/lp9alBY1kMfMqpQ0Uik34Z50walLeUWQXfVlgbjAWd2fd79eH
	 vqcwP5KhzJ4CuE+m0sU6Si64Zv3+wAIz1NK9Y9LsxjEWrCVOfm2c1EPOozK0bV8dfw
	 C7hjUiazbgrkw+gsKjH0qi4QvGxjCBLG0Xr4CLOAla56X3MQx9Cv/ga/jcbqe8fLBa
	 /pzVxD9woRwSHQ3VvwJl5A07Z+dtNTfuBioxTSvMZB5uomuHfEwLjsTk3Hx2oM7SRe
	 Z8pWBXdKg+hMg==
Message-ID: <sashiko-outbox-295262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vhost-scsi: sync RCU readers when freeing workers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20270102083321.642245-1-0xbeac@gmail.com>
References: <20270102083321.642245-1-0xbeac@gmail.com>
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
Date: Sat, 02 Jan 2027 08:44:01 +0000

> vhost_scsi_release() calls vhost_dev_cleanup(&vs->dev, false), which
> skips synchronize_rcu() in vhost_workers_free() before freeing the
> vhost workers.  This relies on the assumption from commit 5efd97e6f0c7
> ("vhost: synchronize with RCU readers when freeing workers") that
> stopping the virtqueues in vhost_dev_stop() prevents any concurrent
> vhost_vq_work_queue() callers.
>=20
> That assumption does not hold for command completion.  The target core
> calls vhost_scsi_release_cmd() from its target_completion kworker,
> which queues svq->completion_work via vhost_vq_work_queue() ->
> vhost_worker_queue().  After llist_add() and before
> worker->ops->wakeup(), an awake vhost worker can run
> vhost_scsi_complete_cmd_work() and release the inflight reference,
> allowing vhost_scsi_clear_endpoint() to finish and
> vhost_dev_cleanup(&vs->dev, false) to free the worker while the
> kworker still accesses it under rcu_read_lock().
>=20
> This is the same race fixed for vhost-net in commit 803b45f83129
> ("vhost: synchronize worker freeing on vhost-net teardown").  Pass
> sync=3Dtrue to vhost_dev_cleanup() in vhost_scsi_release() so
> vhost_workers_free() waits for RCU readers and flushes workers before
> freeing them.
>=20
> Fixes: 228a27cf78af ("vhost: Allow worker switching while work is queuein=
g")
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102083321.6422=
45-1-0xbeac@gmail.com?part=3D1
