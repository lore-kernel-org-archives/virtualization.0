Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391443;
	b=uiWmYdNHmGDyXX7Yhu46HhiM24RplLrsKvLOEQy4OGI+KRu7wT9jce4HZZUN1LRnoM0Z
	 Lw046qfAp3Mw5ZFX1CkVtFoShr2TK3A1vfQbAvJA0uNITg543GIpjePg7p42G25Ls4QK4
	 XQ0CKEYSACbMXhU8+Pgo38ubEY2uROg6pa5a7U3ZN0Izh+Z41VWGIXzD4vZocPPuh13aG
	 rLszHZI/zcTHZ9nonwfTbA7d2sDpwIkwTQVjuzffa1FrD1BaWaBujesXDINrkZjZna+bb
	 b8uf+1aLhkV4agbaFpkM+PGPw6wGoWZy8+ecYi1FTs0oR0QnC7oNJL7Rjq98tzs03xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=//SWxeooKVaRNjpK8/sM3TURzYVmGxXgo6gI1Kexc1o=;
	b=bkwqBURv8k/Tt23725ACi/vWfDK2f8WpirAtcIiKH0kW8tcv+0tCHasYEPgDxpn87eCx
	 0bpYxgBnS34AiXj5RsxGMWMazp5tdKwJpk6dnDIOzZ3is8BTSldZ5Yy2nyCEyBypJV4jz
	 4/D+qV1H060SIbWeRlC9LhWDhUqeiseTldhCxEEzhpkldLpcD04nDbs/Vs18Lk/vTn42G
	 L0Om3A0K+0IopX1KsXPPyeMWgfEL0+M6Ie5y7yvzZKcjsB/m2yAvljNlX3yVkSmJi7T2r
	 0XJAUO7yPHQQqcbi2JoFtqZwMHdSNzRcys5P8V14aLHztbNRG2FR4obanvlFDDFpJcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KA1Qs0Q4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F264A606A69A
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 03:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KA1Qs0Q4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66921F01567;
	Wed, 16 Dec 2026 03:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391442;
	bh=//SWxeooKVaRNjpK8/sM3TURzYVmGxXgo6gI1Kexc1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KA1Qs0Q4gUhUiWtKVwVjKpfgMI7v9ukv72Zxzyd2Os0pRfMfBQcKoS8+/lKvSrAZZ
	 RSKuTSOADu9qi2XkFHgqjTfyyE/J7C4Mwf8ZB+qLTkRYujUod34Eg7Rdt7LetSWhIB
	 It9ELnT8/Zby+0T+9pKbU7f1OxK82i/lPotT8BNKfS49Py0e0PBFLDn/kbyBjxNQ6+
	 xzEgFz5CEQ4A1fxs17E2Dac8+fa1KM9/pTM5IJz/oF9BahV3Z7LaamaMzl7n4sZS8C
	 tpuAfF9edFHlRFgENA/Q8hwpwI1cfzSejn3ArTCC2vqvux7pEJXUwY18wzzGgq7Oqt
	 LTt4ZE7HVCS9Q==
Message-ID: <sashiko-outbox-271966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobby Eshleman" <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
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
Date: Wed, 16 Dec 2026 03:24:02 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1-3 and 7: no issues found.
- Patch 4 ("vsock: add a netlink command to assign the g2h devic..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 5 ("vsock/virtio: support guest device network namespace"): 3
  potential issues (3 Medium)
- Patch 6 ("selftests/vsock: test the guest vsock device network..."): 4
  potential issues (1 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 4-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-vsock-gues=
t-ns-v9-0-6b4dce2b822a@meta.com
