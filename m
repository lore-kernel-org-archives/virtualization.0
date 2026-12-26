Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256020;
	b=keDhf6EjeqE8OLHyNPfX1faFgBOpf9fg4nJ9GBc6h44qbl0pfv2BdLDHbwy7Yd0Ak2GV
	 mtRXYlgu/OmnwInCJkD1mxbXR5x9rZzcN1jDTpoByUv//pGGgX8CKCCpTscJafSSOnNzg
	 WJYdic7gt+RANL7KiI4Tviftm4+LF6luF+tmT9Y8xIFcZNNOldgore53aLvFVd+2kEacQ
	 klrmgxXhmq5eCEPGsduMY0r9869J1D3OwgpsFyfXUhHiVG9kII3GrdQb7F9vWEDbsj/25
	 3aFse7FC3lCj2VMrEvteHtwUAOlmOnFpMTl8TH3ayeAvqldxNq3k+b4zEwpR31xBC+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RmbUBDhnMuuh4lAQiYfg0rzK4SfjX2q+8FCUy15vrEA=;
	b=sHy9YhIjKeIeCPpVMF3Jx9YTWmSqkmCE2JFdb6dtKX6+oAjTuyglbH0A+C0g/pdu7lJc
	 7Zl9zHURshVZI0SKNTblrK+LLO68tnotHR5I9EjnJurpP7lekAolcjHD5veYCFjJpRhVP
	 8aXzTypZzl89QaKxumSksy1egYdt37RXqxgqpaW0houY//Vtye41690/fz1S4uOU295aT
	 9G30RPpX3bKt4yz4EZjtQPzJFZ2nk77k7R6E6W/urPbMbfeOjWfFEYVQxugNq6Rm/UoCz
	 6foEq0ycG2k9NVrIBfaa1d5iTPiv/ysT+Z1jJaoODxP8YDoFau26FQwfS8yXNBTuD9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqxrcM61;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3870606A31A
	for <virtualization@lists.linux.dev>; Sat, 26 Dec 2026 03:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqxrcM61
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236391F000D9;
	Sat, 26 Dec 2026 03:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798256020;
	bh=RmbUBDhnMuuh4lAQiYfg0rzK4SfjX2q+8FCUy15vrEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UqxrcM61Po1kb1BvcBjqTXiNQNCHK2n4yyUDvGWSdd57jS0B4uUUvo6nXE0zQwSC7
	 1uan9J01dDdl7RbxeUESdoF4w+WnwiS1LiM1BtjG9x+8NA9CpIdM11uvCEbpjAfJXd
	 /amwRuDS8oRQxibjtyWh9jXoMrPeBwt0QsL4A3mp3aJV/kmGEZQV0xEWLsNvilAINk
	 vGW6FCUGotprnKT/xG2GiMH8Lzggw8znrT6dsTrKtRz7jLgK9lDNC/UB5J0PT3Kdi/
	 I/JzpuY8LdoVn9M4MMrlBnjeCdlcj2atCHrY58ckGfaIaN9Fjff4e6hxQoJLCxfFIb
	 pA54zCBkz+sUw==
Message-ID: <sashiko-outbox-288629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] virtio-net: ignore announce requests without
 GUEST_ANNOUNCE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingshu Liu" <17868388227@163.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261226032709.7310-1-17868388227@163.com>
References: <20261225031413.95196-1-17868388227@163.com>
 <20261226032709.7310-1-17868388227@163.com>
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
Date: Sat, 26 Dec 2026 03:33:39 +0000

> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
>=20
> virtnet_config_changed_work() acts on VIRTIO_NET_S_ANNOUNCE whenever
> VIRTIO_NET_F_STATUS is negotiated. It does not check whether
> VIRTIO_NET_F_GUEST_ANNOUNCE was negotiated.
>=20
> A device may use this status bit for announcement only after
> GUEST_ANNOUNCE has been negotiated. Checking the bit unconditionally
> means the device cannot use it for any other purpose.
>=20
> Ignore the bit unless GUEST_ANNOUNCE was negotiated. Link status
> handling is unchanged.
>=20
> The issue was found while testing virtio-net feature and config
> combinations.
>=20
> Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
> Cc: Bin Yu <byu@xidian.edu.cn>
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226032709.7310=
-1-17868388227@163.com?part=3D1
