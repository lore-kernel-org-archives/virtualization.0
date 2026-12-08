Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765519;
	b=r0dbmho/8BLpasxZHvyOuwtlG+jSmPLqNt1Z9A5GHXsyMszCfgTXdZuFn9B2Yv/vex71
	 jpUUi40LRRHogVb8qkx94O3CQ6UGQknVvRD9zoI0ufpr39vhpG3C4PSMHYNRIJmLLAylk
	 /5/R8AwuIuVP4NYRrNpbxGi1I5qD99bHN/FwmqiXwmNSOgfVhKTwKnhSP55sTz60Y1kjy
	 9gxugWEhdGlQvl+MS2bUXXtukTc7k4eLbddux5Fp8I/B+jaaV5jwF27j+PQSEvpETO4xS
	 nCBjC1vf7qQrZaYQLez2IhPiaSUkMqwfputXezzOdBCy8j/AuDFPpyPP0M+t46s06bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XLOORmkITl7eH+rifgvNGB1Few4hjlURvHmXK8usK1s=;
	b=HcE8JY4EYqn6sZV8Z4nKUIfXk9WG5r0yVeAahSnU6dn9uh1z+5ZKjscnWQoVGHU3s+Nj
	 31ogliWKH8NHJzek2uM31x+h4X+EViParg1NnppMo6jKDHUFN4y2MLt4iLb1Jdz0Lb1Zy
	 6F/1FqpZzgHSepZBXxv8KGEyqDs4xEZudlZqnwOQkxSy8/8R3tTDdBhGZdGj43JVUfi6/
	 WLG/acT/HtKtEuLmxsiz16G05szJM4CBJn+wYN3OMIdwOjXgaNjY9IalOB/DsIMZzT1s+
	 IaTibgKnblGD8pFscEb57XHJhDN2WpW3DkYr9I03/RNu6R4S1lLkvSWDvkLNBRtx9wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=Q299YgaM;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35C3606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 21:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=Q299YgaM
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so350405c88.0
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 13:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796765518; x=1797370318; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XLOORmkITl7eH+rifgvNGB1Few4hjlURvHmXK8usK1s=;
        b=Q299YgaMUUHw+Cx2zq8xOzX2ChrpW1w47VnItw7kaedjWaoQvnY74CUh0yCIQARBsw
         BdgvPu6z7w9C8qufZDi9BkFcA0AxgIILXQx1ta/zignd94IJSaedWAwP6ylDEwQ2YkPF
         Bz8KRoyhNSehHtfOIHW+F8Ox1l2mA9J1PQ0j63TUTF1rgF8OVGjkPCRL9vn9tru2iO1F
         /1zX+PNaXUUc7SA2thL2PVUGiibBxB664Ehd40iHmVTwDAudXsAjht2Ar3S0RDqLXDWr
         00NvA5fUV77ZdBwN6O+JaBN21i3otfp2kIztk8kHSWKxvmcgL7D38JolxUOlAUC4k7GW
         o07g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765518; x=1797370318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XLOORmkITl7eH+rifgvNGB1Few4hjlURvHmXK8usK1s=;
        b=BHz/ITTxsKaDN6rPZ3pNOPioqIbNmQYW/pG806TdU1vOtYNgR5Dru6Z213GawiPT9R
         35JHKFtZrBAMMDrzMOoRQy/+bQAMB4X6Z1AEtCgI/e7KxK+dPgiDJM4M8mtlFxM7qhp/
         dteB8MsZ+bCtHXfBA5sshYR69f7Gd0isy49Xm5opOUlh4DneYCjKeP/rSOLwpqMEZjpc
         73zvSIzl7R++K5NIOSo3ah2PUu3zh67GX1hW/3PbVxhMGF3XnnquYLlEpxS2Irp2IxKP
         SDo6fa1eRLp9lkZPd+Zo5uxPUy63JD7HhU8+RCsQxVK3mOOhtK6cZQph1J/ELH15NU6A
         Is5A==
X-Forwarded-Encrypted: i=1; AL+hErH64oG7rR3gbDFOuuklqcadQFRFzvixW88kMLJy/x87lhfxsCw/yDvTbm5KPct/JjFY5BGeoML7GEYCxLwiSQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+F1qaJt2ROt9tGwhpBgWG5U38LeiPHdLpjKqzdviXp583DfS03
	gFdYsYuYqQVHoB0PBhMP3ljn91anOzZlu6ZXhaWM2JZgtx9WzFalE35atLIWiBJw0Rtk
