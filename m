Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365551;
	b=SjAatsMd3SsfWlKKzMVZngt9qoLpp5BVpinAQ9Hh6TRVCZk/duXqjh8q0uAkjyD8UA0s
	 DMYRaVVnQOAUNtnLaRthKflFxTb2AS9UedBX/LyK/dctdNrxBl3H54LkobYQqU39WTQxz
	 SFT1H65b1KNZDER03sYQ0Fpq+yZcY1yffLCFMYuHxD97AdqghpoUForIyDg8NY6oNqpnF
	 aIthmwlX+SmOtpXBKkklS9+V4lxNTqO/Y0DeVuMUZ1MW118jsiIxXajp/rnmXZLFuHSdP
	 Pxw0/fIt6uSpZstHfUIOQE5tAw2gRIuKlWZYOn5dwkotfsMjbkJW0Po0H+g0gpGRrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=blSigdrvN1daEYB/dI2rq/bNmcP7ogBvKThT/4vyvkY=;
	b=lXfmPP2WtkAUGI+AA7VjN9Sxu2FSnIhIzhLe65JDMLP1IRIE4LokRu2CfW+T98TSZ7Fr
	 v9/bDJyUgvvEdSb8IZgRkhtW5H5Z8VE2EUabjI/A+3RywUnDx5d9wSLO+twVlT5g14e0d
	 HnvOH1/6U2HTH0VRaTg9TVcSa1XRL5Svo2H9VbpkNlSQgM2IkaNXwMmTwqOIHepo+Q2nw
	 cW3pcLxUX6rPa/dKrGQ3siLRKZ07dxF5dWqlAU7PjfQKMFVo/Jy/PXjXp4Dq/wTStniTr
	 ytMXbtISGI7hVSXvFXM83iPPxMXHgKWsI2oaY6UbIA7XWltlBhYyo3feTWBRVfzi8LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=XOzzLlxC;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764F8606A322
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 20:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 764F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=XOzzLlxC
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso564083a12.3
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 12:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797365551; x=1797970351; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSigdrvN1daEYB/dI2rq/bNmcP7ogBvKThT/4vyvkY=;
        b=XOzzLlxCceRF/mzWZFcogofFIzn8dhuyuvNkbpYQcBEBbHopWMh9bhCu3P44eZmn8t
         DQnJZIG2IFVuWqSfzbvYqp4hlFAZzzmWXwYw/DU3g7oiJRsMi+YD8S5Z5gL+oXKZh+uB
         R+x+Upf8Lf6FdMoFrx3lbjwTx7GmM5/LXBFLf6PsmZPVKKhkOvmZJm1t1sU6beP+wIt+
         eIQ2wNtt20KrEtNJu5nQkAKxceEYT/+XGul1L5uudUCWSQelKziN52qErAk0cUohD2f0
         STIkvFksz3lHqrYgxshPktLA9qTLo431Clh9Szct0QuS78ZmNXq/U37OyAinjMrsPWyV
         x7hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365551; x=1797970351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSigdrvN1daEYB/dI2rq/bNmcP7ogBvKThT/4vyvkY=;
        b=FPy2qe2gVBeIc1ecgzSstYBYcOUktyP8OrKzZX9QMWgmGgQoMmcK/lhHcKWCcf9nGt
         7nSZZJVgomumaIfUMyEmA7Czdg7zX9vVJcGD+NJck/TuS/7huj+aMmgeyGrIdT72v7Rt
         5/dNnuuKHysrp5s8SThQeko2x+74IjBbQncT0bPM/qADxJHHTsHI30ExldArnS+RxagT
         Ux510mYxPJHWbKFH+IrFo6xKTMpfHTq/UztE3z+cM4QAVnw1mjbyLNFpAhAoLGqxq43f
         EremlKnjapSlt65xHfj62PpeY1JdcmE0c2ljI6Tw/MXtdywkDeK/RqkHpuTLGA7q9+Z5
         XA5g==
X-Forwarded-Encrypted: i=1; AL+hErEJBha9I0/aUCmHNh/mfMprCu9yYr7CFqOBBvKbk4xOZvfXe99qjnwM51C/JG5ZBleX6APrM8jbBV2aH8Vzsw==@lists.linux.dev
X-Gm-Message-State: AB4q+uECF4Y2nb22oFGSHSQB2oXFklOM/Ywpl0IL481bDEMZLKVY8nFk
	7zYGW/iJYkVenMuOW3zfqMJW1gUFCjvtaEKvy4UGIxYPxsMN/ODfmav08jw3pg1QKDkg
