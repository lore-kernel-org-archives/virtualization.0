Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629742;
	b=hpm3nB/Iz3FYmyAY5LKk6/ACTAMNRTKtnms8INdM8Nl/jxvyNPrB3QEeP5XWO1jG8AH5
	 IrBn03QWPyIV6IxTgQnmieLaiCYSFn7m3Lp5E3QcAO19mWaC17n1Yn1q36ooPMUQUQB2H
	 EMAyc/nyI9HO7HIRsM+kSq0O/ChWwRSeaenBbHzAk9QC+RnMoj5gEz8PwFDmr2GQn56wG
	 47Csdx0Iy0WKT77PvijSiGhaRUSQKMsoN3KN273DKfckFpZ/UE07g+HSSFh+gOhhvIiR8
	 NiFOV0bSizh7qFUr3rsmwThAo+8+mcxyr24OEaGi/zbabu6GKGmNQzMcfeugfDaJV1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=859krkOfK6X36JV1HJQcLqQdt/rz0mP0G0sneloMM+o=;
	b=Dv+BOkUgQc9v0hqtLB4GdSl+GmO2PW+wTMu1pDZoxZDHjUxBOJIhH3LlRT666yULvrGd
	 3QVVVxUUwlfR/GsdaIu38ItUS2iq8+2hvR6JLQDkNaPpZAPfx1ri6pZ6GBptGMfxnoVWd
	 0ZTCinber0b6heWITdowZ1izZ2JBQ+pUJDuWcslVxsWUrmBFUtfcSjlv6BrxvO4UuefRA
	 5WMFBhZ1Qah75Ly/u6i34Hs0bph8tum+W5eZHl97t9fUfcu7ZchO2uXn07EYNbUYXw+/2
	 g/sLiiUX17l4iiSJ1ooc9DjkCcgOddmZPxHWR+wb9BNTA6lSuP2dhskWAITPZv8irJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3DviDMN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA32A606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 21:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3DviDMN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286981F000D9;
	Fri, 18 Dec 2026 21:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797629742;
	bh=859krkOfK6X36JV1HJQcLqQdt/rz0mP0G0sneloMM+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T3DviDMN51j9C0oG12CmOOjJLn24eSkdotNIF/OfaGX6Wh8StKvAC4gVnN5dKK6J7
	 GJHP6WvP9Eny2rqvV6TqkANSP6lAYWD8PgBTjd1c+JG6O22nAouT6+l9+L0QObqA4w
	 IQoFsOjTE4eLtpAtzgrjElorFECnlXV/JrnKQ4RAIGISJy+oy0LOs9/V9iD1UsaDNC
	 cjNyJTHy2TuonxuJD3aIhJxCl95e2GPyvd8Lcz1Otaj9cYKCgSNNk3XOjF0n79W2mC
	 xniAwRK5jdYj0yg+3GlYDY+3dikSgfo5DsCR05gXqJXHQc6tsu1GJR/1gnJeUn6df7
	 VyUE3DoLsjY6A==
Message-ID: <sashiko-outbox-278698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 2/5] selftests/vsock: make terminate_pids()
 synchronous
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Luczaj" <mhal@rbox.co>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217-vsock-ns-loopback-seqpack-v2-2-27b740ab40e6@rbox.co>
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
 <20261217-vsock-ns-loopback-seqpack-v2-2-27b740ab40e6@rbox.co>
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
Date: Fri, 18 Dec 2026 21:35:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/vsock: missing Fixes trailer for terminate_pids() race
  fix
--

commit 9faa3d48afd56f242a3e97b7227cce4119824474
Author: Michal Luczaj <mhal@rbox.co>

> selftests/vsock: make terminate_pids() synchronous
>
> Cleanup kill()s socat and returns immediately, without reaping it. Between
> the signal and the actual exit, socat may still hold some shared resources
> (e.g. port number), so the next iteration can fail. Fix that theoretical
> flakiness: wait for the process to exit.
>
> Signed-off-by: Michal Luczaj <mhal@rbox.co>

[Severity: Low]
This looks like a bug fix for the teardown race in terminate_pids().  Should
this include:

  Fixes: 0424ee7c3a17 ("selftests/vsock: add tests for host <-> vm connecti=
vity with namespaces")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-vsock-ns-l=
oopback-seqpack-v2-0-27b740ab40e6@rbox.co?part=3D2
