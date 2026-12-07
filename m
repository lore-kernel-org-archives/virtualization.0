Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641512;
	b=VHU06tyq6A+nj7zW74OelwL9gkg98hIQVS1flEBbFuJQU1nJYkzhXukmPvDYRsZZXIw7
	 t2lIRTG46+SMACuDJadeY+kCS+j5y4iumE22r8hTAywmdz0IiL1AzA6jH/d86zwDaDqKF
	 m2REgoLrrHwO406NyxGb9hWcaDvqXh4Ck+tFm6hyRC7PRE+cmaWh/HYrz/emA8VI1Z8K3
	 nq88usGLtXBerddwPQbfabt8ShO2/lHQKsEfCke+N48TKwW2N2vENj9ErMKSjMmXkeiez
	 ycZNGzpX1zYJpEVgf8bNM/RgPh9I3MS1mPc73ZArG0wMQDiYX38lPRIL2RdZQDM5ELw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ClyhcCrzykfUj/YZYIEAVyquwWdo+wLrbRBQGNV1u90=;
	b=u4p50OH6Uazc6+L8fCXFBh5o4088rYoO9i2a66Uh6a7d15vq8Q0ipwM3E7Ua3DfLUwuU
	 IZH29jY4jYl3XmSqkIkVi+GF3W/OFA0vaqsagW3qL94C0nvEkKxrDY+o4yc50kMcmyqXU
	 U0A+htb/DTG2js/JU2PG6PK1Lw5gyFqzBs5jVDUBhUY9kRIS+vSz4AjwjpwH2qCqtwNae
	 GkIPYQ+nqkRMS335SHrEfO+oKAu80o0bzHJIEafbxC6JB01D5dyvfsZ27TfJeXcc8ZyjF
	 EHMoUOMHtRZx1SawuL41aYElmJpOpkDO1Lf2zFrzuuQK29HYi9N3GmDwR1BZuOWZx3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KikV3+g4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BBE606A31F
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 11:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KikV3+g4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98C31F0093B;
	Mon,  7 Dec 2026 11:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641512;
	bh=ClyhcCrzykfUj/YZYIEAVyquwWdo+wLrbRBQGNV1u90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KikV3+g42tWCfFfyyGz9Dyglc0YhW27sri0+qADBBxmZUQCjkHnQoLQpbXpKlBmHU
	 Qlwbxz3uh4Hlilsvsubrauutu8wqa7NlaAq1BL9CyDytFEjZELL8DOOMtP4+Ym44Jk
	 5JQsjJJytYufvRYCS/i7tixqAL7d6wYictB8LC9M7jU9L6/weEgcBRykgxFeJEAAR5
	 5gcxDFXsQodYhfbQv6npmWhZFFAp0j+WBXlA+lzJVnZeKoDGOABtlCV4NirBFkLNgE
	 al4CFLO6gZoKjs3ozKuacSjOgiF4giPosO5rHgwWlZbKdJL+h5NDPpyuIx0o1t9AEl
	 bnzQO3LktoB4g==
Message-ID: <sashiko-outbox-253849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] virtio-mmio: free the IRQ before tearing down the
 virtqueues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Yuwei" <zhangyuwei20@huawei.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207104833.1048288-1-zhangyuwei20@huawei.com>
References: <20261207104833.1048288-1-zhangyuwei20@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:05:10 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

> vm_interrupt() walks vdev->vqs without any locking to dispatch
> vring_interrupt() for every virtqueue of the device.  The virtqueues,
> however, are unlinked from that list and freed by
> vring_del_virtqueue(), which only takes vqs_list_lock against other
> users that also take it; the lockless interrupt handler is not
> serialized against them.
>=20
> Since vm_del_vqs() frees the IRQ only after deleting all virtqueues,
> the interrupt line stays enabled for the whole teardown.  If the
> device raises an interrupt while another CPU is in vm_del_vq(), the
> handler can iterate over a list entry that is being unlinked, or
> dereference (and call the driver callback of) a virtqueue that is
> freed underneath it, resulting in a use-after-free:
>=20
>   CPU0 (vm_del_vqs)              CPU1 (vm_interrupt)
> [ ... ]
> non-irqsave spin_lock() users in the virtio core.
>=20
> Fixes: 564a69ad90d1 ("virtio-mmio: Remove virtqueue list from mmio device=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhang Yuwei <zhangyuwei20@huawei.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207104833.1048=
288-1-zhangyuwei20@huawei.com?part=3D1
