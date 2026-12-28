Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446021;
	b=2BYh0FlWX110RDD8zu0g7KpTq9IX5DEJGinioEjWHtS8Ebt5Nj/ndfPCVA3YIEy4DmGc
	 4nR8EB+a1KegDEwxj/SpBsVOPk6Gzf6klZ05kOgIJ0t7zlL86dc4DDZeRZTZgUinB6P/n
	 AgUNOq+UIjq5UhosOd7F86HbTMt7BaMFSohnyjW7JNKKM413CDIsuMnBowLVv6RtNYquo
	 VAPGKM9bPHgPeUGKka/JK9q7ry71ukJ4XQlFfAzadL6u7tV2Zl76y7qGufkx4u6fyoy40
	 zxxIv8S5j52ELS3EDQyR5WjwpvaDCr8FohIzdv7zG8+v98g5mDjIAiXiQB+EpBT+6+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446021;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l6Gn1IZi07nGuPwfgVqGOnYroJk+LIusdyclzCAclvo=;
	b=Fh7FGcjWlNP5hf/Bh6IwCzAGUBf6ZRtM25T8EhFgT1Cb8GwODMO5D6Pzus2i7Knq9IxY
	 f9Q/aKKmR7fYvdXFouBEFuiq3661BwPUEy8A40K07fU+ThcddHptkvcPW2+B50luLH1a/
	 qg5eVQyQhmHeHjWkMSSum67zsF+JEZsyUw5pLH50/zlTio9MSnqEskTSCi7ZTGT+iDK3D
	 iUX2J41mJZh66Uwg48AH7PcCKhw1m9seSNTkaCgX8O2HQgOpkXC8pRqTpbLOLkPV39jw1
	 e949z33lgGFxqBf24qSthl43WfZjxz/rJFLbP/xW8lSZWlJSp/96TeKbtVolneBXCvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TQGhM/3d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78828606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 08:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQGhM/3d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7DC71F000D9;
	Mon, 28 Dec 2026 08:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798446021;
	bh=l6Gn1IZi07nGuPwfgVqGOnYroJk+LIusdyclzCAclvo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TQGhM/3d0M7mONvmgPdt0x+7UDX3offnFE/ag5BZvvyaGiNDtJnGYJMK4Tu6IHSyT
	 5MuvoTPp550yZe01B55RzD6U0MxOqeiI/wbTQdPdtRwzsVbH/xaUTcqZkKCgl1LrOM
	 hqnuVSnXOLwd6nJkijcgS14DQp0TxWHNXovWq7OtxNxIXFpWP9KaU9xL8ivaDqu3ja
	 uba5my6gO65h96mGPwREpr10mcxd307YA01KyLa9MtskhCR8ccuNDgFjZ2pqd/DvwV
	 QdV/30F4Y3uk42DL0pP75oyDTjywA4Y0vCA9ZCzawC7Q6DqLpRb7wm3jizDCoJ2dXI
	 i7MagkRyoui4A==
Message-ID: <sashiko-outbox-290152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tools/virtio: Handle missing feature options in
 virtio_test and vhost_net_test
Reply-To: sashiko-reviews@lists.linux.dev
To: zengwenzheng <zengwenzheng@ncti-gba.cn>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261228081657.1681327-1-zengwenzheng@ncti-gba.cn>
References: <20261228081657.1681327-1-zengwenzheng@ncti-gba.cn>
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
Date: Mon, 28 Dec 2026 08:20:20 +0000

> Both tests register --event-idx, --indirect, --virtio-1 and
> --no-delayed-interrupt in longopts but do not handle the corresponding
> getopt_long() return values. As a result, even the following commands
> abort in the default case before reaching the help text:
>=20
>   ./virtio_test --event-idx --help
>   ./vhost_net_test --no-delayed-interrupt --help
>=20
> Set the requested feature bits and clear the delayed interrupt flag
> for --no-delayed-interrupt. This preserves the defaults and lets the
> last option take effect when opposite options are given together.
>=20
> Tested both binaries with each option followed by --help. Checked the
> parsed flags in GDB before device setup for the default invocation and
> all 16 combinations of opposing options in each binary.
>=20
> OpenAI Codex identified the issue, wrote the change and commit message,
> and ran the command-line and debugger tests.
>=20
> Fixes: 4e53f78e5b06 ("tools/virtio: virtio_test tool")
> Fixes: 4423fe40b03f ("virtio_test: support event index")
> Fixes: 64d098886e0e ("virtio/tools: add delayed interupt mode")
> Fixes: 43b09122ce6c ("tools/virtio: add virtio 1.0 in virtio_test")
> Fixes: c5d3705cfd93 ("tools: virtio: introduce vhost_net_test")
> Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228081657.1681=
327-1-zengwenzheng@ncti-gba.cn?part=3D1
