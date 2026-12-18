Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612972;
	b=u1qyyJw6fsXtzkq5/GjZYND6EixGCNdGe6n10nFYjLjtVSw1BvjUvznPnmDGw9m4Ra7s
	 s83AGboahjdDp0wpB46wjsUelc6vG0MHQAcDtFw1luFoc6d3ZVj/oU7h67ZMrHwyzM9Om
	 rnnV8lR7p4D8dXzDEN7eL8eF4BkQNkgfOSnO0dvkg4dmYrafabiRkBEXKKMfqbJNWl+iQ
	 ZpqxFR74Km5vLLwfuKATbmvufpvBSrmCEX2v5tjZKwOfFV9KH2aYHsyLMZ3GEXqlGbhn7
	 IENKeVToJww6KwnMX3dWjsAmvOY70uJWBrdjn+1bzVoCiXrey8tuAUPTs2dUyjxTbfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mE9pa3uY+7jiuvn6NAO7ycFawZEefM4uNJy7Q8kEKcg=;
	b=pabTpFyBWwj5TOsKkVXESm7ctU5Qj/+t4cNjVI+7TKZwEnbuijoMnupB1nUzY4qH32EV
	 ZdbklC/J/ILcgJT643MTmsrF+TPxjmu305o5IhO05GQbT528ZgCydYMneka8YVti7OOoj
	 XsYmQykxK8n8lqJm8gQN5aoBFf3mdPQOZ3rrFHOVBS+fbbFaxB4KlIsI5xobHqK6145Br
	 pYVF77qmvHq25ZEag6fTyLyrL2BOQC67l1Sstw6CKiTnnxfs1+j9SEz1uoNcd/aAH8c3P
	 KAaZn64GLb2hqY9j9hf32l/3TFa2Dd+KXO3MB3yNZZIlcmEJeUSmBEXyWR9xQPZrZUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAJ8MZl0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8CD606A336
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 16:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAJ8MZl0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6447B1F000DB;
	Fri, 18 Dec 2026 16:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612972;
	bh=mE9pa3uY+7jiuvn6NAO7ycFawZEefM4uNJy7Q8kEKcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oAJ8MZl0FvESgXIBfJ6sv5C+hVE57onSQSKqPLBdblleY6kd0HZ3scskAesbMwuJv
	 s1FPylYccXYUNzuRnZPnaqjN3ufHcBVZU5XYT+1uOjXdWv1Yq8f+lXVX1ivtaiVL0T
	 vQghxe28YMQUTgkWEJ8Xk5xXw+1FJIVqTRDNTsGPi8wxl7wq8GSYLrlH9ACiL9IdmS
	 SXk22msv4Tnw0rAi+DDOr7zHBgaDMrFjiloSnJxoZhf+AC1gNV4BYjjAp/qr5y55wL
	 rr+eMmZOSbkQ9bz3o1iNx09bpsSXw9Q6z8fdHwM26lG5d1mEBl1ikOWbwz9UUpfQyS
	 a5rxKcRalbq6Q==
Message-ID: <sashiko-outbox-278229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v14 00/15] more virtio-net csum hardening
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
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
Date: Fri, 18 Dec 2026 16:56:12 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 1-4 and 10: no issues found.
- Patch 5 ("selftests: net: tun: send the pseudo-header sum with..."): 1
  potential issue (1 Low)
- Patch 6 ("team: flush senders when a port changes how frames s..."): 9
  potential issues (3 High, 5 Medium, 1 Low)
- Patch 7 ("bonding: flush senders when a slave changes how fram..."): 5
  potential issues (2 High, 3 Medium)
- Patch 8 ("net: resolve uncommon partial checksums at ingress"): 6
  potential issues (6 Medium)
- Patch 9 ("net: virtio: compute the outer checksum of non-GSO t..."): 1
  potential issue (1 Medium)
- Patch 11 ("virtio_net: validate checksum metadata behind NSH he..."):
  1 potential issue (1 Medium)
- Patch 12 ("virtio_net: check inner_nh_offset against the tunnel..."):
  9 potential issues (2 High, 7 Medium)
- Patch 13 ("virtio_net: accept the inner checksum of plain encap..."):
  3 potential issues (1 Medium, 2 Low)
- Patch 14 ("net: complete an unverified virtio checksum again wh..."):
  11 potential issues (2 High, 7 Medium, 2 Low)
- Patch 15 ("selftests: net: tun: check what becomes of a virtio..."): 6
  potential issues (3 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 5-9 and
11-15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165415.2098=
0-1-zakinko@snowrabbit.org
