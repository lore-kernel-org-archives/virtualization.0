Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657046;
	b=4rfS+8H7MANRP/qPQFjlDIN4Dx2C//HBtqoIQz3ijLSY76aGdGLfziM3wVZX6xgzMlb3
	 erL08C/1zU7xudsAdkJlojwhEQo+iyYQPDkHFK+e+uNC1HfJtaaXak/n+Mh9PZtQ02vuM
	 ogGSxukURnU1cKp0mOJyTWu5Q+oK1WpEelh/dvPQi6bR20jU2/CBmmT7Tb2YwSvuznw9u
	 iLsbDAfbW687LSejxHG5yZhdoCdPM1G7bTDywvGnsrHvHGWJuyHKiczh9HStRM+OHKGCn
	 Vpmhyh3h1vblaXUrJAPKcwvCf/qOmqc5rcN/YmSGr5gPkQpuVF5LTEwvTpnCLCjRVYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Khw0p7XpxNhBHX1buWFRfRG05kQy01zY74aZOuBXEf8=;
	b=OrHuh/yR8zBkv+zgEFj4xN5lzO8/NmLogl1BC2xoxNuqfSVQFV2QTdCt9d3gHqbqDth6
	 zgmjbxgHGmnRdDBDqQV73gRm49pINgCyEla3y6U7AelXCs3GJuzrR9X6USLRtW6Cwpkbt
	 2wQaMU4biLsMxr7w31bHUKOsCQaLSXULmR+6eO8nbY6ytLRksqoqZNSpC3nyihfpT+NNX
	 avhFKgP2oiQyKPHUQURlUAeEehnp387DGCP5N6ZBxWt6vuduEdvpJPt2phQXB6RghJa51
	 84BbfZgBOtIEh0my4uOZfgPcW/ijN5IbdVspb/4BQFoW2iC54BgvKGi69QHiRBm+HGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b="b7/CUZZo";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002C8606A32D
	for <virtualization@lists.linux.dev>; Sat, 19 Dec 2026 05:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=b7/CUZZo
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so2315258a12.0
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 21:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797657045; x=1798261845; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Khw0p7XpxNhBHX1buWFRfRG05kQy01zY74aZOuBXEf8=;
        b=b7/CUZZoioG1BdCouMeO3AKB3epCsHOdtDqHclL34QBiNcSx914UUcxvifw0I4ypU5
         xlVTEIlDddsau6MQYr+7ni67asvE7rInJdm9veFhTyw/zwOyzoVBWfSJ+I1C1pUQkOXw
         MxxVNyQkX/k8HcaqM2KkxWsC048yUNvNdkGUYPpnDiJcJDm1lWaxAWumyuXVJR8Ko6Qq
         QVbBvYnXbS92I/muSD6c4c9GcJy+qh9IJ7MP6p6kwHKopNr0HD5vwoQhO4qOh8+SSyOY
         hX+qgLo5co1ccswmIQgK4gW1wSXgC+7PmxpmEfVHRb5THTODVWRxExwpNbMd3v33GSaW
         pOUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657045; x=1798261845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Khw0p7XpxNhBHX1buWFRfRG05kQy01zY74aZOuBXEf8=;
        b=Yc9CO44ToVpPG+addyGRz9xptWJiyalLxTl8nFaa0EKYdrjgOHdt9UBsZR1akEHvex
         NPLU+qVpgyxk4dQlvez+EItlrSnRO3WRgPZsX9OAMJAgdTDG8/KhITE0qvKhVxjgI2Jt
         57GekrlCN/PCw40Ua971Qo8dSL+p0ev2aZP8SYmXhA5twBQOO41tys2X2yeHme5ELtZr
         4L++JicXxLud1LNlesipfxJi6XxyHT1V0eNvrUsJwbSo0agh+oqafiV5eUtXD8Sd7czM
         +xgL3m5/aBlPokgsZVuuQV1jmzOltfHrQQmKMR56PYRjaVMCdcSCnRB9yq9mCJVzKziD
         cpxA==
X-Forwarded-Encrypted: i=1; AL+hErGSFSJfNuJWTWLYoss+5QAHVNZx504TM/9SONui5QdJbSocYRqKDCYrwiK5R4CF8PBjOOxdy70ZUaSqmwtXdw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKKGeoiiDtaN2uS7ALbvbYICHmtGC0S24g/ikVD0F4NuhiDtY1
	ByWzlWUFCvgfx8MVA0JwGsD663YBJI+2cAJRjE+Y5GglikJY88z0KLB/oVsBscoKzm+y
