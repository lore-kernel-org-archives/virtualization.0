Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466527;
	b=v2nYNeFacc92ai881ZhhHfolbEQ+ibUtps20FBPvytlH6LHcabFwlyrj6GscXUkA8wje
	 g4KhyjyV15L/AT/jn6cCwG7WwV3ybYfcQFDN4W7ndWScp7OuLLsC4VHCSjebTlW/FQYm2
	 afyK3Fi+HNxEpI7975Me2e7G7P/ATpTVVHiKTX1qlz9Agbf0ErWepYwkwh5gEta3UmeJz
	 hmicqdqfbJg8i2ccPFo6atnl57kGx34xx/Z1+jHQgBBWvMz9ajA3i6PMXvdzKCXIPZ0ne
	 bca4lTVeGGUyxC5EzPeNdxhYk1FOrRViFG+hST8mQEms5Yb/kof/eqAYY5hKQ782+gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z1iD+TCa5f3ROzq9F7QitR8XfgQ+XENWdfZ3e7C5eH8=;
	b=Y/WCg02mh2URkVQm0bg+PHu29oyk5TDMIhD2EjAa2ujlSreQw5syUf6vx/41dQBoqrmC
	 bC3d7df4eI5JA6s7rqVo7Eb1yP5HFnsqdiIkJaXZaLyaNIqkzm8xiZ2+dXCuA9DkBBC9n
	 Alp5WzQdntMLh6guQy6nc/BJWdADJ6b4AbNdLf3etdGrorVH28JB3KReN7P9ww+6QO8wZ
	 piqs4xwIpjI3SOZocnCLLyqCjMv/IBJ0zlCcYUbdcLo5hd9ucpWx2njrm03NqUtQ3SaPJ
	 gU+5OpY+F/Xz0GRDvbep5rClNGV1X2r4J+Oo6xe52+lS+prT8Erm8Oh+hA5zbY51ZNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=sjaVfUEu;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A42606A324
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 00:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A42606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=sjaVfUEu
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b6202bd026so99478c88.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797466526; x=1798071326; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z1iD+TCa5f3ROzq9F7QitR8XfgQ+XENWdfZ3e7C5eH8=;
        b=sjaVfUEuD7ZtivbHSeDVwHC9jvf1tCUKpaDJvmnpg5Cv3phVef17LGm8MB+W3qUGBa
         xXb2iOm/2vVj22KiM/QJ1mKgwabYVNBea0qy2kDMzfYgqwPb6CcmkYpZRzHBgD6fE9KB
         Zz7Y76/wwl5j1VTY+8hemEKAk1877UgtkTGaEXX+24stHHnJNIScDBFRZ388ctraDEkl
         z9breVeayLYo0ccdnPcjse2n4VBxO4VRHU11+Fi4DnfTIvrslBSf/zbe1UmmhkXbww1v
         aPKekrkIM3NrtkIINDjXvzSwmWwC2+d3BlIwN3zkEyO9XWSG84T7PXfCD8rfrcLG37V9
         uwvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466526; x=1798071326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1iD+TCa5f3ROzq9F7QitR8XfgQ+XENWdfZ3e7C5eH8=;
        b=DMpF4in2ypTUrqmO1iuz42c5L+T3X8IzlYpqPayyaQP1tXgfKzeWfeFh+5byx9ULuE
         kSkOl68MqNPgmGOPadnfY/hbg1VSvw/iCpmgepbPnyWZg0f0KI1X0/JQ6sms0TdrBfiS
         Xn6FP5Mdj9i6i/OxmSZgs2RHg/wAz1EuCzMBvQtpHL6B2WhjG5ojsaZr/t53qOFGRi/H
         MkyvSDSYgKfLQSw/e+SfiD0GhSaZTpwzgpAiGNCdtg2mHnsiU/AMac3FgANjVbgWoA2N
         akR0IOKKZZuc+V5hsixh62uZR4imts77mIl1AyJCJaOQlIHH94W/8LhFKstpgaWGEW+f
         uSAg==
X-Forwarded-Encrypted: i=1; AL+hErHLwDCEoYogM2lNMMZLSzkv0Zdop5EHYDwcvx4RCwH3bwvlALbI4PWXHoNc9VTZ35DIrDakpMDIFXWPApx9Vw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFIY8x63MienHRpsUY6nAhU9EQXmCP6swaDIlYCdY1uqLr5Fsm1
	txW2JG0UAiXBGNhNuu82HwXXbHCTyKr7dtMhuddLVvQAYyo6NJvVbeUf7XTwNzLOT16N
