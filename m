Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779185;
	b=MHJMjT9vGTnRHq1qq/dqdfA/LCjgMJ5sTsqT7oi2izwA9CYeQk8BClMPuyduV61Wq3tm
	 Jo/F7r7iYBZ83f8v4f2PrGRhqpK99XksGVp4ZEtIHVkNccf6p72KATO4IOFaCsGqhxTFp
	 o8hTWNvXKiYfM4Coo9GkV1UeBV7WilsTy2MEme7uzRpqSoWsoZ/Cpv8Xv7fUVI9vLauJN
	 911kXP293aHmP8//FR/b4H+7krDeoSsj1Y6qJHgTDQH2Ts/Aj3LYsJI01aWiyo+YwjWkA
	 Ux6ZVjA/9X2KcpJVx7+RY7tFJkISrVDLPIyIwiKm2/woBuolT0XZHHjX5BOGtGVEHNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779185;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=isSD/AZp80qcbqP+rp6jSODaCQAWDIPn2/mbDHLnuOY=;
	b=mn3dQXdqhVMx+BS6a2J7rKKoiwkmJFdDSxGYbrWhEw4LW03OrbYG2Ge5+Dbch8Y5e6cj
	 POdLHAnfNuttOV2SZPxkL04yOERzbOk1spTy0pQHIHrjBwMh82mdFj5vgt5XsG2hLkJDa
	 Kx7MVQq5d/+3MYELYBQbLw5jrBv4YSF6Jea0kCx6KgbaVoPWqKAaBU5Zpql3b9qEgAMLm
	 9eyt/SHocXKEbn6lh2sXhUI/6GLcc3ZStCoTP9v8/nvB3ePa1svmzgCPZPfl9uePxAJTO
	 2N2pgQ4UXjHjdSNv/D3hxk0kXsbPugszFK9fZ5Y1yvsIqhy6pKC/ZK5wl3yFvwtLnhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4zYomxx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF72606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 01:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4zYomxx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3B7E1F0092B;
	Wed,  9 Dec 2026 01:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779185;
	bh=isSD/AZp80qcbqP+rp6jSODaCQAWDIPn2/mbDHLnuOY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e4zYomxxKEqEpY3vLTTd98RcovXszWCB3PkgnRZRCS2ck4FenSW+2M0VWh09wKeQd
	 Y9cjJ+NQMA0LPK69V4csruTOp3EWj2aB3hBu2lK1GAyFvAKzIBv7YbGjdFV1XuBZOS
	 ZYTbXGfJjpJ94b2XAPr7D8jOq1bfgilJ1OmVr1ZuZfUawgLQNG7HDEGEenV8Pj1mpp
	 /JnzXblmu/BrDVwi1WpGpmvb0qaDIva9drhPPrdIL1exqk8qLOgUhhnvCnKpjROA3A
	 keuRapDbrmnhlP7e68mqZRM9gUovf7UxKEfS+d+1z+842fIXNWc9lV5V/UbEdVPYQS
	 X0vDLSQ3oY4wQ==
Message-ID: <sashiko-outbox-257786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 0/3] selftests/vsock: support virtme-ng >= 1.41
 in vmtest.sh
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobby Eshleman" <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
References: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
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
Date: Wed, 09 Dec 2026 01:19:44 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("selftests/vsock: use virtme-ng's ssh server on virtm..."): 1
  potential issue (1 Medium)
- Patch 3 ("selftests/vsock: use virtme-ng's ssh client on virtm..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-vsock-vmte=
st-vng-v1-0-8eea9c753c97@meta.com