X-Gm-Gg: AZFdTZdlcEMkhR+g8c6QhuYPHd7G6YTh8HvwVLA1Vi2BAbIprmGFadwZpmDvhEek22x
	Yh/+6rK26M7olw8SRMOpdQsjwtLMnBqWU+NQC/yzY24YTvNYWKT6T4PaDlhjMkSkbOc0z51AynT
	pkWBXqYU9IPC/MakFTaam7fu2mW5yOWMgMIv+it0b+JiDbW6FrJ+Jge2/Qdd4RIgtOkRva4RGCG
	epcAKE90tRVlyLOu+psXywfXObhTezqFub1n1rQvFAT4RYvBmKn1QTavCuYXC0AC8xKOXaF1h+F
	HD36jPjDwTpjFZZPzMIyTs66Cmewh9SoVKfQL4lDyQ3NrUesePglSEfC8Z7QxxDF3PLc7Pwsje1
	tsXnJE90prTntMKiXCQqNeeAfWOfLYujj5m+eMRESok+bqlJQD3VzAD0ATDJ65ZwWWC8LEd6aTA
	6bU+2c5hzoKA4vZ1Rq+RLvhJCWyZOSkRpVCzVm+mzpJA6kcBk34+b1m6NWW7CQEZtst1K2NSJzd
	jSffqlQAfMq/vdwQcyr8kDs0uRvr9/h2YRkD2zls485eMNwdmKozQDJOzDQM/SldqQlnNeUyQE2
	5Mk5ix8pCxg0c3iZdZByG/XEY9jUS1m5d2zGnUNGhLw10W6xfN/0Udo4Yy11o0w79wKpxOguCUj
	0Lzrwrfh29eCAMrfpLQc8U9vjZGgJQh3Z483U5bagS6GPw2OTpU2ZSFpdCco3lYXB3Sz44zkQ18
	ZiJHSyShkkVSSde0q15v3p7OJPZ6/SqUdD
X-Received: by 2002:a05:6a20:7487:b0:3e2:78cf:8882 with SMTP id adf61e73a8af0-4282feffc43mr447274637.25.1797365550650;
        Tue, 15 Dec 2026 12:12:30 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm268413a12.0.2026.12.15.12.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:12:30 -0800 (PST)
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
Subject: [PATCH net v2 0/3] vsock: fix receive queue counts above INT_MAX
Date: Wed, 16 Dec 2026 05:11:40 +0900
Message-ID: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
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
Content-Transfer-Encoding: 7bit

Virtio stream sockets can queue more than INT_MAX bytes, but the
receive wait path and SIOCINQ narrow the count to int. Fix both and add
a default vsock_test case. This series replaces the separately posted
STREAM fix and the earlier two-patch SIOCINQ/test series.

In a 6 GiB x86-64 QEMU/KVM guest on net 8c702ac3974b, the test passed
with both fixes. With just the SIOCINQ fix, MSG_PEEK failed. With just
the STREAM fix, SIOCINQ reported a negative count. Both sides skipped
the test with --peer-cid 3 in the same guest.

In a diagnostic build, adding a 25 ms delay after each send in the first
32 MiB caused the v1 test to time out. The revised test passed with the
same delay.

Codex assisted with implementation, VM testing and editing. Claude Fable
5.2 drafted the v2 descriptions from the changes and test results.

Changes in v2
- Include the previously separate STREAM fix before the SIOCINQ fix.
  The code in both fixes is unchanged.
- Name both prerequisites in the regression test commit.
- Skip the test for non-local peer CIDs.
- Send progress updates during slow batches.

Previous postings
https://lore.kernel.org/netdev/CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com/
https://lore.kernel.org/netdev/cover.1796693971.git.ryosuke@ikotaslabs.com/

 net/vmw_vsock/af_vsock.c                     |   6 +-
 tools/testing/vsock/Makefile                 |   2 +-
 tools/testing/vsock/util.c                   |   5 +
 tools/testing/vsock/util.h                   |   2 +
 tools/testing/vsock/vsock_test.c             |   5 +
 tools/testing/vsock/vsock_test_large_queue.c | 398 +++++++++++++++++++
 tools/testing/vsock/vsock_test_large_queue.h |  11 +
 7 files changed, 425 insertions(+), 4 deletions(-)
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.c
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.h
