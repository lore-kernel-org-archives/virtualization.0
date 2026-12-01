Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087551;
	b=EIkMa0YbdapEs9xmEWcYId9LfFmu7o2qpUnK7aXL5MGFk6SlCgyz0wD/GIB6/b39HPCL
	 2P++eDF4bK0yqkRrd77I3rc0ywcxGsZVfTHlJN+r6gx0f8Su7YY+6kAj62hj/X7TMCX8H
	 VyA7Mew/2NwIdFQUayoBvenlJeZlfC+CUjRcth8sv3gRINIye70UG40ApZxeyBlDBmXGa
	 f51ED494eomFH/YOxPlGyZpN5Q3wo5pGVmgylkDK83GLz1rdWFQJaFV4KipQ2flfpy6/v
	 qW5QuFGmNtEfS2wcviVH1jKAGjklDxFujeUWazN9jbBnPjNJXqQsic70ve6eRa9msVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Fasy98yaa2n8+sIC4zH/wUvuEY/JuDD0eIePiFwcDhg=;
	b=aK1xbYZjkjO2R54VPVAruVn2bt+P9yP43RBE/Ekj5S3wpCasRpfcKCtuXiuTPiUg2UGc
	 cvH51fHEh8wmvNRNrbTyG6Ho81znFWxVQjXihVUqZ7u+sbdfrMKUobq3WOdO5uhUzaEFU
	 E25J+bthQbg385x651bfk6GIbL/mvD9ZTISIt5Q14Q7aLMdZYWx27Cot87rNVoTg6m1Pz
	 jwH1qBve1CnFyZDrKNAhF2K4j5JFrSIozQ+Rnw3/42K2+1pbCvbM0OYnZtyZDUsFwiqSK
	 qLTPjqDsWO6cGmaurCWIuOhmkvSjfgY93R4heWeZvNlHYk9AjpjdHuW0cRaskP/Jc2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6nXwIhH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B67A606A31A
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 01:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6nXwIhH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E77E1F000C1;
	Tue,  1 Dec 2026 01:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796087551;
	bh=Fasy98yaa2n8+sIC4zH/wUvuEY/JuDD0eIePiFwcDhg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N6nXwIhHJso2spVIrs/WnTBGNlZy2Jduz8V/R5mie5jbI21I4qSjG3KPzEVGsTM+Y
	 vLolkId+ylw4bwcUT2kWv+E3Z3ppDvANAiokwLmd5NBBcaE9SG0LJMDgVDDqE+uUlz
	 UmQCYr7C5b89Cw7HcF2sMneagMZP9KEXOgjgzzFmJB1NzE2pK6gxJbYaMUK7tQ1H8V
	 aJmqyrEXcdMooeDfXUrXM/p7JYctjoCoLbsne51y1Zx09QCx7+OENq0I+3oU3lLHWb
	 LECmByWvon4OklJbHJWZ15NpvANvkkXOiLFQnWgg8guwXrDcS4iE6yuVcDJpR6NpSp
	 bBdnCdmJIKR8A==
Message-ID: <sashiko-outbox-242312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] vsock: only undo SS_CONNECTING when connect()
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobby Eshleman" <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>
References: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 01:12:27 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

> vsock_connect() sleeps with the socket unlocked. Meanwhile the transport
> can complete the handshake, setting sock->state to SS_CONNECTED, and then
> reset the connection, e.g. in vhost_vsock_reset_orphans(),
> virtio_vsock_reset_sock() or vmci_transport_handle_detach(). When
> connect() gets the lock back, it finds sk_err set and moves the socket
> back to SS_UNCONNECTED. Userspace can then connect() the socket again,
> and a connect() to a CID on another transport makes
> vsock_assign_transport() release the transport the socket was connected
> on.
>=20
> Only move the socket back to SS_UNCONNECTED if it is still
> SS_CONNECTING. A socket that got connected stays SS_CONNECTED, and
> another connect() fails with -EISCONN.
>=20
> Likewise, only move sk_state to TCP_CLOSE if it is still TCP_SYN_SENT.
> Otherwise a second thread blocked in connect() on the same socket can
> time out after the first one failed and called listen(), and overwrite
> TCP_LISTEN.
>=20
> Fixes: d021c344051a ("VSOCK: Introduce VM Sockets")
> Reported-by: Kyle Zeng <kylebot@openai.com>
> Link: https://lore.kernel.org/netdev/20260909-vsock-connect-reset-closing=
-v1-1-50298b9ccfbf@rbox.co/
> Suggested-by: Michal Luczaj <mhal@rbox.co>
> Reviewed-by: Michal Luczaj <mhal@rbox.co>
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-vsock-conn=
ect-close-v3-1-7a9abc4e3474@meta.com?part=3D1