X-Gm-Gg: AZFdTZfi5G02xtYAsHX7+cye1/4UG40FPuzHdHcRlDb5sYcK4LvjemUobdtTz3rNo8b
	tije07hTiayDuyrPnkulmz5Y+hD8nnzJdGDBSv1C9fC8+ii8lXTRsYSFg4yj9eRLQv0HserCEj4
	G2vQVr27QqSmOhnXx5eMJZVMaEvalHnYVA9wWe0oI/UAmtHhoX5JaF+fEHePdWRJSvGYo+sSy4k
	KYUyEjJra1DSEhA8MGrRqlCXJwy3aX59g4J2KJJxSqTVl3Fj9fibW1g29HLV5sv6+yytIGuzG7s
	BeoO5e4FdfDCrzGPZqhS2tb9xp1J7e+OuadGFB0f91XVc9S/2mHZNe2dowmsV2tqa23+5fA/sc2
	6JRvDGXiS2eXP6P7HGoRvFXnjcCTumuG6vEWPnws/BJAiFw4ZB4jr8OQDhFa0Afylz6LqbgJ5rG
	Xf7uql76mZUoFLh0JxRAdbXJVLorpS9kEb39u4PfVBD5QayXfYdM45c4v/zjHHVOuoEYZE9MgPH
	2jZDxVfeFW/hbav7uehXr5hK/41X3kTa6lszHL1l9Vwa4aYJDjXqoG7PewAbKadNlC7PZuV0jXo
	RroegOCMc7BJ2tnTq/8X+nifY+4D3RlguZl/fQ1Fa/eatq0Quem70AjlSjmFQ1aEYd08weY65BG
	tcz7gzdM7m8cp7Xz6cZ2HxtuhRfinfdnECa0oIxvJUrQ3vrRuR9d2JOyPQDRbLEWkGjYUbguezE
	y+JDKken0fZWzELUV/Hw==
X-Received: by 2002:a05:701b:4510:10b0:1b3:aa92:b183 with SMTP id a92af1059eb24-1b5fe82f598mr361871c88.15.1796765517398;
        Tue, 08 Dec 2026 13:31:57 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm1483147c88.10.2026.12.08.13.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:31:57 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: [PATCH net 0/2] vsock: clamp SIOCINQ count to INT_MAX and add regression test
Date: Wed,  9 Dec 2026 06:31:51 +0900
Message-ID: <cover.1796693971.git.ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This two-patch follow-up adds an SIOCINQ ioctl fix and a default
vsock_test regression test for large SOCK_STREAM receive queues.

Patch 1 clamps the SIOCINQ output count to INT_MAX. It does not depend
on the earlier patch.

Patch 2 adds a default SOCK_STREAM loopback test that queues INT_MAX + 2
bytes on one connection to exercise both receive readiness (MSG_PEEK)
and SIOCINQ. Passing requires both Patch 1 and the previously posted
SOCK_STREAM receive readiness fix:

https://lore.kernel.org/netdev/CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com/

The test checks MemAvailable and visible memory-cgroup headroom and
skips cleanly if at least 3 GiB of headroom cannot be confirmed or if
vsock_loopback is unavailable.

Tested in QEMU/KVM on x86-64 on top of net (8c702ac3974b), loopback only
(not remote transports). In a 6 GiB VM, the test failed with neither
fix, caught each bug independently with only the earlier STREAM fix or
only Patch 1 applied, and passed with both. It skipped cleanly in a
512 MiB VM, and both peers skipped cleanly in a 6 GiB VM with
vsock_loopback disabled.

Codex assisted with implementation and VM testing, and Gemini helped
draft this cover letter.

Thanks,
Ryosuke

Ryosuke Iwahashi (2):
  vsock: clamp SIOCINQ count to INT_MAX
  vsock/test: add test for SOCK_STREAM queues over INT_MAX

 net/vmw_vsock/af_vsock.c                     |   4 +-
 tools/testing/vsock/Makefile                 |   2 +-
 tools/testing/vsock/util.c                   |   5 +
 tools/testing/vsock/util.h                   |   2 +
 tools/testing/vsock/vsock_test.c             |   5 +
 tools/testing/vsock/vsock_test_large_queue.c | 375 +++++++++++++++++++
 tools/testing/vsock/vsock_test_large_queue.h |  11 +
 7 files changed, 401 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.c
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.h


base-commit: 8c702ac3974bb6a9e92af393f0e087324631c12e
prerequisite-patch-id: bbe4ffad918fcf0a821cac323ae74ce7ab884442
