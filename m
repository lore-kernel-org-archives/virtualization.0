Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657678;
	b=LX5veGyNzIzceNAZ9DgS3ll6woX5KfQKNfXNuIY47uxQdd2mMrsS1gAFmC2KUVnja2FU
	 0USCZGhJnzMtq4QOkCN6HhcdeL1EKqpdwtJDAOMt0QkbbUWpd+P6/i+p1dUuBZKfnD77H
	 L62yGuDx8qYb65zhqJzdQTKnNd0zvTuZTUWqlwkaVA2RzbbEO/a4gC7n+NU8iFcgVjxQg
	 lvHn6jnu5pkihmBGMOFDsz7nQpaJKA4HQfJ0zaOahOSEOfiwP0pUfywFb4WHxpSonlekl
	 LgWjpYKdMMlHPPNgq+37TwhqS0pQ5dDXypZ+qA0PyemwW3ChemCb2EjoYgPiAscdouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r1840WpRypV/AcVKihdlRkWiJ3mKSoKD9LG4kzQoqGU=;
	b=dl1uJz03SHLreE1KcdpUfYWV6x4gCyioR/n3wg0MvEaHuxx49qucgHK+gFPt4HbbpSnz
	 tWKRBuZb9S9WcV0dWoQXSN2Z80yfYursdaEX/wpyJwVDt3iMguDMy/ulP1g9qUyx8keAR
	 9i4PWGeyA8BnMSmjZ2kjFJ3M6lOTYFZHPteOAyeceahsQ8J3WCpqHi1h8V83Vm+rFGs2Q
	 K6d6aUqnrZJjQaBMqySPRtu23XHagTP3PDCN18nFwMpOnNHobvq3NJLiAEjY01rFO4Xi+
	 R0LAZJoBxe7EAJ/BinvbaCdSTaimNjZlMwxrCMNjxuzzTh3Jb5pO1J0ZnM+I3zOlh9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3BhATlZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08755606A32D
	for <virtualization@lists.linux.dev>; Sat, 19 Dec 2026 05:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3BhATlZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EECF1F000D9;
	Sat, 19 Dec 2026 05:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657677;
	bh=r1840WpRypV/AcVKihdlRkWiJ3mKSoKD9LG4kzQoqGU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V3BhATlZJO7HEKhECC/rtyetm7/vAP9VUXQVmCD0fTgCMdJYMrZLHRxNuMfg7HiSN
	 ZfAUkjn8i3rZilIOi5PbpS3gN97ZzxNWgNQSCji6MCq8ELC10KcRN2W3G9NE3vn1iL
	 Biv0A0AlI4Zl6ORsjgtcI5mwdvDy5LRzJ4XUGXrg3IxwR8nBzlqG2kyR7gKmlz14gH
	 96HQH9+2Qb/YyexcCxTai8shu3Ni1I+DvXrFU0IDhuEZc0UwoqjCsUgOoWRjTEIHlB
	 qT8aEO42e4WjAL2x9i2D79lQPoGMyufUvY93YpjOhNoNoMO3Nb37URlaUIIP9ng1kv
	 gK8CTudq6LUIw==
Message-ID: <sashiko-outbox-279040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 0/3] vsock: fix receive queue counts above
 INT_MAX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryosuke Iwahashi" <ryosuke@ikotaslabs.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
References: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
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
Date: Sat, 19 Dec 2026 05:21:17 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219050855.1882=
53-1-ryosuke@ikotaslabs.com
