Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314501;
	b=WMdoP40Pcrw395JNKd9IvdF+mwu/p6s1Awc5jEv9ULyZ6AUvaL1GOMOl4zFpYDwfzVYe
	 bURTeMDm56/p+ldU9wOnZElBkT5ouSCpFcEqQ8tMkra22bS3462S0VRwIcvalUr9z8GVj
	 ZJAlli6Wnz3+tGy3sErbpc7PMGhFIXhVvi6bhJzdiDy9EA/Hw9llgzjGna+0cMQxgS060
	 1YPjrjA9OfATcE55hf2PW4pwN3DkHGRRbyUMcSSMn+Z+DS3M3NsX3n5RY7V1BVaiYGGpQ
	 fAbPx5OcXRF6pW8FPHRKz4xuYthlu6WOTbDBDGft0A+3CDeMD8iVJlK6wLBXVi+zG/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g0a+Qpj5Ca+nF+vQ5dLOBXG5gGW0qsY6g4LHi7uIddo=;
	b=WtP2dM2HPWx8gK98nh6EiJIyaxADrg1VM+dSyebwZD/XwHm7qF+sDYhtw1RQRtllLVYP
	 x9FBmtfsi9th6MsHFivJQrCoVAWU4o2A0u/sc7p11rjql9u5+nvu7XEI0GetFdVMVylso
	 ce21iY+D1zvZ7Gj9cu2ne/2v9oOu9Ib6dNPFTVKemVm2ULBXX3czS6wYZA0N4R54Wpjcl
	 IMRC0m9JwAn19Zt3MNCFHBOK58A/SNmCTTpALpjnzoMmRdZ/fFa3C/acTxVOva2x6N2H7
	 Ip7l40FTn65UE26BgFskTympVWbF4drJKAzG5bOJc4XErmp3+qd0Jy5PFLlg4iHakmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E63WzDfe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDA2606A31A
	for <virtualization@lists.linux.dev>; Sat, 26 Dec 2026 19:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E63WzDfe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 072051F000DB;
	Sat, 26 Dec 2026 19:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314501;
	bh=g0a+Qpj5Ca+nF+vQ5dLOBXG5gGW0qsY6g4LHi7uIddo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E63WzDfeLqGiKyQt7nmDtvhfgW5+TtYjMld/ZaFNaBkDEztZkOnZieXKYk30BU68y
	 YbJTu1YQLFvOrOpdpoe6ELnKzGdd8BJrif+dGqQvT0zl4ry2IktOUU89lmlt5954xa
	 ji9COu2IBI2MR21as0nHBI4hYVHc/vFiOpY33uavJvwFte+jXMdFVu0fqvzFvCPncM
	 AnbxjLZ+3tIjqxW7i/A3kMu/4ggNjilPUXRVv1CqpcCnKJZnKRFLqVIWqKgpIUuyCo
	 zxxf/TNuh4Y0iBPnSoLtQ6cMEV1EKzWFDakZ6K5WDzkT4kgSk4sOaBO9I/2AtBwg2I
	 VPX7DW+rNdUuA==
Message-ID: <sashiko-outbox-289217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] selftests: virtio_net: check the second MAC feature
 prerequisite
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harshit Mogalapalli" <harshit.m.mogalapalli@oracle.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261226194441.1603231-1-harshit.m.mogalapalli@oracle.com>
References: <20261226194441.1603231-1-harshit.m.mogalapalli@oracle.com>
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
Date: Sat, 26 Dec 2026 19:48:20 +0000

> f_mac_test() checks h1 twice before filtering VIRTIO_NET_F_MAC on
> both interfaces. If h1 supports the feature but h2 does not, the test
> continues instead of reporting the missing prerequisite.
>=20
> Check h2 in the second prerequisite check, matching the diagnostic.
>=20
> Fixes: ccfaed04db5e ("selftests: virtio_net: add initial tests")
> Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226194441.1603=
231-1-harshit.m.mogalapalli@oracle.com?part=3D1
