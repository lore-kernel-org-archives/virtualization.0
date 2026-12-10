Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914400;
	b=Y9S1w6vUGA84Cd5487wt3sT4aePmDzfgmv7hCmuhqftbUws+YDOhuauLRiZpsIGPxw3F
	 T3sTH+ZDQy0CAi3aIOgQmHras6gXIOc0Rx/USFojVXmtB9NxDp6IWHov/JKUbxpKljMty
	 90Kc0xKEsxcSYWoqMfIMdhMm4NU0CA0dbMNarKZYrfQYmZUb0JHmTac9325nojqrfxtnH
	 sbQHrE4wkWl4cb8Vhlo5bhqV8oHfGHzzGct6Ftq5jd8oErlxkvtKbbgi/SRTdff3aoDBx
	 uwNnYVmfg/k9DKVVTBA/rj3+yVAOAsLXETO90lvAwRrYc+uw2XCjI7QpqEvV2NJ/zCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nxaS9eraHMEuMe2im1U9pjJZx/aJv1CfxjPHBq38fQI=;
	b=M9GSvDDWLI/KBJsOB7UfjviP2S+Q+uc+wbGA68NwKLTQyQPKdLm98v1v47qV2xM1JOjK
	 tg7XsYeXSnUK+tPMrJRRmJk1njIgzvPVjAMVg+yucnoXc/Kb7ZnNYm+Scf9kKDmkVso8X
	 Hs+2V+GM+bkVL6+2NlsTKRCde0LD2VpujikSMxH3pDRTIgIT258UrDcv8pR3ZV6+k4x1r
	 x6A5INqiEMs78Yj/qsiW42i2TdPtFu1wR+xzGkSxsZyQDSw5upZJGRBNkfX6KUCjzpgWK
	 3SVMjfYbN8FHymUwj4InYWcY0j7RQ0gXLYu8S2mVYimYEorDhhaz0jy+kbgMW/Z5phw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+s7ajcz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333A8606A33E
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 14:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+s7ajcz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3A981F00936;
	Thu, 10 Dec 2026 14:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914400;
	bh=nxaS9eraHMEuMe2im1U9pjJZx/aJv1CfxjPHBq38fQI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W+s7ajczIOicLv7O1WQ4W6KbwWaOT0zVJIi4Jw3HXszNZch4BYclFo0+Bm6HBRxUE
	 Z6y9z4U/UoRoY2YE8Gz4FeIRrpPyB8GmGOeHGto4hVh6ohUZOBuPw3CtxXig74T0QJ
	 tvCOqNFwkIeBBRqKgqPAJRSVMiWya6oWsfKQEn1EvjwCM5KQnZSZYrp47UjkRW1pAK
	 c6KNeN4J6DAbYFuNrHk6Xgs3H03Ocaary/oenrtvD8z4ku/GABHCCJKN2KrvL6AfPU
	 TE7qJvA5mKCm2B0gDO3lBU5in0dWrxeeSReUFvnsCCR2BH9egICNWIB0kRI1elW5NM
	 euYAfTlk0MmVw==
Message-ID: <sashiko-outbox-261362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 0/3] vsock/virtio: reduce RX per-packet
 socket overhead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261209145249.143330-1-physicalmtea@gmail.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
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
Date: Thu, 10 Dec 2026 14:53:19 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("vsock/virtio: amortize RX socket locking for stream..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209145249.1433=
30-1-physicalmtea@gmail.com