X-Gm-Gg: AZFdTZewS2nfSJJEjQjv24EfB6hW5YRvLwga0VNlBJIOdvGgAQcYps3QDyU8o+/Mo7B
	1GBsQZkXowjywHssxOS8ONNfD7QiARG7OvkvHBd5fqAvxTMz0GVqzRBoovqbo5iN5dGrADVb8GQ
	3Zms0+dDywTtMUt/5VjvaHh5KWM3CMZQ/POr+2nUawPT6svjbS+JV5Tb+Rbvm+1uPgqTBaEbrzE
	hqInw/ZTEUp10KCm7+xUsVSDA8cKqk4peOvjf+7lgxCCLuSiNGbToAcTXxMRvCl+hflJ87T+k/8
	tODNdkS59aAqY6WHo6RJrhnxAyU7dmobznzJMqUlD47oJZnbq4khQ8LPbO2v8VZb7dtqeuo8GWX
	9j8+uFhCcOABymBAHD74OmqNwMkJE+Aemhujnyaq/+JrSxhJJx06cQc9F5eJVoTe+tVAIv06V+y
	i4jJAIAowyMFjmXjKNTKQpER3q5ic2HsG0KWQfCGo7k8iy5FeNTFaF/6lXSOcoy0qXlSoL3Sn84
	wUj6D26iP43Vp97kQ3jIBwF+oz1I875aXd0h7q1B8/nrhV7zvoajoDGdIfYBeNJ127uSkIXcfMy
	b1i14zCikWJt+FL9HRkN8Rr4Ct2RCWIBw3gUuOlGobT4327exVKf8Y1UX4soxADBbKJOZ7LHdDu
	rQo87aQ5Czu3LPx3TjfMKxidGgW/H/ZJBzZcl7DTqhgyomPf8Ot/AMpkyF6s6YyaC2rgYY77OQY
	0ooSvf59+suvpltsu/akFBpSrpz3gGATBsOceCNGDpbH2mVxrmkt12cw==
X-Received: by 2002:a17:90b:1d4c:b0:3ab:afca:1d79 with SMTP id 98e67ed59e1d1-3b9b3abc5d0mr598734a91.21.1797657045265;
        Fri, 18 Dec 2026 21:10:45 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm1121897a91.2.2026.12.18.21.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:10:44 -0800 (PST)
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
Subject: [PATCH net v4 0/3] vsock: fix receive queue counts above INT_MAX
Date: Sat, 19 Dec 2026 14:08:52 +0900
Message-ID: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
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

Changes since v3

Patches 1 and 2 are unchanged. As discussed with Bobby Eshleman,
skip the test in patch 3 by default and drop the memory and cgroup
checks. To run it, find its ID with vsock_test --list and pass
--pick <id> on both ends.

I tested this on x86-64 QEMU/KVM guests based on net 8c702ac3974b.
Both peers skipped the test by default with 512 MiB and with 6 GiB.
With 6 GiB and both fixes, the selected test passed for peer CIDs
1, 2 and 3 in one guest. With only patch 1, SIOCINQ reported
-2147483647. With only patch 2 or neither fix, MSG_PEEK returned
-2147483647.

Codex assisted with the code, VM tests and editing. Claude Fable 5.2
helped draft the original descriptions. Claude Opus 5.5 helped draft
the v3 and v4 descriptions from review comments and test results.

Previous versions
https://lore.kernel.org/netdev/20261217001330.2669971-1-ryosuke@ikotaslabs.com/
https://lore.kernel.org/netdev/20261215201143.1215653-1-ryosuke@ikotaslabs.com/
https://lore.kernel.org/netdev/CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com/
https://lore.kernel.org/netdev/cover.1796693971.git.ryosuke@ikotaslabs.com/

 net/vmw_vsock/af_vsock.c         |   6 +-
 tools/testing/vsock/README       |  10 ++
 tools/testing/vsock/control.c    |   9 +-
 tools/testing/vsock/control.h    |   1 +
 tools/testing/vsock/util.c       |   5 +
 tools/testing/vsock/util.h       |   2 +
 tools/testing/vsock/vsock_test.c | 191 +++++++++++++++++++++++++++++++
 7 files changed, 219 insertions(+), 5 deletions(-)
