Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487412;
	b=CiraD3G6gjiMMJeMYtze/foxrzFnRyVf9K0cMjf4Lo5p7K2+UNn/UJiIc4gsB0em4sqy
	 7NkiXlt/XDnb9IydWrcT3znFhwTan3opoUG8T5j6581Rx5dPXp9J4pDRAMpFK6DD7haV/
	 dS8phzJg4OKufhZxHtEcsZuFEzcXjSUH90DUb1wlRhWXYQoS9cMnfqd730BfqSaMfDlGy
	 pFh8z7LplsLzu6gXNz3zAMcXr6WwYabr05VmeniQNthY6MwuO4guUbJfZNy8SXjBWhF+W
	 n5kyMTCRwaEokuSBjwvKHehi6z9zp12yVkqEOrYtRqFH6UMJK+kUzgT9Bavk39t6E9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tVgW5LGcCfQPXGUWH/uHaA6MZ0ScTb4QqmDWt9lgqXA=;
	b=rc85uxzQbObfNaXyunj8wYoJqTQ9eOp9/zqLv1Vdgjn4w0+PpiHZDnBoI4Vgu9Y2YvYa
	 GrHpCcSW5T9phCNmxjr5FnifXEU90thFJI6KNfgy5AjCU3hogbXKVXfmys/rJBJE01oAM
	 PgtnDgdDgRahVmhoZ8tCj1btbgPnRcipx2god1YYFj43c5BCeeR6Ri+JVEsik3SO/lVXk
	 OcuIIJL5IBIMJyWTYV1Ehqe88QOeqv7dvkZBSE7b0ATYZJsM81xYrQePK05sLhY1Eah+H
	 yGFtnqTASlvu9thm2zq9fn/1e+0GRItsbRIMFzSDsNRu05ftoi7mLCTJubgF5Somlhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giH0pNaJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616D9606A326
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 06:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giH0pNaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11FDD1F00936;
	Thu, 17 Dec 2026 06:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487412;
	bh=tVgW5LGcCfQPXGUWH/uHaA6MZ0ScTb4QqmDWt9lgqXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=giH0pNaJyeVG8rQSpGs9BgFfQVjkgGBGZTkTy3yXiZCTbDOfvRZfDP3HwKpvcAM/e
	 +qtEHgTLHcJHs3CvKMYggrooLJwOLZmBUNemIupoLCLb2S7TVZIII2eUkH8jSstipi
	 4ExRCgazzTnaH0837Pr+LfIofhwVwCO3bCkg+fpdur7WENQ85q0Ny3UbGZehD9mmJ+
	 b/ygY1ukc4uwYNoD435cHU9SW+Xi2iLdwmbqGMmUdb5XAzP+V0m2r9wvO4YXu22Bk5
	 3+v7sZNLXAjtsu6ECiDHTtqKlDmoGkaGbM3VlflEpFHdccUCccIRadhe7D17KeC3gt
	 LtOTrf5/+o32Q==
Message-ID: <sashiko-outbox-274593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/14] drm: add a generic dev_type sysfs attribute
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mario Limonciello" <superm1@kernel.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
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
Date: Thu, 17 Dec 2026 06:03:31 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 1, 2, 4-11, 13, and 14: no issues found.
- Patch 3 ("drm/i915: report the device type"): 1 potential issue (1
  Medium)
- Patch 12 ("rust: drm: add DeviceType and UnregisteredDevice::se..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-amd-stagin=
g-drm-next-v3-0-d86f404866f2@kernel.org
