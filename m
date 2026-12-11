Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984641;
	b=YWTd9eGWtTmUjwZ01JlaHoj0iw1SwDTcBlHl83maGywbvHd4sGOxoSKhdm70OivLq6ix
	 hR41NOqdut8CFwtua+KN8SqdkgdssocaR5kRR2xTAJy6DniqcRfL13iPLUUo8ozAkuONk
	 kyg3k2aUgg12lOxZkeQfRqs7xfSlCKyZeyT8BCNAzz6fAl7KbJzHmbC+aM/wpuu86VhPF
	 h1yTXJWGmLOyLSUvG6UXHQD7gmSJYO4U2WiDmIDurofjN3n87ndM0MdmqV97iiBAQXf3Y
	 QXtznfKWBm6JQ9Om6aecpGoi+xdbrvqZv/DJgD7EfbG7Qg0TPftfOOE5jHqEuaboOAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xgux4yLpItVpIV2R3JIcafXHv0X1DjKQkMDRTLXAxv4=;
	b=TnOLdtnpyW0vjwLYsUtuIG1rPmC7BPRcHpsAnGbIwAGH3UDi7Qz3nfjayxlMMFJ21g61
	 4O+YyaS3+AFb+gQvY1EzXJXcF46Um6E473wTpWcB1wua7p5rsLsf1mhJhOtrwJEcvZ9aO
	 8LO19xrc+bAJzV3jSfEd4d4Bez7INZ4QWT4qE9jSYGt8R1tHLq++oY6pS5xL77dGEF1AM
	 nL2BnWOXJTrUrCP7We6jqViCn8bEQ5pMWRJaQnqIIN8S/VliSDp7B7OjSF/gcgkD8dRjm
	 M7qZ6EOu/ltEpRcBaNsU61X0dYAjdFOeEowZGw/J0fmQTXQB+yi440pOXtJ+VN7tP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNWn9CMh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD2F606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 10:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNWn9CMh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17D971F0092B;
	Fri, 11 Dec 2026 10:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984641;
	bh=Xgux4yLpItVpIV2R3JIcafXHv0X1DjKQkMDRTLXAxv4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aNWn9CMh0QWZ/bf+vzOxrrGYl5Gt7P43gSpP/qlvck2v08mgp9bFtxKSB8N28Jups
	 BIrnyPvntz5tzbEDVM3TcmplVTsiveiSIUxERITGc6i9Glf2ly9PfW4SVy+EQDqiA5
	 fC7mNaxwo3uomCGSjvm2B1QD8tDPKX0klt8sHVvkLGbrvOVleJwX40SfyrMVNPNKZz
	 Uhc/L3nN/sFoGjxCwtBWLCD29ICy2fnJHnRs5q2QZun375kC7mo+mPA5YJU8iUJd/6
	 fhZkxS+FavRXeRkKnZhhqya+F0XYpzZpJAxv4JcuRolUtzFOPTAN4Njx1i9ewDal7J
	 2jzhZ+feuYiXw==
Message-ID: <sashiko-outbox-263081@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] vhost_task: don't wait for frozen worker in
 vhost_task_stop()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prabhakar Reddy K" <k.prabhakarr84@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211093639.74817-1-K.Prabhakarr84@gmail.com>
References: <20261211093639.74817-1-K.Prabhakarr84@gmail.com>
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
Date: Fri, 11 Dec 2026 10:24:00 +0000

> vhost_task_stop() currently waits for the worker thread to exit by calling
> wait_for_completion(&vtsk->exited). However, vhost_task workers run as
> PF_USER_WORKER threads and call get_signal() when a signal or freeze
> request is pending.
>=20
> This causes an indefinite hang in the following scenario:
> 1. A process holding a vhost_task worker (for example, KVM's
>    kvm-nx-lpage-recovery thread) is frozen via cgroup v1 (__refrigerator),
>    cgroup v2 (do_freezer_trap), or stopped via SIGSTOP (do_signal_stop).
> 2. Another unfrozen process closes the last reference to the VM/device and
>    calls vhost_task_stop().
> 3. vhost_task_stop() sets VHOST_TASK_FLAGS_STOP and wakes the worker, but
>    get_signal() immediately loops back into the freeze/stop trap without
>    returning to vhost_task_fn().
> 4. complete(&vtsk->exited) is never reached, so vhost_task_stop() blocks
> [ ... ]
> Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Df59eab881ec20d423ab0
> Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps reg=
ression")
> Suggested-by: Jiaming Fan <fan.jiaming@hotmail.com>
> Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211093639.7481=
7-1-K.Prabhakarr84@gmail.com?part=3D1
