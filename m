Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488760;
	b=5lA4Y34sRr+cvvUWmEcJO+pwsaZUIns91YjcR065oKj5Wz5cQ4pwg+Z/6u4fyywOInlM
	 4gsTPLOnOWrmYcTkC/uZXpx7ybQjXxYCgWJ6+LKx/iRfMOq2wrLUW6EieIOJX43qKTsUp
	 3f3yZ6vqKb+Z7v2H0kwwpbJrdZKHJUaTV8vwWdWNuAhOHJgqQiW9VK+P/edN9LtGoLlZQ
	 wAEaR1QCcHFoWLI8ySvJo56MjZrUpUn6CSx0WRK0Er+xjktaS0YEEIoYT78PUpNAKm31a
	 m3cxHeHyKdZgfzDqoLQGV4IB/bqAw90u9D12X33wSOWG6QwCycs8wXbi7oRranEAOuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=temB3Ai58LSwrF+Fiw01R5ygnZMdSZRO0KIiutRvPqA=;
	b=Ht9yjVUC+4SgqotnJZEQRlySubg1gx8ATveZT8pI9k9u+IX/6fKOutpABEn4SQRXtCPv
	 2pgPQcd173ZUlHZr6NzSr0ZUg6buq0En84103MJGyswPfrUWJzeTFGYGzPccw2v9AzjVc
	 D7AZzlgLqvc6v1ce0kVSpLx/v7Wwny869yAhZKHOQjTHem+a8y1ouwBUAchylm6LRcrMT
	 w8cgUOWcQ7Jrl8kgzXmy//Hzc5vC4rN+hTPJSWP0W2yg4xLFgN2IqHqEzJw+p15f8UbJ0
	 aDBryCfJDLvWEX6fUGd+WQeljp5bxmq58I51WhKtXIBjrDYkJCIv9mTn7Dl7JPffZqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOssKHdt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8D0606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 20:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOssKHdt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D27071F000D9;
	Mon, 28 Dec 2026 20:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798488760;
	bh=temB3Ai58LSwrF+Fiw01R5ygnZMdSZRO0KIiutRvPqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HOssKHdtqPNJV/W6Ao1ILizEYIXdIRLGfXsBa+7d3jhuPNX+azHYAPgR9ALhv59PW
	 vNK4EC0wNGPpYeML970fjFjPDvRNwhkzEdXoaNZWhBYGSDd+uNwx96FNdDZWfZ38b9
	 cwKHHYFxlakiMgG4Mz6dlpAnJG1ynMm+iae4JOC8PZpJOzWqzRVvGcv2m7PvsEYQhn
	 INjxyJJryWcsNQOvIfthr6+U6j7x4/In+LqwlBnVGQs7xSDxi5FTtUgTC+iZnkK5ZF
	 7XNwR9saK4EJtWQ9Kaz2McCBl1Lz9v6UiI7jE8AR03+E8eybTSULrBVfuUX+cIdVKO
	 Yr57M7faHP/dA==
Message-ID: <sashiko-outbox-290838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio-mmio: Preserve the next device ID on parameter
 parse errors
Reply-To: sashiko-reviews@lists.linux.dev
To: zengwenzheng <zengwenzheng@ncti-gba.cn>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261228200514.1756543-1-zengwenzheng@ncti-gba.cn>
References: <20261228200514.1756543-1-zengwenzheng@ncti-gba.cn>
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
Date: Mon, 28 Dec 2026 20:12:39 +0000

> vm_cmdline_set() passes the address of vm_cmdline_id to sscanf().
> If an explicit ID is followed by junk or the IRQ is zero, the
> parameter is rejected but the ID has already changed.  The next
> device without an explicit ID can then reuse an existing ID.
>=20
> For example, booting with these parameters causes a duplicate
> sysfs name and prevents the last platform device from registering:
>=20
>   virtio_mmio.device=3D4K@0xd0000000:5:7
>   virtio_mmio.device=3D4K@0xd0001000:6:7bad
>   virtio_mmio.device=3D4K@0xd0002000:7
>=20
> Parse the optional ID into a local variable and update vm_cmdline_id
> only after validating the entire parameter.  The last device then
> gets ID 8 as it would if the invalid parameter were omitted.
>=20
> OpenAI Codex identified the issue, drafted the patch and commit
> message, and tested platform device registration in QEMU.
>=20
> Fixes: 81a054ce0b46 ("virtio-mmio: Devices parameter parsing")
> Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228200514.1756=
543-1-zengwenzheng@ncti-gba.cn?part=3D1