X-Gm-Gg: AZFdTZdmVi76LaBRkwkQeFtyrQGFN+A3vOO8DR87XO/1PDgsLSJXNBkT4a72c7F7+Gb
	w8d8uGZPcN3/sBYMS9ogSota4CeUZnzBH/xtSkLyk26iwI6sPU3eib73pI38lkzLXUisWFXRKHy
	WJ81bdx19Pu2yFDTxyI9Kc1XFPYEoo0KZ/UrUDK4vM1Yyq8U90pj4mmzdx4Q5Rwkei+NFJd5ip1
	UG+t3MWLDR1ezbW02FJVImMgY+aSbBv6IppTe+olLmgAYBvGzY4YvQdgVSRGQeFz6CaoSH/ihTp
	mgjBFgJSJId6SB06yioQPheDcJywZrc7zpGcSjbmgv4zstIzbBDXWO1Kop/nONkK7AsLU8CpbLV
	3YpmiNS3Q2NU7bS4hb+so4nJqz6uM2ERv1GlZVk+dftW0uOtGei6nhHwQmBqBhD2iqaepWcNHcp
	NCcaYD8Tf6asVpXY6FIF//XGil36bLlAs48/cyMzhaW2f9Hgbp7ip+ShdyUDDK0w7xqkDO5Aerg
	J0JbM0FfjrM/iM/0eAbC5E5UfT4W/YLoqdspJ1gjz7U1Dosea5h8QiNes6CjO4eIXoM/q2du0k1
	QVJklMfr5XPeHie8Dpu5icuuFjm3jw5l419/KLeT3jBD4USLbJferk8/r7IJzPPM60JqaGPjVDA
	df8664/M/dOG+gmlNNt1oVBptXz/op/9o53S+vUqQamuUbMrhfRtYOF6lpCIvAea6YxQu1RBoFw
	5Zfj75VGE8Z21evGdFTeKOk/vyhrJJu3UF
X-Received: by 2002:a05:7023:ce2:20b0:1b3:a8fc:6306 with SMTP id a92af1059eb24-1bad0169b56mr1581554c88.6.1797466525694;
        Wed, 16 Dec 2026 16:15:25 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm13819299c88.6.2026.12.16.16.15.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:15:25 -0800 (PST)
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
	satoki@ikotaslabs.com,
	leonardi@redhat.com,
	niuxuewei.nxw@antgroup.com
Subject: [PATCH net v3 0/3] vsock: fix receive queue counts above INT_MAX
Date: Thu, 17 Dec 2026 09:13:27 +0900
Message-ID: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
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

A virtio vsock stream can queue more than INT_MAX bytes. Return 1
for a positive count in vsock_connectible_wait_data() and clamp the
SIOCINQ result to INT_MAX. Add a regression test for both fixes.

Changes since v2

Patches 1 and 2 are unchanged. Move the test into vsock_test.c and
reuse vsock_bind_try(). Run it for any peer CID and describe client
loopback in the test name and README. Pause between SIOCINQ retries
and allow time for a full client wait between progress updates.
Explain how the shared test runner reports a skip at run time.

I tested this in a 6 GiB x86-64 QEMU/KVM guest based on net 8c702ac3974b.
With only patch 1, SIOCINQ reported a negative count. With only patch 2
or neither fix, MSG_PEEK returned -2147483647. With both fixes, the
test passed for peer CIDs 1, 2 and 3. It skipped under a 2 GiB limit
on the client cgroup or its parent. It also passed with the delays
that reproduced the v2 server timeout.

Codex assisted with the changes, VM tests and editing. Claude Fable
5.2 helped draft the original descriptions. I used Claude Opus 5.5 for
initial v3 drafts based on review comments and VM test results.

Previous versions
https://lore.kernel.org/netdev/20261215201143.1215653-1-ryosuke@ikotaslabs.com/
https://lore.kernel.org/netdev/CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com/
https://lore.kernel.org/netdev/cover.1796693971.git.ryosuke@ikotaslabs.com/

 net/vmw_vsock/af_vsock.c         |   6 +-
 tools/testing/vsock/README       |   7 +
 tools/testing/vsock/control.c    |   9 +-
 tools/testing/vsock/control.h    |   1 +
 tools/testing/vsock/util.c       |   5 +
 tools/testing/vsock/util.h       |   2 +
 tools/testing/vsock/vsock_test.c | 374 +++++++++++++++++++++++++++++++
 7 files changed, 399 insertions(+), 5 deletions(-)
